#!/bin/bash
# build-hwsensors-clt.sh - how ACPISensors, CPUSensors and GPUSensors in kexts/ were rebuilt for Lion
# (maintainer tool, users never need it). Run on OS X Lion with the Command Line Tools (clang 4.2, ld64-136).
# Source: https://github.com/Cozmonat/HWSensors, tag 6.11 (commit 47e4b84e0654f57c7ef2972fc8bdbea6f816de97).
# The only file added to the source tree is Shared/version.h, written by this script.
# Usage: build-hwsensors-clt.sh <HWSensors source folder> <output folder> [target...]
# The FakeSMC.kext in kexts/ is NOT built here: it is the official 6.11.1328 release binary.
# word splitting of the file lists and flags below is intentional
# shellcheck disable=SC2046,SC2086
set -e
SRC=$(cd "${1:?srcdir}" && pwd); OUT=${2:?outdir}; shift 2
TARGETS=${*:-ACPISensors CPUSensors GPUSensors}
REV=1328; VER=6.11.$REV
KF=/System/Library/Frameworks/Kernel.framework
CC=clang; CXX=clang++
mkdir -p "$OUT/obj" "$OUT/kexts"
# version.h (PreBuild.sh needs git and the full history, so it is written here with the same content)
cat > "$SRC/Shared/version.h" <<E
#define HWSENSORS_REVISION $REV
#define HWSENSORS_VERSION 6.11.$REV
#define HWSENSORS_VERSION_STRING "$VER"
E
CXXFLAGS="-arch x86_64 -mmacosx-version-min=10.7 -mkernel -fapple-kext -nostdinc -fno-builtin -fno-common -fno-exceptions -fno-rtti -fno-strict-aliasing -Os -w \
 -DKERNEL -DKERNEL_PRIVATE -DDRIVER_PRIVATE -DAPPLE -DNeXT -DNDEBUG -D__APPLE__ \
 -I$KF/Headers -I$KF/PrivateHeaders -I/usr/include \
 -I$SRC/Shared -I$SRC/FakeSMCKeyStore"
srcs() { case $1 in
 ACPISensors) echo ACPISensors/ACPISensors.cpp ACPISensors/PTIDSensors.cpp ACPISensors/ACPIProbe.cpp ACPISensors/ACPIProbeUserClient.cpp;;
 CPUSensors)  echo CPUSensors/CPUSensors.cpp;;
 FakeSMC)     echo FakeSMC/FakeSMC.cpp FakeSMC/FakeSMCDevice.cpp Shared/OEMInfo.cpp FakeSMCKeyStore/FakeSMCKey.cpp FakeSMCKeyStore/FakeSMCKeyHandler.cpp FakeSMCKeyStore/FakeSMCKeyStore.cpp FakeSMCKeyStore/FakeSMCKeyStoreUserClient.cpp FakeSMCKeyStore/FakeSMCPlugin.cpp;;
 GPUSensors)  echo GPUSensors/GPUSensors.cpp GPUSensors/GMASensors/GmaSensors.cpp Shared/i2c_algo_bit.cpp Shared/i2c_base.cpp \
              $(ls GPUSensors/NouveauSensors/*.cpp) \
              GPUSensors/RadeonSensors/RadeonSensors.cpp GPUSensors/RadeonSensors/radeon_atombios.cpp GPUSensors/RadeonSensors/atom.cpp \
              GPUSensors/RadeonSensors/r600.cpp GPUSensors/RadeonSensors/evergreen.cpp GPUSensors/RadeonSensors/cik.cpp \
              $(ls GPUSensors/RadeonSensors/rv770.cpp GPUSensors/RadeonSensors/si.cpp 2>/dev/null);;
 esac; }
for T in $TARGETS; do
  echo "=== $T"
  B="$OUT/obj/$T"; mkdir -p "$B"; K="$OUT/kexts/$T.kext/Contents"; mkdir -p "$K/MacOS"
  BID=$(sed -n "s/#define $(echo $T | tr a-z A-Z)_BUNDLE *//p" "$SRC/Shared/HWSensorsVersion.pch" 2>/dev/null || true)
  [ -n "$BID" ] || BID=org.hwsensors.driver.$T; [ $T = FakeSMC ] && BID=org.netkas.driver.FakeSMC
  OBJS=""
  PRE=""; [ $T = FakeSMC ] && PRE="-include $SRC/Shared/HWSensorsVersion.pch -I$SRC/SuperIOSensors"
  cd "$SRC"
  for f in $(srcs $T); do
    o="$B/$(echo $f | tr / _).o"
    $CXX $CXXFLAGS $PRE -I$SRC/$T $(for d in $T/*/; do echo -I$SRC/$d; done) -c "$f" -o "$o" || { echo "COMPILE FAIL: $f"; exit 1; }
    OBJS="$OBJS $o"
  done
  # kmod info
  cat > "$B/info.c" <<E
#include <mach/mach_types.h>
extern kern_return_t _start(kmod_info_t *ki, void *data);
extern kern_return_t _stop(kmod_info_t *ki, void *data);
__attribute__((visibility("default"))) KMOD_EXPLICIT_DECL($BID, "$REV", _start, _stop)
__private_extern__ kmod_start_func_t *_realmain = 0;
__private_extern__ kmod_stop_func_t *_antimain = 0;
__private_extern__ int _kext_apple_cc = __APPLE_CC__ ;
E
  $CC -arch x86_64 -mmacosx-version-min=10.7 -mkernel -nostdinc -I$KF/Headers -I$KF/PrivateHeaders -I/usr/include -DKERNEL -DKERNEL_PRIVATE -DDRIVER_PRIVATE -DAPPLE -DNeXT -Os -w -c "$B/info.c" -o "$B/info.o"
  CCKEXT=$(find /usr/llvm-gcc-4.2/lib/gcc -name libcc_kext.a | grep -m1 x86_64 || find /usr/llvm-gcc-4.2/lib/gcc -name libcc_kext.a | head -1)
  $CXX -arch x86_64 -mmacosx-version-min=10.7 -nostdlib -Xlinker -kext -Xlinker -no_uuid $OBJS "$B/info.o" -L/usr/lib -lkmodc++ -lkmod "$CCKEXT" -o "$K/MacOS/$T" || { echo "LINK FAIL $T"; exit 1; }
  # Info.plist: preprocess it like Xcode's INFOPLIST_PREPROCESS
  $CC -E -P -x c -traditional-cpp -I"$SRC/Shared" -include "$SRC/Shared/HWSensorsVersion.pch" "$SRC/$T/$T-Info.plist" 2>/dev/null | sed -n '/<?xml/,$p' | sed "s/\${EXECUTABLE_NAME}/$T/" > "$K/Info.plist"
  echo "built: $K/MacOS/$T ($(stat -f%z "$K/MacOS/$T") byte)"
done
