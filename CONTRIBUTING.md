# Contributing

Thanks for helping. This is a small hobby project for one laptop model.

* Open an issue before large changes.
* Keep everything in the repository in **English**. Comments, docs and messages too.
* Never add Apple software (installers, updates, system kexts or images), disk images, logs, photos, or anything containing serial numbers, MAC or IP addresses, user names, Wi-Fi names or keys. The only exceptions are the two files listed in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
* Mark anything not verified on hardware as **untested** or **hypothesis**.
* Scripts that run on the Mac side must work with Bash 3.2 and with the few tools of the Lion installer (no Python there, no `cmp`, `od`, `dirname`, no here-documents).
* Before a pull request: `bash -n`, `shellcheck`, `tools/checkprivatedata.sh`, `tools/checkpkg.py`, `tests/test_dependencies.sh` and `sudo tests/test_installclover_linux.sh`.
* After changing anything the post-install package contains, rebuild it with `postinstall-pkg/buildpkg.sh`; after changing files in `kexts/` or `config/`, update the `.sha256` lists.
* Use pull requests; the main branch is protected and merges are squashed.
