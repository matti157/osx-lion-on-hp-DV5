/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of DSDT-HP-dv5-1170el-F21.aml
 *
 * Original Table Header:
 *     Signature        "DSDT"
 *     Length           0x0000BBAD (48045)
 *     Revision         0x01 **** 32-bit table (V1), no 64-bit math support
 *     Checksum         0x5E
 *     OEM ID           "HPQOEM"
 *     OEM Table ID     "SLIC-MPC"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20260930 (539363632)
 */
DefinitionBlock ("", "DSDT", 1, "HPQOEM", "SLIC-MPC", 0x00000001)
{
    External (_PR_.CPU0._PPC, IntObj)

    Method (B1B2, 2, NotSerialized)
    {
        Return ((Arg0 | (Arg1 << 0x08)))
    }

    Name (SP2O, 0x4E)
    Name (SP1O, 0x164E)
    Name (IO1B, 0x0600)
    Name (IO1L, 0x70)
    Name (IO2B, 0x0680)
    Name (IO2L, 0x20)
    Name (IO3B, 0x0290)
    Name (IO3L, 0x10)
    Name (MCHB, 0xFED10000)
    Name (MCHL, 0x4000)
    Name (EGPB, 0xFED19000)
    Name (EGPL, 0x1000)
    Name (DMIB, 0xFED18000)
    Name (DMIL, 0x1000)
    Name (IFPB, 0xFED14000)
    Name (IFPL, 0x1000)
    Name (PEBS, 0xE0000000)
    Name (PELN, 0x10000000)
    Name (TTTB, 0xFED20000)
    Name (TTTL, 0x00020000)
    Name (SMBS, 0xEFA0)
    Name (PBLK, 0x0410)
    Name (PMBS, 0x0400)
    Name (PMLN, 0x80)
    Name (LVL2, 0x0414)
    Name (LVL3, 0x0415)
    Name (LVL4, 0x0416)
    Name (SMIP, 0xB2)
    Name (GPBS, 0x0500)
    Name (GPLN, 0x40)
    Name (APCB, 0xFEC00000)
    Name (APCL, 0x1000)
    Name (PM30, 0x0430)
    Name (SRCB, 0xFED1C000)
    Name (SRCL, 0x4000)
    Name (SUSW, 0xFF)
    Name (ACPH, 0xDE)
    Name (ASSB, Zero)
    Name (AOTB, Zero)
    Name (AAXB, Zero)
    Name (PEHP, One)
    Name (SHPC, One)
    Name (PEPM, One)
    Name (PEER, One)
    Name (PECS, One)
    Name (ITKE, Zero)
    Name (TRTP, One)
    Name (TRTD, 0x02)
    Name (TRTI, 0x03)
    Name (TRTO, 0x04)
    Name (GCDD, One)
    Name (DSTA, 0x0A)
    Name (DSLO, 0x0C)
    Name (DSLC, 0x0E)
    Name (PITS, 0x10)
    Name (SBCS, 0x12)
    Name (SALS, 0x13)
    Name (LSSS, 0x2A)
    Name (PSSS, 0x2B)
    Name (SOOT, 0x35)
    Name (ESCS, 0x48)
    Name (PDBR, 0x4D)
    Name (SMBL, 0x10)
    Name (PEHS, 0xF4)
    Name (KBWK, Zero)
    Name (MUWK, Zero)
    Name (LAWK, Zero)
    OperationRegion (GPIO, SystemIO, 0x0500, 0x10)
    Field (GPIO, ByteAcc, NoLock, Preserve)
    {
        Offset (0x0E), 
            ,   1, 
            ,   1, 
        HLED,   1
    }

    OperationRegion (PMBA, SystemIO, 0x0400, 0x80)
    Field (PMBA, ByteAcc, NoLock, Preserve)
    {
        Offset (0x28), 
            ,   2, 
        SPST,   1, 
        Offset (0x42), 
            ,   1, 
        GPEC,   1, 
        Offset (0x64), 
            ,   9, 
        SCIS,   1, 
        Offset (0x66)
    }

    OperationRegion (RCRB, SystemMemory, 0xFED1C000, 0x4000)
    Field (RCRB, DWordAcc, Lock, Preserve)
    {
        Offset (0x1000), 
        Offset (0x3000), 
        Offset (0x3404), 
        HPAS,   2, 
            ,   5, 
        HPAE,   1, 
        Offset (0x3418), 
            ,   1, 
        PATD,   1, 
        SATD,   1, 
        SMBD,   1, 
        HDAD,   1, 
        Offset (0x341A), 
        RP1D,   1, 
        RP2D,   1, 
        RP3D,   1, 
        RP4D,   1, 
        RP5D,   1, 
        RP6D,   1
    }

    OperationRegion (MBOX, SystemMemory, 0xBDFBEC18, 0x02BC)
    Field (MBOX, AnyAcc, NoLock, Preserve)
    {
        PCI1,   8, 
        PCI2,   8, 
        PCI3,   8, 
        PCI4,   8, 
        PCI5,   8, 
        PCI6,   8, 
        PCI7,   8, 
        PCI8,   8, 
        NLCK,   8, 
        ZIPE,   8, 
        COMA,   8, 
        CAIO,   8, 
        CAIP,   8, 
        CAMD,   8, 
        CADA,   8, 
        COMB,   8, 
        CBIO,   8, 
        CBIP,   8, 
        CBMD,   8, 
        CBDA,   8, 
        FHSD,   8, 
        COMC,   8, 
        CCIO,   8, 
        CCIP,   8, 
        CCMD,   8, 
        CCDA,   8, 
        COMD,   8, 
        CDIO,   8, 
        CDIP,   8, 
        CDMD,   8, 
        CDDA,   8, 
        LPT1,   8, 
        L1IO,   8, 
        L1IP,   8, 
        L1MD,   8, 
        L1DA,   8, 
        LPT2,   8, 
        L2IO,   8, 
        L2IP,   8, 
        L2MD,   8, 
        L2DA,   8, 
        LPT3,   8, 
        L3IO,   8, 
        L3IP,   8, 
        L3MD,   8, 
        L3DA,   8, 
        FDDC,   8, 
        FDWP,   8, 
        HGMP,   8, 
        LGMP,   8, 
        MIDI,   8, 
        AZLA,   8, 
        AUDO,   8, 
        MODM,   8, 
        IDEC,   8, 
        SSED,   8, 
        PACT,   8, 
        SCFG,   8, 
        AMOD,   8, 
        IMOD,   8, 
        LCFG,   8, 
        IDLY,   8, 
        PMTP,   8, 
        PMIO,   8, 
        PMBM,   8, 
        PMTM,   8, 
        PSTP,   8, 
        PSIO,   8, 
        PSBM,   8, 
        PSTM,   8, 
        IDE0,   8, 
        IDE1,   8, 
        IDE2,   8, 
        IDE3,   8, 
        IDE4,   8, 
        IDE5,   8, 
        IDE6,   8, 
        IDE7,   8, 
        HIUB,   8, 
        LUBS,   8, 
        PLYT,   8, 
        EDCG,   8, 
        SDFY,   8, 
        SDTC,   8, 
        SDRP,   8, 
        SDCL,   8, 
        SDRC,   8, 
        SDRE,   8, 
        FC2L,   8, 
        FC3L,   8, 
        FCS4,   8, 
        APIM,   8, 
        HPTS,   8, 
        HPTA,   8, 
        EMAS,   8, 
        VGAO,   8, 
        SOFF,   8, 
        KBPO,   8, 
        MSPO,   8, 
        USBB,   8, 
        EVTL,   8, 
        SYBE,   8, 
        ETLC,   8, 
        AC30,   8, 
        TPMD,   8, 
        TPMO,   8, 
        TPMC,   8, 
        TPMM,   8, 
        TPCC,   8, 
        TPLC,   8, 
        TPLR,   32, 
        QBOT,   8, 
        BOTQ,   8, 
        PBOT,   8, 
        M256,   8, 
        PEGF,   8, 
        OSYS,   16, 
        BMTP,   8, 
        BNPT,   8, 
        LNMT,   8, 
        NBTO,   8, 
        NABD,   8, 
        NEBD,   8, 
        NLBD,   8, 
        DFBT,   16, 
        NPSP,   16, 
        LANG,   8, 
        UACL,   8, 
        SUPS,   8, 
        DVET,   8, 
        S3RS,   8, 
        DAS1,   8, 
        DAS3,   8, 
        WKPM,   8, 
        WKMD,   8, 
        WKS5,   8, 
        HOUR,   8, 
        MINS,   8, 
        SECS,   8, 
        DOFM,   8, 
        NBTV,   64, 
        BTOD,   64, 
        SPVP,   16, 
        POPW,   16, 
        USPW,   16, 
        HDPW,   16, 
        KRSV,   480, 
        LANE,   8, 
        AORS,   8, 
        P0HP,   8, 
        P1HP,   8, 
        P4HP,   8, 
        P5HP,   8, 
        P0IL,   8, 
        P1IL,   8, 
        P2IL,   8, 
        PEGS,   8, 
        D2F1,   8, 
        IGMT,   8, 
        DTSZ,   8, 
        CLKC,   8, 
        CKSC,   8, 
        BOTT,   8, 
        PANT,   8, 
        TVTP,   8, 
        U201,   8, 
        U202,   8, 
        U111,   8, 
        U112,   8, 
        U113,   8, 
        U114,   8, 
        U115,   8, 
        UPPC,   8, 
        UP00,   8, 
        UP01,   8, 
        UP02,   8, 
        UP03,   8, 
        UP04,   8, 
        UP05,   8, 
        UP06,   8, 
        UP07,   8, 
        UP08,   8, 
        UP09,   8, 
        UP10,   8, 
        UP11,   8, 
        P80R,   8, 
        WDOG,   8, 
        WDTO,   16, 
        WDTB,   16, 
        MASF,   8, 
        MAMT,   8, 
        ABXP,   8, 
        SPIL,   8, 
        PWDW,   8, 
        HETO,   8, 
        AWTR,   16, 
        EOPT,   8, 
        ASFB,   8, 
        MBTX,   8, 
        IDER,   8, 
        SOLE,   8, 
        PRE0,   8, 
        PRE1,   8, 
        PRE2,   8, 
        PRE3,   8, 
        PRE4,   8, 
        PRE5,   8, 
        PRA0,   8, 
        PRA1,   8, 
        PRA2,   8, 
        PRA3,   8, 
        PRA4,   8, 
        PRA5,   8, 
        PRV0,   8, 
        PRV1,   8, 
        PRV2,   8, 
        PRV3,   8, 
        PRV4,   8, 
        PRV5,   8, 
        PAA0,   8, 
        PAA1,   8, 
        PAA2,   8, 
        PAA3,   8, 
        PAA4,   8, 
        PAA5,   8, 
        L0S0,   8, 
        L0S1,   8, 
        L0S2,   8, 
        L0S3,   8, 
        L0S4,   8, 
        L0S5,   8, 
        AL10,   8, 
        AL11,   8, 
        AL12,   8, 
        AL13,   8, 
        AL14,   8, 
        AL15,   8, 
        PES0,   8, 
        PES1,   8, 
        PES2,   8, 
        PES3,   8, 
        PES4,   8, 
        PES5,   8, 
        PRU0,   8, 
        PRU1,   8, 
        PRU2,   8, 
        PRU3,   8, 
        PRU4,   8, 
        PRU5,   8, 
        PRF0,   8, 
        PRF1,   8, 
        PRF2,   8, 
        PRF3,   8, 
        PRF4,   8, 
        PRF5,   8, 
        PRN0,   8, 
        PRN1,   8, 
        PRN2,   8, 
        PRN3,   8, 
        PRN4,   8, 
        PRN5,   8, 
        PRC0,   8, 
        PRC1,   8, 
        PRC2,   8, 
        PRC3,   8, 
        PRC4,   8, 
        PRC5,   8, 
        CTD0,   8, 
        CTD1,   8, 
        CTD2,   8, 
        CTD3,   8, 
        CTD4,   8, 
        CTD5,   8, 
        PIE0,   8, 
        PIE1,   8, 
        PIE2,   8, 
        PIE3,   8, 
        PIE4,   8, 
        PIE5,   8, 
        SFE0,   8, 
        SFE1,   8, 
        SFE2,   8, 
        SFE3,   8, 
        SFE4,   8, 
        SFE5,   8, 
        SNE0,   8, 
        SNE1,   8, 
        SNE2,   8, 
        SNE3,   8, 
        SNE4,   8, 
        SNE5,   8, 
        SCE0,   8, 
        SCE1,   8, 
        SCE2,   8, 
        SCE3,   8, 
        SCE4,   8, 
        SCE5,   8, 
        MCE0,   8, 
        MCE1,   8, 
        MCE2,   8, 
        MCE3,   8, 
        MCE4,   8, 
        MCE5,   8, 
        PCE0,   8, 
        PCE1,   8, 
        PCE2,   8, 
        PCE3,   8, 
        PCE4,   8, 
        PCE5,   8, 
        PTC0,   8, 
        PTC1,   8, 
        PTC2,   8, 
        PTC3,   8, 
        PTC4,   8, 
        PTC5,   8, 
        DAPM,   8, 
        DPMA,   8, 
        DL0S,   8, 
        DAL1,   8, 
        PEGA,   8, 
        PGAA,   8, 
        PGL0,   8, 
        PL0A,   8, 
        PGL1,   8, 
        PGES,   8, 
        ISTC,   8, 
        TRML,   8, 
        FNON,   8, 
        TRON,   8, 
        NXMD,   8, 
        PCRR,   8, 
        C4EN,   8, 
        C43D,   8, 
        EMTT,   8, 
        PROH,   8, 
        DFSB,   8, 
        TUBM,   8, 
        TSTE,   8, 
        BPST,   8, 
        QKS4,   8, 
        POPU,   8, 
        POPD,   8, 
        NXFE,   8, 
        VTST,   8, 
        VTFE,   8, 
        S5FG,   8, 
        CSTS,   8, 
        ENCS,   8, 
        DEC4,   8, 
        HC4E,   8, 
        ENC6,   8, 
        CSTR,   8, 
        CMPE,   8, 
        CSMD,   8, 
        DTSE,   8, 
        DTSC,   8, 
        RAID,   8, 
        PSHM,   8, 
        PEXC,   8, 
        DTST,   8, 
        TXTS,   8, 
        VTDE,   8, 
        C4ET,   8, 
        SMRR,   8, 
        CART,   8, 
        CATT,   8, 
        PAVP,   8, 
        ITPM,   8, 
        STBE,   8, 
        PEBE,   8, 
        PCBE,   8, 
        EHBE,   8, 
        UHBE,   8, 
        HABE,   8, 
        MTME,   8, 
        MTSD,   8, 
        MTML,   8, 
        ERS2,   8, 
        GLPM,   8, 
        SMFQ,   8, 
        UPFF,   8, 
        UPFT,   8, 
        CRID,   8, 
        CRSV,   488, 
        HPOP,   16, 
        FKDY,   8, 
        CDRB,   8, 
        FLYB,   8, 
        FK11,   8, 
        ACPT,   8, 
        OSFG,   8, 
        VTDT,   8, 
        C4DT,   8, 
        C6DT,   8, 
        ORSV,   472, 
        BTND,   8, 
        LPSD,   8, 
        CRPS,   8, 
        MCID,   8, 
        CKPF,   8, 
        DRSV,   760
    }

    OperationRegion (IO_T, SystemIO, 0x0800, 0x10)
    Field (IO_T, ByteAcc, NoLock, Preserve)
    {
        Offset (0x02), 
        Offset (0x04), 
        Offset (0x06), 
        Offset (0x08), 
        TRP0,   8, 
        Offset (0x0A), 
        Offset (0x0B), 
        Offset (0x0C), 
        Offset (0x0D), 
        Offset (0x0E), 
        Offset (0x0F), 
        Offset (0x10)
    }

    OperationRegion (IO_D, SystemIO, 0x0810, 0x08)
    Field (IO_D, ByteAcc, NoLock, Preserve)
    {
        TRPD,   8
    }

    OperationRegion (IO_H, SystemIO, 0x0820, 0x04)
    Field (IO_H, ByteAcc, NoLock, Preserve)
    {
        TRPH,   8
    }

    OperationRegion (NVST, SystemMemory, 0xBDFBEED4, 0xFA)
    Field (NVST, AnyAcc, Lock, Preserve)
    {
        SMIF,   8, 
        PRM0,   8, 
        PRM1,   8, 
        SCIF,   8, 
        PRM2,   8, 
        PRM3,   8, 
        LCKF,   8, 
        PRM4,   8, 
        PRM5,   8, 
        P80D,   32, 
        LIDS,   8, 
        PWRS,   8, 
        DBGS,   8, 
        THOF,   8, 
        ACT1,   8, 
        ACTT,   8, 
        CRTT,   8, 
        Offset (0x15), 
        DTS1,   8, 
        DTS2,   8, 
        DTSF,   8, 
        BNUM,   8, 
        APIC,   8, 
        PCP0,   8, 
        PCP1,   8, 
        PPCM,   8, 
        PPMF,   32, 
        IGDS,   8, 
        TLST,   8, 
        CADL,   8, 
        PADL,   8, 
        CSTE,   16, 
        NSTE,   16, 
        SSTE,   16, 
        NDID,   8, 
        DID1,   32, 
        DID2,   32, 
        DID3,   32, 
        DID4,   32, 
        DID5,   32, 
        BDSP,   8, 
        PTY1,   8, 
        PTY2,   8, 
        PSCL,   8, 
        TVF1,   8, 
        TVF2,   8, 
        GETM,   8, 
        BLCS,   8, 
        BRTL,   8, 
        ALSE,   8, 
        ALAF,   8, 
        LLOW,   8, 
        LHIH,   8, 
        EMAE,   8, 
        EMAP,   16, 
        EMAL,   16, 
        MEFE,   8, 
        DSTS,   8, 
        TPMP,   8, 
        TPME,   8, 
        GTF0,   56, 
        GTF2,   56, 
        IDEM,   8, 
        GTF1,   56, 
        BID,    8, 
        ASLB,   32, 
        IBTT,   8, 
        IPAT,   8, 
        ITVF,   8, 
        ITVM,   8, 
        IPSC,   8, 
        IBLC,   8, 
        IBIA,   8, 
        ISSC,   8, 
        I409,   8, 
        I509,   8, 
        I609,   8, 
        I709,   8, 
        IPC,    8, 
        IDMS,   8, 
        IF1E,   8, 
        HVCO,   8, 
        NXD1,   32, 
        NXD2,   32, 
        NXD3,   32, 
        NXD4,   32, 
        NXD5,   32, 
        NXD6,   32, 
        NXD7,   32, 
        NXD8,   32, 
        GSMI,   8, 
        DSEN,   8, 
        ECON,   8, 
        GPIC,   8, 
        CTYP,   8, 
        L01C,   8, 
        VFN0,   8, 
        VFN1,   8, 
        LCDA,   16, 
        BVAL,   32, 
        KSV0,   32, 
        KSV1,   8, 
        WMIA,   8, 
        WMIO,   8, 
        ACPS,   8, 
        HPBD,   8, 
        IVIM,   8, 
        EXTM,   8, 
        WDI0,   8, 
        WDI1,   8, 
        WDI2,   8, 
        WDI3,   8, 
        WSI0,   8, 
        WSI1,   8, 
        WSI2,   8, 
        WSI3,   8, 
        NCDD,   8, 
        NCAD,   8, 
        NNDD,   8, 
        EXCM,   8, 
        VBTL,   8, 
        SID0,   8, 
        SID1,   8, 
        SID2,   8, 
        SID3,   8, 
        SID4,   8, 
        WBLC,   8, 
        WLD0,   8, 
        WLD1,   8, 
        WLD2,   8, 
        WLD3,   8, 
        WLD4,   8, 
        WLD5,   8, 
        WLD6,   8, 
        WLD7,   8, 
        WBD0,   8, 
        WBD1,   8, 
        WBD2,   8, 
        WBD3,   8, 
        WWD0,   8, 
        WWD1,   8, 
        WWD2,   8, 
        WWD3,   8, 
        WAB0,   8, 
        WAB1,   8, 
        WAB2,   8, 
        WAB3,   8, 
        WAB4,   8, 
        WAB5,   8, 
        PSTN,   8, 
        DBGD,   8, 
        MCHD,   8, 
        LCDD,   32, 
        RTID,   8, 
        HSV0,   32, 
        HSV1,   8, 
        CMTF,   8, 
        CMTI,   32, 
        CMTO,   8, 
        TJMX,   8, 
        EIST,   8, 
        CHPF,   8, 
        MSRA,   8
    }

    Scope (_PR)
    {
        Processor (CPU0, 0x01, 0x00000410, 0x06){}
        Processor (CPU1, 0x02, 0x00000410, 0x06){}
        Processor (CPU2, 0x03, 0x00000410, 0x06){}
        Processor (CPU3, 0x04, 0x00000410, 0x06){}
    }

    Name (DQ30, Zero)
    Name (ECOK, Zero)
    Name (WAOK, Zero)
    Name (RTL0, Zero)
    Name (BCLT, Package (0x0D)
    {
        0x64, 
        0x32, 
        Zero, 
        0x0A, 
        0x14, 
        0x1E, 
        0x28, 
        0x32, 
        0x3C, 
        0x46, 
        0x50, 
        0x5A, 
        0x64
    })
    Name (BCT1, Package (0x0B)
    {
        0x14, 
        0x19, 
        0x1F, 
        0x24, 
        0x29, 
        0x2E, 
        0x34, 
        0x3D, 
        0x48, 
        0x55, 
        0x5C
    })
    Name (BCT2, Package (0x0B)
    {
        0x14, 
        0x19, 
        0x1F, 
        0x24, 
        0x29, 
        0x2E, 
        0x34, 
        0x3D, 
        0x48, 
        0x55, 
        0x5C
    })
    Name (BCL1, Package (0x0D)
    {
        0x5C, 
        0x2E, 
        0x14, 
        0x19, 
        0x1F, 
        0x24, 
        0x29, 
        0x2E, 
        0x34, 
        0x3D, 
        0x48, 
        0x55, 
        0x5C
    })
    Name (BCL2, Package (0x0D)
    {
        0x5C, 
        0x2E, 
        0x14, 
        0x19, 
        0x1F, 
        0x24, 
        0x29, 
        0x2E, 
        0x34, 
        0x3D, 
        0x48, 
        0x55, 
        0x5C
    })
    Name (CCBL, Zero)
    OperationRegion (PRT0, SystemIO, 0x80, One)
    Field (PRT0, ByteAcc, Lock, Preserve)
    {
        P80H,   8
    }

    Method (P8XH, 2, Serialized)
    {
        If ((Arg0 == Zero))
        {
            P80D = ((P80D & 0xFFFFFF00) | Arg1)
        }

        If ((Arg0 == One))
        {
            P80D = ((P80D & 0xFFFF00FF) | (Arg1 << 0x08))
        }

        If ((Arg0 == 0x02))
        {
            P80D = ((P80D & 0xFF00FFFF) | (Arg1 << 0x10))
        }

        If ((Arg0 == 0x03))
        {
            P80D = ((P80D & 0x00FFFFFF) | (Arg1 << 0x18))
        }

        P80H = P80D /* \P80D */
    }

    OperationRegion (SPRT, SystemIO, 0xB2, 0x02)
    Field (SPRT, ByteAcc, Lock, Preserve)
    {
        SSMP,   8
    }

    Method (TRAP, 2, Serialized)
    {
        SMIF = Arg1
        If ((Arg0 == TRTP))
        {
            TRP0 = Zero
        }

        If ((Arg0 == TRTD))
        {
            DTSF = Arg1
            TRPD = Zero
            Return (DTSF) /* \DTSF */
        }

        If ((Arg0 == TRTI))
        {
            TRPH = Zero
        }

        Return (SMIF) /* \SMIF */
    }

    OperationRegion (CMS1, SystemIO, 0x72, 0x02)
    Field (CMS1, ByteAcc, NoLock, Preserve)
    {
        CMSI,   8, 
        CMSD,   8
    }

    Method (CMSW, 2, NotSerialized)
    {
        CMSI = Arg0
        CMSD = Arg1
    }

    Method (CMSR, 1, NotSerialized)
    {
        CMSI = Arg0
        Return (CMSD) /* \CMSD */
    }

    Method (_PTS, 1, NotSerialized)  // _PTS: Prepare To Sleep
    {
        DQ30 = Zero
        DBGD = 0xE4
        TRAP (TRTI, 0x21)
        TRAP (TRTI, 0x22)
        DBGD = 0x90
        TRAP (TRTI, 0x21)
        If ((Arg0 == 0x04))
        {
            CMSW (0x6E, 0x6E)
        }

        DBGD = 0x91
        TRAP (TRTI, 0x21)
        If ((Arg0 == 0x03))
        {
            If (ECOK)
            {
                \_SB.PCI0.LPC.EC0.PSKB = KBWK /* \KBWK */
                \_SB.PCI0.LPC.EC0.PSTP = MUWK /* \MUWK */
            }
        }
        ElseIf (ECOK)
        {
            \_SB.PCI0.LPC.EC0.PSKB = Zero
            \_SB.PCI0.LPC.EC0.PSTP = Zero
        }

        DBGD = 0x92
        TRAP (TRTI, 0x21)
        If (ECOK)
        {
            \_SB.PCI0.LPC.EC0.PWOL = LAWK /* \LAWK */
        }

        DBGD = 0x93
        TRAP (TRTI, 0x21)
        If (((MCHD >= 0x04) && (LPSD == One)))
        {
            \_SB.PCI0.LPC.EC0.NICD = One
        }

        \_SB.PCI0.SBUS.SWRB (0x38, 0x20, Zero)
        \_SB.PCI0.SBUS.SWRB (0x38, 0x22, 0xC0)
        DBGD = 0x94
        TRAP (TRTI, 0x21)
    }

    Method (_WAK, 1, NotSerialized)  // _WAK: Wake
    {
        Local0 = Zero
        DBGD = 0xF6
        TRAP (TRTI, 0x21)
        CMSW (0x6E, Zero)
        If ((RP1D == Zero))
        {
            If ((\_SB.PCI0.EXP1.PDSX == One))
            {
                Notify (\_SB.PCI0.EXP1, Zero) // Bus Check
                PRM0 = One
                SSMP = PEHS /* \PEHS */
            }
        }

        If ((RP2D == Zero))
        {
            If ((\_SB.PCI0.EXP2.PDSX == One))
            {
                Notify (\_SB.PCI0.EXP2, Zero) // Bus Check
                PRM0 = 0x02
                SSMP = PEHS /* \PEHS */
            }
        }

        If ((RP3D == Zero))
        {
            If ((\_SB.PCI0.EXP3.PDSX == One))
            {
                Notify (\_SB.PCI0.EXP3, Zero) // Bus Check
                PRM0 = 0x03
                SSMP = PEHS /* \PEHS */
            }
        }

        If ((RP4D == Zero))
        {
            If ((\_SB.PCI0.EXP4.PDSX == One))
            {
                Notify (\_SB.PCI0.EXP4, Zero) // Bus Check
                PRM0 = 0x04
                SSMP = PEHS /* \PEHS */
            }
        }

        If ((RP5D == Zero))
        {
            If ((\_SB.PCI0.EXP5.PDSX == One))
            {
                Notify (\_SB.PCI0.EXP5, Zero) // Bus Check
                PRM0 = 0x05
                SSMP = PEHS /* \PEHS */
            }
        }

        If ((Arg0 == 0x03))
        {
            If (((CRPS == One) && (MCHD >= 0x04)))
            {
                If (!IGDS)
                {
                    Notify (\_SB.PCI0.EXP5, Zero) // Bus Check
                }
            }

            If (ECOK)
            {
                If ((OSYS >= 0x07D9))
                {
                    \_SB.PCI0.LPC.EC0.W7OS = One
                }
                Else
                {
                    \_SB.PCI0.LPC.EC0.W7OS = Zero
                }
            }
        }

        DBGD = 0x95
        TRAP (TRTI, 0x21)
        If (((Arg0 == 0x03) || (Arg0 == 0x04)))
        {
            Local0 = CMSR (0x70)
            If ((Local0 == One))
            {
                Notify (\_SB.PWRB, 0x02) // Device Wake
            }
        }

        DBGD = 0x96
        TRAP (TRTI, 0x21)
        If (((Arg0 == 0x03) || (Arg0 == 0x04)))
        {
            If ((EIST == One))
            {
                THR0 = Zero
                Q8E0 = Zero
                CUPS = Zero
                \_PR.CPU0._PPC = CUPS /* \CUPS */
                If (CMPE)
                {
                    Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                    Notify (\_PR.CPU1, 0x80) // Performance Capability Change
                }
                Else
                {
                    Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                }
            }

            DBGD = 0x97
            TRAP (TRTI, 0x21)
            If (ECOK)
            {
                \_SB.PCI0.LPC.EC0.CLOW = Zero
            }

            If (ECOK)
            {
                If ((OSYS >= 0x07D9))
                {
                    \_SB.PCI0.LPC.EC0.W7OS = One
                }
                Else
                {
                    \_SB.PCI0.LPC.EC0.W7OS = Zero
                }
            }

            DBGD = 0x98
            TRAP (TRTI, 0x21)
            \_SB.ACEL.INIT ()
            DBGD = 0x99
            TRAP (TRTI, 0x21)
            If ((CHPF == Zero))
            {
                \_SB.PCI0.LPC.EC0.NHSB ()
            }

            If (((MCHD >= 0x04) && (LPSD == One)))
            {
                If (ECOK)
                {
                    If ((DQ30 != One))
                    {
                        If ((Arg0 > 0x03))
                        {
                            \_SB.PCI0.LPC.EC0._Q30 ()
                        }

                        DQ30 = One
                    }
                }
            }
        }

        If (((CRPS == One) && (MCHD >= 0x04)))
        {
            If (!IGDS)
            {
                If ((One & \_SB.PCI0.LPC.EC0.SW2S))
                {
                    \_SB.PCI0.EXP5.J380.D3EF = Zero
                }
                Else
                {
                    \_SB.PCI0.EXP5.J380.D3EF = 0x40
                }
            }
        }

        DBGD = 0x9A
        TRAP (TRTI, 0x21)
        Return (Package (0x02)
        {
            Zero, 
            Zero
        })
    }

    Name (_S0, Package (0x04)  // _S0_: S0 System State
    {
        Zero, 
        Zero, 
        Zero, 
        Zero
    })
    If ((DAS3 == One))
    {
        Name (_S3, Package (0x04)  // _S3_: S3 System State
        {
            0x05, 
            0x05, 
            Zero, 
            Zero
        })
    }

    Name (_S4, Package (0x04)  // _S4_: S4 System State
    {
        0x06, 
        0x06, 
        Zero, 
        Zero
    })
    Name (_S5, Package (0x04)  // _S5_: S5 System State
    {
        0x07, 
        0x07, 
        Zero, 
        Zero
    })
    Scope (_GPE)
    {
        Method (_L01, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            L01C += One
            P8XH (Zero, One)
            P8XH (One, L01C)
            TRAP (TRTI, 0xA1)
            If (((RP1D == Zero) && \_SB.PCI0.EXP1.HPSX))
            {
                Sleep (0x64)
                If (\_SB.PCI0.EXP1.PDCX)
                {
                    \_SB.PCI0.EXP1.PDCX = One
                    \_SB.PCI0.EXP1.HPSX = One
                    Notify (\_SB.PCI0.EXP1, Zero) // Bus Check
                    PRM0 = One
                    SSMP = PEHS /* \PEHS */
                }
                Else
                {
                    \_SB.PCI0.EXP1.HPSX = One
                }
            }

            If (((RP2D == Zero) && \_SB.PCI0.EXP2.HPSX))
            {
                Sleep (0x64)
                If (\_SB.PCI0.EXP2.PDCX)
                {
                    \_SB.PCI0.EXP2.PDCX = One
                    \_SB.PCI0.EXP2.HPSX = One
                    Notify (\_SB.PCI0.EXP2, Zero) // Bus Check
                    PRM0 = 0x02
                    SSMP = PEHS /* \PEHS */
                }
                Else
                {
                    \_SB.PCI0.EXP2.HPSX = One
                }
            }

            If (((RP3D == Zero) && \_SB.PCI0.EXP3.HPSX))
            {
                Sleep (0x64)
                If (\_SB.PCI0.EXP3.PDCX)
                {
                    \_SB.PCI0.EXP3.PDCX = One
                    \_SB.PCI0.EXP3.HPSX = One
                    Notify (\_SB.PCI0.EXP3, Zero) // Bus Check
                    PRM0 = 0x03
                    SSMP = PEHS /* \PEHS */
                }
                Else
                {
                    \_SB.PCI0.EXP3.HPSX = One
                }
            }

            If (((RP4D == Zero) && \_SB.PCI0.EXP4.HPSX))
            {
                Sleep (0x64)
                If (\_SB.PCI0.EXP4.PDCX)
                {
                    \_SB.PCI0.EXP4.PDCX = One
                    \_SB.PCI0.EXP4.HPSX = One
                    Notify (\_SB.PCI0.EXP4, Zero) // Bus Check
                    PRM0 = 0x04
                    SSMP = PEHS /* \PEHS */
                }
                Else
                {
                    \_SB.PCI0.EXP4.HPSX = One
                }
            }

            If (((CRPS == One) && (MCHD >= 0x04)))
            {
                If (!IGDS)
                {
                    If (((RP5D == Zero) && \_SB.PCI0.EXP5.HPSX))
                    {
                        Sleep (0x64)
                        If (\_SB.PCI0.EXP5.PDCX)
                        {
                            \_SB.PCI0.EXP5.PDCX = One
                            \_SB.PCI0.EXP5.HPSX = One
                            If (\_SB.PCI0.EXP5.PDSX)
                            {
                                TRAP (TRTI, 0x5A)
                                CMSW (0x75, Zero)
                                If ((One & \_SB.PCI0.LPC.EC0.SW2S))
                                {
                                    CMSW (0x75, 0xAA)
                                    \_SB.PCI0.EXP5.J380.D3EF = Zero
                                }
                            }

                            Notify (\_SB.PCI0.EXP5, Zero) // Bus Check
                            PRM0 = 0x05
                            SSMP = PEHS /* \PEHS */
                        }
                        Else
                        {
                            \_SB.PCI0.EXP5.HPSX = One
                        }
                    }
                }
            }

            If (((RP6D == Zero) && \_SB.PCI0.EXP6.HPSX))
            {
                Sleep (0x64)
                If (\_SB.PCI0.EXP6.PDCX)
                {
                    \_SB.PCI0.EXP6.PDCX = One
                    \_SB.PCI0.EXP6.HPSX = One
                    Notify (\_SB.PCI0.EXP6, Zero) // Bus Check
                    PRM0 = 0x06
                    SSMP = PEHS /* \PEHS */
                }
                Else
                {
                    \_SB.PCI0.EXP6.HPSX = One
                }
            }
        }

        Method (_L06, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If ((\_SB.PCI0.OVGA.GSSE && !GSMI))
            {
                \_SB.PCI0.OVGA.GSCI ()
            }
            ElseIf (((\_SB.PCI0.ESCS & 0x08) == 0x08))
            {
                Local0 = One
                \_SB.PCI0.T0IS = \_SB.PCI0.T0IS
                Local0 = \_SB.PCI0.T0IS
                \_SB.PCI0.T1IS = \_SB.PCI0.T1IS
                Local0 = \_SB.PCI0.T1IS
                SCIS = One
                \_SB.PCI0.GTSE = One
            }
            Else
            {
                SCIS = One
            }
        }

        Method (_L07, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }

        Method (_L08, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }

        Method (_L0B, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.PCI0.P32, 0x02) // Device Wake
        }

        Method (_L03, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.PCI0.UHC1, 0x02) // Device Wake
        }

        Method (_L04, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.PCI0.UHC2, 0x02) // Device Wake
        }

        Method (_L0C, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.PCI0.UHC3, 0x02) // Device Wake
        }

        Method (_L20, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }

        Method (_L0D, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }

        Method (_L0E, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }

        Method (_L05, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }
    }

    Method (_PIC, 1, NotSerialized)  // _PIC: Interrupt Model
    {
        GPIC = Arg0
    }

    Scope (_TZ)
    {
        Name (TP85, 0x53)
        Name (TPTM, 0x4A)
        Name (TPAS, 0x87)
        Name (AS00, 0x5F)
        Name (AS85, 0x52)
        Name (AS05, 0x64)
        Name (AS90, 0x57)
        Name (TA85, 0x4D)
        Name (OT01, Buffer (0x03)
        {
             0x64, 0x5F, 0x5A                                 // d_Z
        })
        Name (OT02, Buffer (0x03)
        {
             0x55, 0x52, 0x4B                                 // URK
        })
        Name (OT03, Buffer (0x03)
        {
             0x69, 0x64, 0x5F                                 // id_
        })
        Name (OT04, Buffer (0x03)
        {
             0x5A, 0x57, 0x50                                 // ZWP
        })
        ThermalZone (TZ01)
        {
            Method (_HOT, 0, Serialized)  // _HOT: Hot Temperature
            {
                If ((OSYS >= 0x07D6))
                {
                    If ((TJMX == 0x64))
                    {
                        Return (0x0EC6)
                    }

                    If ((TJMX == 0x55))
                    {
                        Return (0x0E30)
                    }

                    If ((TJMX == 0x69))
                    {
                        Return (0x0EF8)
                    }

                    If ((TJMX == 0x5A))
                    {
                        Return (0x0E62)
                    }
                }
            }

            Method (_CRT, 0, Serialized)  // _CRT: Critical Temperature
            {
                If ((OSYS < 0x07D6))
                {
                    If ((TJMX == 0x64))
                    {
                        Return (0x0EC6)
                    }

                    If ((TJMX == 0x55))
                    {
                        Return (0x0E30)
                    }

                    If ((TJMX == 0x69))
                    {
                        Return (0x0EF8)
                    }

                    If ((TJMX == 0x5A))
                    {
                        Return (0x0E62)
                    }
                }
            }

            Method (_TMP, 0, NotSerialized)  // _TMP: Temperature
            {
                If (ECOK)
                {
                    Local0 = \_SB.PCI0.LPC.EC0.RTMP
                    OTHD (Local0)
                    Return ((0x0AAC + (Local0 * 0x0A)))
                }
                Else
                {
                    OTHD (TPTM)
                    Return ((0x0AAC + (TPTM * 0x0A)))
                }
            }

            Method (_PSL, 0, NotSerialized)  // _PSL: Passive List
            {
                If (CMPE)
                {
                    Return (Package (0x02)
                    {
                        \_PR.CPU0, , 
                        \_PR.CPU1, 
                    })
                }

                Return (Package (0x01)
                {
                    \_PR.CPU0, 
                })
            }

            Method (_PSV, 0, NotSerialized)  // _PSV: Passive Temperature
            {
                Local0 = (PPMF & One)
                If (Local0)
                {
                    Return ((0x0AAC + (TPAS * 0x0A)))
                }
                Else
                {
                    If ((TJMX == 0x64))
                    {
                        Return ((0x0AAC + (AS00 * 0x0A)))
                    }

                    If ((TJMX == 0x55))
                    {
                        Return ((0x0AAC + (AS85 * 0x0A)))
                    }

                    If ((TJMX == 0x69))
                    {
                        Return ((0x0AAC + (AS05 * 0x0A)))
                    }

                    If ((TJMX == 0x5A))
                    {
                        Return ((0x0AAC + (AS90 * 0x0A)))
                    }
                }
            }

            Name (_TC1, 0x02)  // _TC1: Thermal Constant 1
            Name (_TC2, 0x05)  // _TC2: Thermal Constant 2
            Name (_TSP, 0x32)  // _TSP: Thermal Sampling Period
            Method (OTHD, 1, NotSerialized)
            {
                If ((TJMX == 0x64))
                {
                    Local0 = OT01 /* \_TZ_.OT01 */
                }

                If ((TJMX == 0x55))
                {
                    Local0 = OT02 /* \_TZ_.OT02 */
                }

                If ((TJMX == 0x69))
                {
                    Local0 = OT03 /* \_TZ_.OT03 */
                }

                If ((TJMX == 0x5A))
                {
                    Local0 = OT04 /* \_TZ_.OT04 */
                }

                If ((Arg0 >= DerefOf (Local0 [Zero])))
                {
                    THL1 ()
                }
                ElseIf ((Arg0 >= DerefOf (Local0 [One])))
                {
                    THL2 ()
                }
                ElseIf ((Arg0 <= DerefOf (Local0 [0x02])))
                {
                    THL3 ()
                }

                CPUL ()
            }

            Method (THL1, 0, NotSerialized)
            {
                THR0 = (PSTN - One)
            }

            Method (THL2, 0, NotSerialized)
            {
                If ((TJMX == 0x64))
                {
                    THR0 = 0x02
                }

                If ((TJMX == 0x55))
                {
                    THR0 = One
                }

                If ((TJMX == 0x69))
                {
                    THR0 = 0x02
                }

                If ((TJMX == 0x5A))
                {
                    THR0 = One
                }
            }

            Method (THL3, 0, NotSerialized)
            {
                THR0 = Zero
            }

            Name (REGN, "Processor Thermal Zone")
            Name (FMAX, 0x1388)
            Name (FMIN, Zero)
            Method (FRSP, 0, NotSerialized)
            {
                Local2 = Zero
                If (ECOK)
                {
                    Local0 = \_SB.PCI0.LPC.EC0.RPM1
                    Local1 = \_SB.PCI0.LPC.EC0.RPM2
                    Local1 <<= 0x08
                    Local0 |= Local1
                    If ((Local0 != Zero))
                    {
                        Divide (0x00075300, Local0, Local0, Local2)
                    }
                }

                Return (Local2)
            }

            Method (FSSP, 1, NotSerialized)
            {
                If (ECOK)
                {
                    If ((Arg0 != Zero))
                    {
                        \_SB.PCI0.LPC.EC0.SFAN = Zero
                    }
                    Else
                    {
                        \_SB.PCI0.LPC.EC0.SFAN = 0x02
                    }
                }
            }
        }
    }

    Method (GETP, 1, Serialized)
    {
        If (((Arg0 & 0x09) == Zero))
        {
            Return (Ones)
        }

        If (((Arg0 & 0x09) == 0x08))
        {
            Return (0x0384)
        }

        Local0 = ((Arg0 & 0x0300) >> 0x08)
        Local1 = ((Arg0 & 0x3000) >> 0x0C)
        Return ((0x1E * (0x09 - (Local0 + Local1))))
    }

    Method (GDMA, 5, Serialized)
    {
        If (Arg0)
        {
            If (Arg1)
            {
                Return (0x14)
            }

            If (Arg2)
            {
                Return (((0x04 - Arg3) * 0x0F))
            }

            Return (((0x04 - Arg3) * 0x1E))
        }

        Return (Ones)
    }

    Method (GETT, 1, Serialized)
    {
        Return ((0x1E * (0x09 - (((Arg0 >> 0x02) & 0x03
            ) + (Arg0 & 0x03)))))
    }

    Method (GETF, 3, Serialized)
    {
        Name (TMPF, Zero)
        If (Arg0)
        {
            TMPF |= One
        }

        If ((Arg2 & 0x02))
        {
            TMPF |= 0x02
        }

        If (Arg1)
        {
            TMPF |= 0x04
        }

        If ((Arg2 & 0x20))
        {
            TMPF |= 0x08
        }

        If ((Arg2 & 0x4000))
        {
            TMPF |= 0x10
        }

        Return (TMPF) /* \GETF.TMPF */
    }

    Method (SETP, 3, Serialized)
    {
        If ((Arg0 > 0xF0))
        {
            Return (0x08)
        }
        Else
        {
            If ((Arg1 & 0x02))
            {
                If (((Arg0 <= 0x78) && (Arg2 & 0x02)))
                {
                    Return (0x2301)
                }

                If (((Arg0 <= 0xB4) && (Arg2 & One)))
                {
                    Return (0x2101)
                }
            }

            Return (0x1001)
        }
    }

    Method (SDMA, 1, Serialized)
    {
        If ((Arg0 <= 0x14))
        {
            Return (One)
        }

        If ((Arg0 <= 0x1E))
        {
            Return (0x02)
        }

        If ((Arg0 <= 0x2D))
        {
            Return (One)
        }

        If ((Arg0 <= 0x3C))
        {
            Return (0x02)
        }

        If ((Arg0 <= 0x5A))
        {
            Return (One)
        }

        Return (Zero)
    }

    Method (SETT, 3, Serialized)
    {
        If ((Arg1 & 0x02))
        {
            If (((Arg0 <= 0x78) && (Arg2 & 0x02)))
            {
                Return (0x0B)
            }

            If (((Arg0 <= 0xB4) && (Arg2 & One)))
            {
                Return (0x09)
            }
        }

        Return (0x04)
    }

    Name (Q8E0, Zero)
    Name (THR0, Zero)
    Name (CUPS, Zero)
    Method (CPUL, 0, NotSerialized)
    {
        Local1 = (PPMF & One)
        If (Local1)
        {
            Local0 = Zero
            Local0 |= (Q8E0 != Zero)
            Local0 |= (THR0 != Zero)
            If (Local0)
            {
                CUPS = Zero
                If ((Q8E0 > CUPS))
                {
                    CUPS = Q8E0 /* \Q8E0 */
                }

                If ((THR0 > CUPS))
                {
                    CUPS = THR0 /* \THR0 */
                }

                If ((CUPS != \_PR.CPU0._PPC))
                {
                    \_PR.CPU0._PPC = CUPS /* \CUPS */
                    If (CMPE)
                    {
                        Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                        Notify (\_PR.CPU1, 0x80) // Performance Capability Change
                    }
                    Else
                    {
                        Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                    }
                }
            }
            Else
            {
                If ((\_PR.CPU0._PPC != Zero))
                {
                    \_PR.CPU0._PPC = Zero
                    If (CMPE)
                    {
                        Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                        Notify (\_PR.CPU1, 0x80) // Performance Capability Change
                    }
                    Else
                    {
                        Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                    }
                }

                CUPS = Zero
            }
        }
    }

    Scope (_SB)
    {
        Device (MCFG)
        {
            Name (_HID, EisaId ("PNP0C02") /* PNP Motherboard Resources */)  // _HID: Hardware ID
            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                DWordMemory (ResourceConsumer, PosDecode, MinFixed, MaxFixed, NonCacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0xF8000000,         // Range Minimum
                    0xFBFFFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x04000000,         // Length
                    ,, , AddressRangeMemory, TypeStatic)
            })
        }

        Device (PWRB)
        {
            Name (_HID, EisaId ("PNP0C0C") /* Power Button Device */)  // _HID: Hardware ID
        }

        Device (LID0)
        {
            Name (_HID, EisaId ("PNP0C0D") /* Lid Device */)  // _HID: Hardware ID
            Name (LSTS, Zero)
            Method (_LID, 0, NotSerialized)  // _LID: Lid Status
            {
                If (ECOK)
                {
                    If ((^^PCI0.LPC.EC0.ECLS == One))
                    {
                        LSTS = Zero
                    }
                    Else
                    {
                        LSTS = One
                    }

                    If (IGDS)
                    {
                        LIDS = LSTS /* \_SB_.LID0.LSTS */
                        ^^PCI0.OVGA.CLID = LSTS /* \_SB_.LID0.LSTS */
                    }

                    Return (LSTS) /* \_SB_.LID0.LSTS */
                }
                Else
                {
                    If (IGDS)
                    {
                        ^^PCI0.OVGA.CLID = LIDS /* \LIDS */
                    }

                    Return (LIDS) /* \LIDS */
                }
            }
        }

        Device (SLPB)
        {
            Name (_HID, EisaId ("PNP0C0E") /* Sleep Button Device */)  // _HID: Hardware ID
        }

        Method (GBFE, 3, NotSerialized)
        {
            CreateByteField (Arg0, Arg1, TIDX)
            Arg2 = TIDX /* \_SB_.GBFE.TIDX */
        }

        Method (PBFE, 3, NotSerialized)
        {
            CreateByteField (Arg0, Arg1, TIDX)
            TIDX = Arg2
        }

        Method (ITOS, 1, NotSerialized)
        {
            Local0 = Buffer (0x09)
                {
                    "        "
                }
            Local7 = Buffer (0x11)
                {
                    "0123456789ABCDEF"
                }
            Local1 = 0x08
            Local2 = Zero
            Local3 = Zero
            While (Local1)
            {
                Local1--
                Local4 = ((Arg0 >> (Local1 << 0x02)) & 0x0F)
                If (Local4)
                {
                    Local3 = Ones
                }

                If (Local3)
                {
                    GBFE (Local7, Local4, RefOf (Local5))
                    PBFE (Local0, Local2, Local5)
                    Local2++
                }
            }

            Return (Local0)
        }

        Device (ACAD)
        {
            Name (_HID, "ACPI0003" /* Power Source Device */)  // _HID: Hardware ID
            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                _SB, 
            })
            Name (ACP, Ones)
            Method (_PSR, 0, NotSerialized)  // _PSR: Power Source
            {
                If (ECOK)
                {
                    Local0 = (One & ^^PCI0.LPC.EC0.SW2S) /* \_SB_.PCI0.LPC_.EC0_.SW2S */
                    PWRS = Local0
                    TRAP (TRTP, PSSS)
                    Return (Local0)
                }

                PWRS = ACPS /* \ACPS */
                Return (ACPS) /* \ACPS */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }
        }

        Device (BAT0)
        {
            Name (FRST, One)
            Name (_HID, EisaId ("PNP0C0A") /* Control Method Battery */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                _SB, 
            })
            Name (PBIF, Package (0x0D)
            {
                One, 
                Ones, 
                Ones, 
                One, 
                Ones, 
                0xFA, 
                0x96, 
                0x0A, 
                0x19, 
                "BAT1", 
                " ", 
                " ", 
                " "
            })
            Name (PBST, Package (0x04)
            {
                Zero, 
                Ones, 
                Ones, 
                0x2710
            })
            Name (BAST, Zero)
            Name (B1ST, 0x0F)
            Name (B1WT, Zero)
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (ECOK)
                {
                    If (^^PCI0.LPC.EC0.MBTS)
                    {
                        B1ST = 0x1F
                    }
                    Else
                    {
                        B1ST = 0x0F
                    }
                }
                Else
                {
                    B1ST = 0x0F
                }

                Return (B1ST) /* \_SB_.BAT0.B1ST */
            }

            Method (_BIF, 0, NotSerialized)  // _BIF: Battery Information
            {
                If (ECOK)
                {
                    If (^^PCI0.LPC.EC0.MBTS)
                    {
                        UPBI ()
                    }
                    Else
                    {
                        IVBI ()
                    }
                }
                Else
                {
                    IVBI ()
                }

                Return (PBIF) /* \_SB_.BAT0.PBIF */
            }

            Method (_BST, 0, NotSerialized)  // _BST: Battery Status
            {
                If (ECOK)
                {
                    If (^^PCI0.LPC.EC0.MBTS)
                    {
                        UPBS ()
                    }
                    Else
                    {
                        IVBS ()
                    }
                }
                Else
                {
                    IVBS ()
                }

                Return (PBST) /* \_SB_.BAT0.PBST */
            }

            Method (UPBI, 0, NotSerialized)
            {
                If (!^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x10, RefOf (Local5)))
                {
                    If ((Local5 && !(Local5 & 0x8000)))
                    {
                        Local5 >>= 0x05
                        Local5 <<= 0x05
                        PBIF [0x02] = Local5
                        Local2 = (Local5 / 0x64)
                        Local2 += One
                        Local4 = (Local2 * 0x05)
                        PBIF [0x05] = (Local4 + 0x02)
                        Local4 = (Local2 * 0x03)
                        PBIF [0x06] = (Local4 + 0x02)
                    }
                }

                Local0 = ^^PCI0.LPC.EC0.BCLB /* \_SB_.PCI0.LPC_.EC0_.BCLB */
                Local1 = ^^PCI0.LPC.EC0.BCHB /* \_SB_.PCI0.LPC_.EC0_.BCHB */
                Local1 <<= 0x08
                Local0 |= Local1
                PBIF [One] = Local0
                Local0 = ^^PCI0.LPC.EC0.BVLB /* \_SB_.PCI0.LPC_.EC0_.BVLB */
                Local1 = ^^PCI0.LPC.EC0.BVHB /* \_SB_.PCI0.LPC_.EC0_.BVHB */
                Local1 <<= 0x08
                Local0 |= Local1
                PBIF [0x04] = Local0
                If (^^PCI0.LPC.EC0.MBNH)
                {
                    PBIF [0x09] = "OANI$"
                    PBIF [0x0B] = "NiMH"
                }
                Else
                {
                    Sleep (0x32)
                    PBIF [0x0B] = "LION"
                }

                PBIF [0x09] = "Primary"
                UPUM ()
                PBIF [Zero] = One
            }

            Method (UPUM, 0, NotSerialized)
            {
                Local0 = Buffer (0x0A)
                    {
                        /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                        /* 0008 */  0x00, 0x00                                       // ..
                    }
                Local6 = Buffer (0x05)
                    {
                         0x36, 0x35, 0x35, 0x33, 0x35                     // 65535
                    }
                Local7 = Buffer (0x05)
                    {
                         0x31, 0x32, 0x33, 0x32, 0x31                     // 12321
                    }
                PBIF [0x0C] = "Hewlett-Packard"
            }

            Method (UPBS, 0, NotSerialized)
            {
                Local5 = B1B2 (^^PCI0.LPC.EC0.MBR0, ^^PCI0.LPC.EC0.MBR1)
                If (!(Local5 & 0x8000))
                {
                    Local5 >>= 0x05
                    Local5 <<= 0x05
                    If ((Local5 != DerefOf (PBST [0x02])))
                    {
                        PBST [0x02] = Local5
                    }
                }

                PBST [0x03] = B1B2 (^^PCI0.LPC.EC0.MBC0, ^^PCI0.LPC.EC0.MBC1)
                PBST [Zero] = ^^PCI0.LPC.EC0.MBST /* \_SB_.PCI0.LPC_.EC0_.MBST */
            }

            Method (IVBI, 0, NotSerialized)
            {
                PBIF [One] = Ones
                PBIF [0x02] = Ones
                PBIF [0x04] = Ones
                PBIF [0x09] = "Bad"
                PBIF [0x0A] = "Bad"
                PBIF [0x0B] = "Bad"
                PBIF [0x0C] = "Bad"
            }

            Method (IVBS, 0, NotSerialized)
            {
                PBST [Zero] = Zero
                PBST [One] = Ones
                PBST [0x02] = Ones
                PBST [0x03] = 0x2710
            }
        }

        Device (PCI0)
        {
            Name (_HID, EisaId ("PNP0A08") /* PCI Express Bus */)  // _HID: Hardware ID
            Name (_CID, EisaId ("PNP0A03") /* PCI Bus */)  // _CID: Compatible ID
            Name (_ADR, Zero)  // _ADR: Address
            Name (SUPP, Zero)
            Name (CTRL, Zero)
            Method (_OSC, 4, NotSerialized)  // _OSC: Operating System Capabilities
            {
                CreateDWordField (Arg3, Zero, CDW1)
                CreateDWordField (Arg3, 0x04, CDW2)
                CreateDWordField (Arg3, 0x08, CDW3)
                If ((Arg0 == ToUUID ("33db4d5b-1ff7-401c-9657-7441c03dd766") /* PCI Host Bridge Device */))
                {
                    SUPP = CDW2 /* \_SB_.PCI0._OSC.CDW2 */
                    CTRL = CDW3 /* \_SB_.PCI0._OSC.CDW3 */
                    CTRL &= 0x1E
                    CTRL &= 0x1D
                    If (~(CDW1 & One)){}
                    If ((CDW3 != CTRL))
                    {
                        CDW1 |= 0x10
                    }

                    CDW3 = CTRL /* \_SB_.PCI0.CTRL */
                    Return (Arg3)
                }
                Else
                {
                    CDW1 |= 0x04
                    Return (Arg3)
                }
            }

            Name (TPOS, Zero)
            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                If (CondRefOf (_OSI, Local0))
                {
                    If (_OSI ("Linux"))
                    {
                        OSYS = 0x03E8
                        TPOS = 0x80
                    }
                    Else
                    {
                        OSYS = 0x07D1
                        TPOS = 0x08
                    }

                    If (_OSI ("Windows 2001 SP2"))
                    {
                        OSYS = 0x07D2
                        TPOS = 0x11
                    }

                    If (_OSI ("Windows 2006"))
                    {
                        OSYS = 0x07D6
                        TPOS = 0x40
                    }

                    If (_OSI ("Windows 2009"))
                    {
                        OSYS = 0x07D9
                    }
                }
                Else
                {
                    OSYS = 0x07D0
                    TPOS = 0x04
                }
            }

            OperationRegion (HBUS, PCI_Config, 0x40, 0xC0)
            Field (HBUS, DWordAcc, NoLock, Preserve)
            {
                EPEN,   1, 
                    ,   11, 
                EPBR,   20, 
                Offset (0x08), 
                MHEN,   1, 
                    ,   13, 
                MHBR,   18, 
                Offset (0x20), 
                PXEN,   1, 
                PXSZ,   2, 
                    ,   23, 
                PXBR,   6, 
                Offset (0x28), 
                DIEN,   1, 
                    ,   11, 
                DIBR,   20, 
                Offset (0x30), 
                IPEN,   1, 
                    ,   11, 
                IPBR,   20, 
                Offset (0x50), 
                    ,   4, 
                PM0H,   2, 
                Offset (0x51), 
                PM1L,   2, 
                    ,   2, 
                PM1H,   2, 
                Offset (0x52), 
                PM2L,   2, 
                    ,   2, 
                PM2H,   2, 
                Offset (0x53), 
                PM3L,   2, 
                    ,   2, 
                PM3H,   2, 
                Offset (0x54), 
                PM4L,   2, 
                    ,   2, 
                PM4H,   2, 
                Offset (0x55), 
                PM5L,   2, 
                    ,   2, 
                PM5H,   2, 
                Offset (0x56), 
                PM6L,   2, 
                    ,   2, 
                PM6H,   2, 
                Offset (0x57), 
                    ,   7, 
                HENA,   1, 
                Offset (0x62), 
                TUUD,   16, 
                Offset (0x70), 
                    ,   4, 
                TLUD,   12, 
                Offset (0x89), 
                    ,   3, 
                GTSE,   1, 
                Offset (0x8A)
            }

            OperationRegion (MCHT, SystemMemory, 0xFED11000, 0xFF)
            Field (MCHT, ByteAcc, NoLock, Preserve)
            {
                Offset (0x1E), 
                T0IS,   16, 
                Offset (0x5E), 
                T1IS,   16, 
                Offset (0xEF), 
                ESCS,   8
            }

            Name (BUF0, ResourceTemplate ()
            {
                WordBusNumber (ResourceProducer, MinFixed, MaxFixed, PosDecode,
                    0x0000,             // Granularity
                    0x0000,             // Range Minimum
                    0x00FF,             // Range Maximum
                    0x0000,             // Translation Offset
                    0x0100,             // Length
                    ,, )
                DWordIO (ResourceProducer, MinFixed, MaxFixed, PosDecode, EntireRange,
                    0x00000000,         // Granularity
                    0x00000000,         // Range Minimum
                    0x00000CF7,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00000CF8,         // Length
                    ,, , TypeStatic, DenseTranslation)
                IO (Decode16,
                    0x0CF8,             // Range Minimum
                    0x0CF8,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    )
                DWordIO (ResourceProducer, MinFixed, MaxFixed, PosDecode, EntireRange,
                    0x00000000,         // Granularity
                    0x00000D00,         // Range Minimum
                    0x0000FFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x0000F300,         // Length
                    ,, , TypeStatic, DenseTranslation)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000A0000,         // Range Minimum
                    0x000BFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00020000,         // Length
                    ,, , AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000C0000,         // Range Minimum
                    0x000C3FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y00, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000C4000,         // Range Minimum
                    0x000C7FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y01, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000C8000,         // Range Minimum
                    0x000CBFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y02, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000CC000,         // Range Minimum
                    0x000CFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y03, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000D0000,         // Range Minimum
                    0x000D3FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y04, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000D4000,         // Range Minimum
                    0x000D7FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y05, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000D8000,         // Range Minimum
                    0x000DBFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y06, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000DC000,         // Range Minimum
                    0x000DFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y07, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000E0000,         // Range Minimum
                    0x000E3FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y08, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000E4000,         // Range Minimum
                    0x000E7FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y09, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000E8000,         // Range Minimum
                    0x000EBFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y0A, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000EC000,         // Range Minimum
                    0x000EFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y0B, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000F0000,         // Range Minimum
                    0x000FFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00010000,         // Length
                    ,, _Y0C, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x00000000,         // Range Minimum
                    0xFEBFFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00000000,         // Length
                    ,, _Y0E, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0xFED40000,         // Range Minimum
                    0xFED44FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00000000,         // Length
                    ,, _Y0D, AddressRangeMemory, TypeStatic)
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                If (PM1L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y00._LEN, C0LN)  // _LEN: Length
                    C0LN = Zero
                }

                If ((PM1L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y00._RW, C0RW)  // _RW_: Read-Write Status
                    C0RW = Zero
                }

                If (PM1H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y01._LEN, C4LN)  // _LEN: Length
                    C4LN = Zero
                }

                If ((PM1H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y01._RW, C4RW)  // _RW_: Read-Write Status
                    C4RW = Zero
                }

                If (PM2L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y02._LEN, C8LN)  // _LEN: Length
                    C8LN = Zero
                }

                If ((PM2L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y02._RW, C8RW)  // _RW_: Read-Write Status
                    C8RW = Zero
                }

                If (PM2H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y03._LEN, CCLN)  // _LEN: Length
                    CCLN = Zero
                }

                If ((PM2H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y03._RW, CCRW)  // _RW_: Read-Write Status
                    CCRW = Zero
                }

                If (PM3L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y04._LEN, D0LN)  // _LEN: Length
                    D0LN = Zero
                }

                If ((PM3L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y04._RW, D0RW)  // _RW_: Read-Write Status
                    D0RW = Zero
                }

                If (PM3H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y05._LEN, D4LN)  // _LEN: Length
                    D4LN = Zero
                }

                If ((PM3H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y05._RW, D4RW)  // _RW_: Read-Write Status
                    D4RW = Zero
                }

                If (PM4L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y06._LEN, D8LN)  // _LEN: Length
                    D8LN = Zero
                }

                If ((PM4L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y06._RW, D8RW)  // _RW_: Read-Write Status
                    D8RW = Zero
                }

                If (PM4H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y07._LEN, DCLN)  // _LEN: Length
                    DCLN = Zero
                }

                If ((PM4H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y07._RW, DCRW)  // _RW_: Read-Write Status
                    DCRW = Zero
                }

                If (PM5L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y08._LEN, E0LN)  // _LEN: Length
                    E0LN = Zero
                }

                If ((PM5L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y08._RW, E0RW)  // _RW_: Read-Write Status
                    E0RW = Zero
                }

                If (PM5H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y09._LEN, E4LN)  // _LEN: Length
                    E4LN = Zero
                }

                If ((PM5H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y09._RW, E4RW)  // _RW_: Read-Write Status
                    E4RW = Zero
                }

                If (PM6L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0A._LEN, E8LN)  // _LEN: Length
                    E8LN = Zero
                }

                If ((PM6L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0A._RW, E8RW)  // _RW_: Read-Write Status
                    E8RW = Zero
                }

                If (PM6H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0B._LEN, ECLN)  // _LEN: Length
                    ECLN = Zero
                }

                If ((PM6H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0B._RW, ECRW)  // _RW_: Read-Write Status
                    ECRW = Zero
                }

                If (PM0H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0C._LEN, F0LN)  // _LEN: Length
                    F0LN = Zero
                }

                If ((PM0H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0C._RW, F0RW)  // _RW_: Read-Write Status
                    F0RW = Zero
                }

                If ((^LPC.TPM.ACC0 != 0xFF))
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0D._LEN, TPML)  // _LEN: Length
                    TPML = 0x5000
                }

                CreateDWordField (BUF0, \_SB.PCI0._Y0E._MIN, M1MN)  // _MIN: Minimum Base Address
                CreateDWordField (BUF0, \_SB.PCI0._Y0E._MAX, M1MX)  // _MAX: Maximum Base Address
                CreateDWordField (BUF0, \_SB.PCI0._Y0E._LEN, M1LN)  // _LEN: Length
                M1MN = (TLUD << 0x14)
                M1LN = ((M1MX - M1MN) + One)
                Return (BUF0) /* \_SB_.PCI0.BUF0 */
            }

            Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
            {
                If ((GPIC == Zero))
                {
                    Return (Package (0x1A)
                    {
                        Package (0x04)
                        {
                            0x0001FFFF, 
                            Zero, 
                            ^LPC.LNKA, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0001FFFF, 
                            One, 
                            ^LPC.LNKB, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0001FFFF, 
                            0x02, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0001FFFF, 
                            0x03, 
                            ^LPC.LNKD, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0002FFFF, 
                            Zero, 
                            ^LPC.LNKA, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            Zero, 
                            ^LPC.LNKA, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            One, 
                            ^LPC.LNKB, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            0x02, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            0x03, 
                            ^LPC.LNKD, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            Zero, 
                            ^LPC.LNKA, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            One, 
                            ^LPC.LNKF, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            0x02, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            0x03, 
                            ^LPC.LNKD, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001BFFFF, 
                            Zero, 
                            ^LPC.LNKG, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            Zero, 
                            ^LPC.LNKB, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            One, 
                            ^LPC.LNKA, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            0x02, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            0x03, 
                            ^LPC.LNKD, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            Zero, 
                            ^LPC.LNKE, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            One, 
                            ^LPC.LNKD, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            0x02, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            0x03, 
                            ^LPC.LNKA, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            Zero, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            One, 
                            ^LPC.LNKD, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            0x02, 
                            ^LPC.LNKC, , 
                            Zero
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            0x03, 
                            ^LPC.LNKA, , 
                            Zero
                        }
                    })
                }
                Else
                {
                    Return (Package (0x1A)
                    {
                        Package (0x04)
                        {
                            0x0001FFFF, 
                            Zero, 
                            Zero, 
                            0x10
                        }, 

                        Package (0x04)
                        {
                            0x0001FFFF, 
                            One, 
                            Zero, 
                            0x11
                        }, 

                        Package (0x04)
                        {
                            0x0001FFFF, 
                            0x02, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x0001FFFF, 
                            0x03, 
                            Zero, 
                            0x13
                        }, 

                        Package (0x04)
                        {
                            0x0002FFFF, 
                            Zero, 
                            Zero, 
                            0x10
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            Zero, 
                            Zero, 
                            0x10
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            One, 
                            Zero, 
                            0x11
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            0x02, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x0003FFFF, 
                            0x03, 
                            Zero, 
                            0x13
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            Zero, 
                            Zero, 
                            0x10
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            One, 
                            Zero, 
                            0x15
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            0x02, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x001AFFFF, 
                            0x03, 
                            Zero, 
                            0x13
                        }, 

                        Package (0x04)
                        {
                            0x001BFFFF, 
                            Zero, 
                            Zero, 
                            0x16
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            Zero, 
                            Zero, 
                            0x11
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            One, 
                            Zero, 
                            0x10
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            0x02, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x001CFFFF, 
                            0x03, 
                            Zero, 
                            0x13
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            Zero, 
                            Zero, 
                            0x14
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            One, 
                            Zero, 
                            0x13
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            0x02, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x001DFFFF, 
                            0x03, 
                            Zero, 
                            0x10
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            Zero, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            One, 
                            Zero, 
                            0x13
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            0x02, 
                            Zero, 
                            0x12
                        }, 

                        Package (0x04)
                        {
                            0x001FFFFF, 
                            0x03, 
                            Zero, 
                            0x10
                        }
                    })
                }
            }

            Device (OVGA)
            {
                Name (_ADR, 0x00020000)  // _ADR: Address
                Method (_DOS, 1, NotSerialized)  // _DOS: Disable Output Switching
                {
                    DSEN = (Arg0 & 0x07)
                }

                Method (_DOD, 0, NotSerialized)  // _DOD: Display Output Devices
                {
                    NDID = Zero
                    If ((DIDL != Zero))
                    {
                        DID1 = SDDL (DID1)
                    }

                    If ((DDL2 != Zero))
                    {
                        DID2 = SDDL (DID2)
                    }

                    If ((DDL3 != Zero))
                    {
                        DID3 = SDDL (DID3)
                    }

                    If ((DDL4 != Zero))
                    {
                        DID4 = SDDL (DID4)
                    }

                    If ((DDL5 != Zero))
                    {
                        DID5 = SDDL (DID5)
                    }

                    If ((NDID == One))
                    {
                        Name (TMP1, Package (0x01)
                        {
                            Ones
                        })
                        TMP1 [Zero] = (0x00010000 | DID1) /* \DID1 */
                        Return (TMP1) /* \_SB_.PCI0.OVGA._DOD.TMP1 */
                    }

                    If ((NDID == 0x02))
                    {
                        Name (TMP2, Package (0x02)
                        {
                            Ones, 
                            Ones
                        })
                        TMP2 [Zero] = (0x00010000 | DID1) /* \DID1 */
                        TMP2 [One] = (0x00010000 | DID2) /* \DID2 */
                        Return (TMP2) /* \_SB_.PCI0.OVGA._DOD.TMP2 */
                    }

                    If ((NDID == 0x03))
                    {
                        Name (TMP3, Package (0x03)
                        {
                            Ones, 
                            Ones, 
                            Ones
                        })
                        TMP3 [Zero] = (0x00010000 | DID1) /* \DID1 */
                        TMP3 [One] = (0x00010000 | DID2) /* \DID2 */
                        TMP3 [0x02] = (0x00010000 | DID3) /* \DID3 */
                        Return (TMP3) /* \_SB_.PCI0.OVGA._DOD.TMP3 */
                    }

                    If ((NDID == 0x04))
                    {
                        Name (TMP4, Package (0x04)
                        {
                            Ones, 
                            Ones, 
                            Ones, 
                            Ones
                        })
                        TMP4 [Zero] = (0x00010000 | DID1) /* \DID1 */
                        TMP4 [One] = (0x00010000 | DID2) /* \DID2 */
                        TMP4 [0x02] = (0x00010000 | DID3) /* \DID3 */
                        TMP4 [0x03] = (0x00010000 | DID4) /* \DID4 */
                        Return (TMP4) /* \_SB_.PCI0.OVGA._DOD.TMP4 */
                    }

                    If ((NDID > 0x04))
                    {
                        Name (TMP5, Package (0x05)
                        {
                            Ones, 
                            Ones, 
                            Ones, 
                            Ones, 
                            Ones
                        })
                        TMP5 [Zero] = (0x00010000 | DID1) /* \DID1 */
                        TMP5 [One] = (0x00010000 | DID2) /* \DID2 */
                        TMP5 [0x02] = (0x00010000 | DID3) /* \DID3 */
                        TMP5 [0x03] = (0x00010000 | DID4) /* \DID4 */
                        TMP5 [0x04] = (0x00010000 | DID5) /* \DID5 */
                        Return (TMP5) /* \_SB_.PCI0.OVGA._DOD.TMP5 */
                    }

                    Return (Package (0x01)
                    {
                        0x0400
                    })
                }

                Device (DD01)
                {
                    Method (_ADR, 0, Serialized)  // _ADR: Address
                    {
                        If ((DID1 == Zero))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return ((0xFFFF & DID1))
                        }
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        Return (CDDS (DID1))
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (NDDS (DID1))
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If (((Arg0 & 0xC0000000) == 0xC0000000))
                        {
                            CSTE = NSTE /* \NSTE */
                        }
                    }
                }

                Device (DD02)
                {
                    Method (_ADR, 0, Serialized)  // _ADR: Address
                    {
                        If ((DID2 == Zero))
                        {
                            Return (0x02)
                        }
                        Else
                        {
                            Return ((0xFFFF & DID2))
                        }
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        Return (CDDS (DID2))
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (NDDS (DID2))
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If (((Arg0 & 0xC0000000) == 0xC0000000))
                        {
                            CSTE = NSTE /* \NSTE */
                        }
                    }
                }

                Device (DD03)
                {
                    Method (_ADR, 0, Serialized)  // _ADR: Address
                    {
                        DBGD = 0xE3
                        TRAP (TRTI, 0x21)
                        If ((DID3 == Zero))
                        {
                            Return (0x03)
                        }
                        Else
                        {
                            Return ((0xFFFF & DID3))
                        }
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        If ((DID3 == Zero))
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (CDDS (DID3))
                        }
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (NDDS (DID3))
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If (((Arg0 & 0xC0000000) == 0xC0000000))
                        {
                            CSTE = NSTE /* \NSTE */
                        }
                    }

                    Method (_BCL, 0, NotSerialized)  // _BCL: Brightness Control Levels
                    {
                        If ((LCDD == 0x2774AF06))
                        {
                            Return (BCLT) /* \BCLT */
                        }
                        Else
                        {
                            Return (BCLT) /* \BCLT */
                        }
                    }

                    Method (_BCM, 1, NotSerialized)  // _BCM: Brightness Control Method
                    {
                        If (ECOK)
                        {
                            SBCM (Arg0)
                        }
                    }

                    Method (_BQC, 0, NotSerialized)  // _BQC: Brightness Query Current
                    {
                        If (ECOK)
                        {
                            Return (GBQC ())
                        }
                        Else
                        {
                            Return (GBQC ())
                        }
                    }

                    Method (GBQC, 0, NotSerialized)
                    {
                        Local0 = Zero
                        Local1 = ^^^LPC.EC0.BRTL /* \_SB_.PCI0.LPC_.EC0_.BRTL */
                        While ((Local0 < 0x0B))
                        {
                            If ((LCDD == 0x2774AF06))
                            {
                                Local2 = DerefOf (BCT2 [Local0])
                            }
                            Else
                            {
                                Local2 = DerefOf (BCT1 [Local0])
                            }

                            If ((Local1 == Local2))
                            {
                                Local2 = (Local0 + 0x02)
                                Local3 = DerefOf (BCLT [Local2])
                                Local0 = 0x0B
                            }

                            Local0++
                        }

                        Return (Local3)
                    }

                    Method (SBCM, 1, NotSerialized)
                    {
                        Local0 = Zero
                        While ((Local0 < 0x0B))
                        {
                            Local1 = (Local0 + 0x02)
                            Local2 = DerefOf (BCLT [Local1])
                            If ((Arg0 == Local2))
                            {
                                If ((LCDD == 0x2774AF06))
                                {
                                    ^^^LPC.EC0.BRTL = DerefOf (BCT2 [Local0])
                                }
                                Else
                                {
                                    ^^^LPC.EC0.BRTL = DerefOf (BCT1 [Local0])
                                }

                                Local0 = 0x0B
                            }

                            Local0++
                        }
                    }
                }

                Device (DD04)
                {
                    Method (_ADR, 0, Serialized)  // _ADR: Address
                    {
                        If ((DID4 == Zero))
                        {
                            Return (0x04)
                        }
                        Else
                        {
                            Return ((0xFFFF & DID4))
                        }
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        If ((DID4 == Zero))
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (CDDS (DID4))
                        }
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (NDDS (DID4))
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If (((Arg0 & 0xC0000000) == 0xC0000000))
                        {
                            CSTE = NSTE /* \NSTE */
                        }
                    }
                }

                Device (DD05)
                {
                    Method (_ADR, 0, Serialized)  // _ADR: Address
                    {
                        If ((DID5 == Zero))
                        {
                            Return (0x05)
                        }
                        Else
                        {
                            Return ((0xFFFF & DID5))
                        }
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        If ((DID5 == Zero))
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (CDDS (DID5))
                        }
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (NDDS (DID5))
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If (((Arg0 & 0xC0000000) == 0xC0000000))
                        {
                            CSTE = NSTE /* \NSTE */
                        }
                    }
                }

                Method (SDDL, 1, NotSerialized)
                {
                    NDID++
                    Local0 = (Arg0 & 0x0F0F)
                    Local1 = (0x80000000 | Local0)
                    If ((DIDL == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL2 == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL3 == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL4 == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL5 == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL6 == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL7 == Local0))
                    {
                        Return (Local1)
                    }

                    If ((DDL8 == Local0))
                    {
                        Return (Local1)
                    }

                    Return (Zero)
                }

                Method (CDDS, 1, NotSerialized)
                {
                    If ((CADL == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL2 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL3 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL4 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL5 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL6 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL7 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    If ((CAL8 == (Arg0 & 0x0F0F)))
                    {
                        Return (0x1F)
                    }

                    Return (0x1D)
                }

                Method (NDDS, 1, NotSerialized)
                {
                    If ((NADL == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL2 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL3 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL4 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL5 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL6 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL7 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    If ((NDL8 == (Arg0 & 0x0F0F)))
                    {
                        Return (One)
                    }

                    Return (Zero)
                }

                Scope (^^PCI0)
                {
                    OperationRegion (MCHP, PCI_Config, 0x40, 0xC0)
                    Field (MCHP, AnyAcc, NoLock, Preserve)
                    {
                        Offset (0x60), 
                        TASM,   10, 
                        Offset (0x62)
                    }
                }

                OperationRegion (IGDP, PCI_Config, 0x40, 0xC0)
                Field (IGDP, AnyAcc, NoLock, Preserve)
                {
                    Offset (0x12), 
                        ,   1, 
                    GIVD,   1, 
                        ,   2, 
                    GUMA,   3, 
                    Offset (0x14), 
                        ,   4, 
                    GMFN,   1, 
                    Offset (0x18), 
                    Offset (0xA4), 
                    ASLE,   8, 
                    Offset (0xA8), 
                    GSSE,   1, 
                    GSSB,   14, 
                    GSES,   1, 
                    Offset (0xB0), 
                        ,   12, 
                    CDVL,   1, 
                    Offset (0xB2), 
                    Offset (0xB5), 
                    LBPC,   8, 
                    Offset (0xBC), 
                    ASLS,   32
                }

                OperationRegion (IGDM, SystemMemory, ASLB, 0x2000)
                Field (IGDM, AnyAcc, NoLock, Preserve)
                {
                    SIGN,   128, 
                    SIZE,   32, 
                    OVER,   32, 
                    SVER,   256, 
                    VVER,   128, 
                    GVER,   128, 
                    MBOX,   32, 
                    DMOD,   32, 
                    Offset (0x100), 
                    DRDY,   32, 
                    CSTS,   32, 
                    CEVT,   32, 
                    Offset (0x120), 
                    DIDL,   32, 
                    DDL2,   32, 
                    DDL3,   32, 
                    DDL4,   32, 
                    DDL5,   32, 
                    DDL6,   32, 
                    DDL7,   32, 
                    DDL8,   32, 
                    CPDL,   32, 
                    CPL2,   32, 
                    CPL3,   32, 
                    CPL4,   32, 
                    CPL5,   32, 
                    CPL6,   32, 
                    CPL7,   32, 
                    CPL8,   32, 
                    CADL,   32, 
                    CAL2,   32, 
                    CAL3,   32, 
                    CAL4,   32, 
                    CAL5,   32, 
                    CAL6,   32, 
                    CAL7,   32, 
                    CAL8,   32, 
                    NADL,   32, 
                    NDL2,   32, 
                    NDL3,   32, 
                    NDL4,   32, 
                    NDL5,   32, 
                    NDL6,   32, 
                    NDL7,   32, 
                    NDL8,   32, 
                    ASLP,   32, 
                    TIDX,   32, 
                    CHPD,   32, 
                    CLID,   32, 
                    CDCK,   32, 
                    SXSW,   32, 
                    EVTS,   32, 
                    CNOT,   32, 
                    NRDY,   32, 
                    Offset (0x200), 
                    SCIE,   1, 
                    GEFC,   4, 
                    GXFC,   3, 
                    GESF,   8, 
                    Offset (0x204), 
                    PARM,   32, 
                    DSLP,   32, 
                    Offset (0x300), 
                    ARDY,   32, 
                    ASLC,   32, 
                    TCHE,   32, 
                    ALSI,   32, 
                    BCLP,   32, 
                    PFIT,   32, 
                    CBLV,   32, 
                    BCLM,   320, 
                    CPFM,   32, 
                    EPFM,   32, 
                    PLUT,   592, 
                    PFMB,   32, 
                    CCDV,   32, 
                    PCFT,   32, 
                    Offset (0x400), 
                    GVD1,   49152, 
                    PHED,   32, 
                    BDDC,   2048
                }

                Name (DBTB, Package (0x15)
                {
                    Zero, 
                    0x07, 
                    0x38, 
                    0x01C0, 
                    0x0E00, 
                    0x3F, 
                    0x01C7, 
                    0x0E07, 
                    0x01F8, 
                    0x0E38, 
                    0x0FC0, 
                    Zero, 
                    Zero, 
                    Zero, 
                    Zero, 
                    Zero, 
                    0x7000, 
                    0x7007, 
                    0x7038, 
                    0x71C0, 
                    0x7E00
                })
                Name (CDCT, Package (0x05)
                {
                    Package (0x02)
                    {
                        0xE4, 
                        0x0140
                    }, 

                    Package (0x02)
                    {
                        0xDE, 
                        0x014D
                    }, 

                    Package (0x02)
                    {
                        0xDE, 
                        0x014D
                    }, 

                    Package (0x02)
                    {
                        Zero, 
                        Zero
                    }, 

                    Package (0x02)
                    {
                        0xDE, 
                        0x014D
                    }
                })
                Name (SUCC, One)
                Name (NVLD, 0x02)
                Name (CRIT, 0x04)
                Name (NCRT, 0x06)
                Method (GSCI, 0, Serialized)
                {
                    Method (GBDA, 0, Serialized)
                    {
                        If ((GESF == Zero))
                        {
                            PARM = 0x0679
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == One))
                        {
                            PARM = 0x0240
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x04))
                        {
                            PARM &= 0xEFFF0000
                            PARM &= (DerefOf (DBTB [IBTT]) << 0x10)
                            PARM |= IBTT /* \IBTT */
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x05))
                        {
                            PARM = IPSC /* \IPSC */
                            PARM |= (IPAT << 0x08)
                            PARM += 0x0100
                            PARM |= (LIDS << 0x10)
                            PARM += 0x00010000
                            PARM |= (IBIA << 0x14)
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x06))
                        {
                            PARM = ITVF /* \ITVF */
                            PARM |= (ITVM << 0x04)
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x07))
                        {
                            PARM = GIVD /* \_SB_.PCI0.OVGA.GIVD */
                            PARM ^= One
                            PARM |= (GMFN << One)
                            PARM |= 0x1800
                            PARM |= (IDMS << 0x11)
                            PARM |= (DerefOf (DerefOf (CDCT [HVCO]) [CDVL]) << 
                                0x15)
                            GESF = One
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x0A))
                        {
                            PARM = Zero
                            If (ISSC)
                            {
                                PARM |= 0x03
                            }

                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x0B))
                        {
                            PARM = KSV0 /* \KSV0 */
                            GESF = KSV1 /* \KSV1 */
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        GESF = Zero
                        Return (CRIT) /* \_SB_.PCI0.OVGA.CRIT */
                    }

                    Method (SBCB, 0, Serialized)
                    {
                        If ((GESF == Zero))
                        {
                            PARM = Zero
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == One))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x03))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x04))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x05))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x06))
                        {
                            ITVF = (PARM & 0x0F)
                            ITVM = ((PARM & 0xF0) >> 0x04)
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x07))
                        {
                            If ((PARM == Zero))
                            {
                                Local0 = CLID /* \_SB_.PCI0.OVGA.CLID */
                                If ((0x80000000 & Local0))
                                {
                                    CLID &= 0x0F
                                    GLID (CLID)
                                }
                            }

                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x08))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x09))
                        {
                            IBTT = (PARM & 0xFF)
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x0A))
                        {
                            IPSC = (PARM & 0xFF)
                            If (((PARM >> 0x08) & 0xFF))
                            {
                                IPAT = ((PARM >> 0x08) & 0xFF)
                                IPAT--
                            }

                            IBIA = ((PARM >> 0x14) & 0x07)
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x0B))
                        {
                            IF1E = ((PARM >> One) & One)
                            If ((PARM & 0x0001E000))
                            {
                                IDMS = ((PARM >> 0x0D) & 0x0F)
                            }
                            Else
                            {
                                IDMS = ((PARM >> 0x11) & 0x0F)
                            }

                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x10))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x11))
                        {
                            PARM = (LIDS << 0x08)
                            PARM += 0x0100
                            GESF = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x12))
                        {
                            If ((PARM & One))
                            {
                                If (((PARM >> One) == One))
                                {
                                    ISSC = One
                                }
                                Else
                                {
                                    GESF = Zero
                                    Return (CRIT) /* \_SB_.PCI0.OVGA.CRIT */
                                }
                            }
                            Else
                            {
                                ISSC = Zero
                            }

                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x13))
                        {
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        If ((GESF == 0x14))
                        {
                            PAVP = (PARM & 0x0F)
                            GESF = Zero
                            PARM = Zero
                            Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                        }

                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.OVGA.SUCC */
                    }

                    If ((GEFC == 0x04))
                    {
                        GXFC = GBDA ()
                    }

                    If ((GEFC == 0x06))
                    {
                        GXFC = SBCB ()
                    }

                    GEFC = Zero
                    SCIS = One
                    GSSE = Zero
                    SCIE = Zero
                    Return (Zero)
                }

                Method (PDRD, 0, NotSerialized)
                {
                    If (!DRDY)
                    {
                        Sleep (ASLP)
                    }

                    Return (!DRDY)
                }

                Method (PSTS, 0, NotSerialized)
                {
                    If ((CSTS > 0x02))
                    {
                        Sleep (ASLP)
                    }

                    Return ((CSTS == 0x03))
                }

                Method (GNOT, 2, NotSerialized)
                {
                    If (PDRD ())
                    {
                        Return (One)
                    }

                    CEVT = Arg0
                    CSTS = 0x03
                    If (((CHPD == Zero) && (Arg1 == Zero)))
                    {
                        If (((OSYS > 0x07D0) || (OSYS < 0x07D6)))
                        {
                            Notify (PCI0, Arg1)
                        }
                        Else
                        {
                            Notify (OVGA, Arg1)
                        }
                    }

                    Notify (OVGA, 0x80) // Status Change
                    Return (Zero)
                }

                Method (GHDS, 1, NotSerialized)
                {
                    TIDX = Arg0
                    Return (GNOT (One, Zero))
                }

                Method (GLID, 1, NotSerialized)
                {
                    CLID = Arg0
                    Return (GNOT (0x02, Zero))
                }

                Method (GDCK, 1, NotSerialized)
                {
                    CDCK = Arg0
                    Return (GNOT (0x04, Zero))
                }

                Method (PARD, 0, NotSerialized)
                {
                    If (!ARDY)
                    {
                        Sleep (ASLP)
                    }

                    Return (!ARDY)
                }

                Method (AINT, 2, NotSerialized)
                {
                    If (!(TCHE & (One << Arg0)))
                    {
                        Return (One)
                    }

                    If (PARD ())
                    {
                        Return (One)
                    }

                    If ((Arg0 == 0x02))
                    {
                        If (CPFM)
                        {
                            Local0 = (CPFM & 0x0F)
                            Local1 = (EPFM & 0x0F)
                            If ((Local0 == One))
                            {
                                If ((Local1 & 0x06))
                                {
                                    PFIT = 0x06
                                }
                                ElseIf ((Local1 & 0x08))
                                {
                                    PFIT = 0x08
                                }
                                Else
                                {
                                    PFIT = One
                                }
                            }

                            If ((Local0 == 0x06))
                            {
                                If ((Local1 & 0x08))
                                {
                                    PFIT = 0x08
                                }
                                ElseIf ((Local1 & One))
                                {
                                    PFIT = One
                                }
                                Else
                                {
                                    PFIT = 0x06
                                }
                            }

                            If ((Local0 == 0x08))
                            {
                                If ((Local1 & One))
                                {
                                    PFIT = One
                                }
                                ElseIf ((Local1 & 0x06))
                                {
                                    PFIT = 0x06
                                }
                                Else
                                {
                                    PFIT = 0x08
                                }
                            }
                        }
                        Else
                        {
                            PFIT ^= 0x07
                        }

                        PFIT |= 0x80000000
                        ASLC = 0x04
                    }
                    ElseIf ((Arg0 == One))
                    {
                        BCLP = ((Arg1 * 0xFF) / 0x64)
                        BCLP |= 0x80000000
                        ASLC = 0x02
                    }
                    ElseIf ((Arg0 == Zero))
                    {
                        ALSI = Arg1
                        ASLC = One
                    }
                    Else
                    {
                        Return (One)
                    }

                    LBPC = Zero
                    Return (Zero)
                }

                Method (SCIP, 0, NotSerialized)
                {
                    If ((OVER != Zero))
                    {
                        Return (!GSMI)
                    }

                    Return (Zero)
                }
            }

            Device (PEGP)
            {
                Name (_ADR, 0x00010000)  // _ADR: Address
                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x01)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKA, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x01)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x10
                            }
                        })
                    }
                }

                Device (GFX0)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Name (SWIT, One)
                    Name (CRTA, One)
                    Name (LCDA, One)
                    Name (TV0A, One)
                    Name (HDTV, One)
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_PSC, Zero)  // _PSC: Power State Current
                    Method (_PS0, 0, NotSerialized)  // _PS0: Power State 0
                    {
                        DBGD = 0xE3
                        TRAP (TRTI, 0x21)
                        _PSC = Zero
                    }

                    Method (_PS3, 0, NotSerialized)  // _PS3: Power State 3
                    {
                        _PSC = 0x03
                    }

                    Method (_DOS, 1, NotSerialized)  // _DOS: Disable Output Switching
                    {
                        SWIT = (Arg0 & 0x03)
                    }

                    Method (_DOD, 0, NotSerialized)  // _DOD: Display Output Devices
                    {
                        Return (Package (0x03)
                        {
                            0x00010100, 
                            0x00010118, 
                            0x00010121
                        })
                    }

                    Device (CRT)
                    {
                        Name (_ADR, 0x0100)  // _ADR: Address
                        Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                        {
                            Debug = "CRT -- _DCS"
                            If (CRTA)
                            {
                                Return (0x1F)
                            }
                            Else
                            {
                                Return (0x1D)
                            }
                        }

                        Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                        {
                            Debug = "CRT -- _DGS"
                            If (CRTA)
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                        {
                            Debug = "CRT -- _DSS"
                        }
                    }

                    Device (LCD)
                    {
                        Name (_ADR, 0x0118)  // _ADR: Address
                        Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                        {
                            Debug = "LCD -- _DCS"
                            If (LCDA)
                            {
                                Return (0x1F)
                            }
                            Else
                            {
                                Return (0x1D)
                            }
                        }

                        Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                        {
                            Debug = "LCD -- _DCS"
                            If (LCDA)
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                        {
                            Debug = "LCD -- _DSS"
                        }

                        Method (_BCL, 0, NotSerialized)  // _BCL: Brightness Control Levels
                        {
                            If ((LCDD == 0x2774AF06))
                            {
                                Return (BCLT) /* \BCLT */
                            }
                            Else
                            {
                                Return (BCLT) /* \BCLT */
                            }
                        }

                        Method (_BCM, 1, NotSerialized)  // _BCM: Brightness Control Method
                        {
                            If (ECOK)
                            {
                                SBCM (Arg0)
                            }
                        }

                        Method (_BQC, 0, NotSerialized)  // _BQC: Brightness Query Current
                        {
                            If (ECOK)
                            {
                                Return (GBQC ())
                            }
                            Else
                            {
                                Return (GBQC ())
                            }
                        }

                        Method (GBQC, 0, NotSerialized)
                        {
                            Local0 = Zero
                            Local1 = ^^^^LPC.EC0.BRTL /* \_SB_.PCI0.LPC_.EC0_.BRTL */
                            While ((Local0 < 0x0B))
                            {
                                If ((LCDD == 0x2774AF06))
                                {
                                    Local2 = DerefOf (BCT2 [Local0])
                                }
                                Else
                                {
                                    Local2 = DerefOf (BCT1 [Local0])
                                }

                                If ((Local1 == Local2))
                                {
                                    Local2 = (Local0 + 0x02)
                                    Local3 = DerefOf (BCLT [Local2])
                                    Local0 = 0x0B
                                }

                                Local0++
                            }

                            Return (Local3)
                        }

                        Method (SBCM, 1, NotSerialized)
                        {
                            Local0 = Zero
                            While ((Local0 < 0x0B))
                            {
                                Local1 = (Local0 + 0x02)
                                Local2 = DerefOf (BCLT [Local1])
                                If ((Arg0 == Local2))
                                {
                                    If ((LCDD == 0x2774AF06))
                                    {
                                        ^^^^LPC.EC0.BRTL = DerefOf (BCT2 [Local0])
                                    }
                                    Else
                                    {
                                        ^^^^LPC.EC0.BRTL = DerefOf (BCT1 [Local0])
                                    }

                                    Local0 = 0x0B
                                }

                                Local0++
                            }
                        }
                    }

                    Device (HDMI)
                    {
                        Name (_ADR, 0x0121)  // _ADR: Address
                        Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                        {
                            Debug = "HDMI TV -- _DCS"
                            If (HDTV)
                            {
                                Return (0x1F)
                            }
                            Else
                            {
                                Return (0x1D)
                            }
                        }

                        Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                        {
                            Debug = "HDMI TV -- _DCS"
                            If (HDTV)
                            {
                                Return (One)
                            }
                            Else
                            {
                                Return (Zero)
                            }
                        }

                        Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                        {
                            Debug = "HDMI TV -- _DSS"
                        }
                    }
                }
            }

            Device (LANC)
            {
                Name (_ADR, 0x00190000)  // _ADR: Address
                Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
                {
                    0x0D, 
                    0x04
                })
            }

            Device (P32)
            {
                Name (_ADR, 0x001E0000)  // _ADR: Address
                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    If ((WKPM == One))
                    {
                        Return (Package (0x02)
                        {
                            0x0B, 
                            0x04
                        })
                    }
                    Else
                    {
                        Return (Package (0x02)
                        {
                            0x0B, 
                            Zero
                        })
                    }
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0x0002FFFF, 
                                Zero, 
                                ^^LPC.LNKD, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0x0002FFFF, 
                                One, 
                                ^^LPC.LNKC, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0x0002FFFF, 
                                0x02, 
                                ^^LPC.LNKA, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0x0002FFFF, 
                                0x03, 
                                ^^LPC.LNKB, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0x0002FFFF, 
                                Zero, 
                                Zero, 
                                0x13
                            }, 

                            Package (0x04)
                            {
                                0x0002FFFF, 
                                One, 
                                Zero, 
                                0x12
                            }, 

                            Package (0x04)
                            {
                                0x0002FFFF, 
                                0x02, 
                                Zero, 
                                0x10
                            }, 

                            Package (0x04)
                            {
                                0x0002FFFF, 
                                0x03, 
                                Zero, 
                                0x11
                            }
                        })
                    }
                }
            }

            Device (LPC)
            {
                Name (_ADR, 0x001F0000)  // _ADR: Address
                OperationRegion (PRR0, PCI_Config, 0x60, 0x04)
                Field (PRR0, AnyAcc, NoLock, Preserve)
                {
                    PIRA,   8, 
                    PIRB,   8, 
                    PIRC,   8, 
                    PIRD,   8
                }

                OperationRegion (PRR1, PCI_Config, 0x68, 0x04)
                Field (PRR1, AnyAcc, NoLock, Preserve)
                {
                    PIRE,   8, 
                    PIRF,   8, 
                    PIRG,   8, 
                    PIRH,   8
                }

                OperationRegion (PRR2, PCI_Config, 0x80, 0x02)
                Field (PRR2, AnyAcc, NoLock, Preserve)
                {
                    IODL,   8, 
                    IODH,   8
                }

                Device (LNKA)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, One)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRA & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRA |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRA & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRA & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKA._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRA = Local0
                    }
                }

                Device (LNKB)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x02)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRB & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRB |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRB & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRB & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKB._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRB = Local0
                    }
                }

                Device (LNKC)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x03)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRC & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRC |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRC & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRC & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKC._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRC = Local0
                    }
                }

                Device (LNKD)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x04)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRD & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRD |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRD & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRD & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKD._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRD = Local0
                    }
                }

                Device (LNKE)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x05)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRE & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRE |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRE & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRE & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKE._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRE = Local0
                    }
                }

                Device (LNKF)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x06)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRF & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRF |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRF & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRF & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKF._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRF = Local0
                    }
                }

                Device (LNKG)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x07)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRG & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRG |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRG & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRG & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKG._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRG = Local0
                    }
                }

                Device (LNKH)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x08)  // _UID: Unique ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((PIRH & 0x80))
                        {
                            Return (0x09)
                        }
                        Else
                        {
                            Return (0x0B)
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRH |= 0x80
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUF0, ResourceTemplate ()
                        {
                            IRQ (Level, ActiveLow, Shared, )
                                {0}
                        })
                        CreateWordField (BUF0, One, IRQW)
                        If ((PIRH & 0x80))
                        {
                            Local0 = Zero
                        }
                        Else
                        {
                            Local0 = One
                        }

                        IRQW = (Local0 << (PIRH & 0x0F))
                        Return (BUF0) /* \_SB_.PCI0.LPC_.LNKH._CRS.BUF0 */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IRQ (Level, ActiveLow, Shared, )
                            {3,4,5,7,9,10,11,12}
                    })
                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, One, IRQW)
                        FindSetRightBit (IRQW, Local0)
                        If ((IRQW != Zero))
                        {
                            Local0 &= 0x7F
                            Local0--
                        }
                        Else
                        {
                            Local0 |= 0x80
                        }

                        PIRH = Local0
                    }
                }

                Device (SYSR)
                {
                    Name (_HID, EisaId ("PNP0C02") /* PNP Motherboard Resources */)  // _HID: Hardware ID
                    Name (BUF0, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x002E,             // Range Minimum
                            0x002E,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x004E,             // Range Minimum
                            0x004E,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x164E,             // Range Minimum
                            0x164E,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0061,             // Range Minimum
                            0x0061,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0070,             // Range Minimum
                            0x0070,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0080,             // Range Minimum
                            0x0080,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0092,             // Range Minimum
                            0x0092,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x00B2,             // Range Minimum
                            0x00B2,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0063,             // Range Minimum
                            0x0063,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0065,             // Range Minimum
                            0x0065,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0067,             // Range Minimum
                            0x0067,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0600,             // Range Minimum
                            0x0600,             // Range Maximum
                            0x01,               // Alignment
                            0x10,               // Length
                            )
                        IO (Decode16,
                            0x0610,             // Range Minimum
                            0x0610,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0800,             // Range Minimum
                            0x0800,             // Range Maximum
                            0x01,               // Alignment
                            0x10,               // Length
                            )
                        IO (Decode16,
                            0x0810,             // Range Minimum
                            0x0810,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            )
                        IO (Decode16,
                            0x0820,             // Range Minimum
                            0x0820,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            )
                        IO (Decode16,
                            0x0400,             // Range Minimum
                            0x0400,             // Range Maximum
                            0x01,               // Alignment
                            0x80,               // Length
                            )
                        IO (Decode16,
                            0x0500,             // Range Minimum
                            0x0500,             // Range Maximum
                            0x01,               // Alignment
                            0x40,               // Length
                            )
                        IO (Decode16,
                            0x0380,             // Range Minimum
                            0x0380,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xF8000000,         // Address Base
                            0x04000000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFED1C000,         // Address Base
                            0x00004000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFED10000,         // Address Base
                            0x00004000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFED18000,         // Address Base
                            0x00001000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFED19000,         // Address Base
                            0x00001000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFEC00000,         // Address Base
                            0x00001000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFED20000,         // Address Base
                            0x00020000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFED40000,         // Address Base
                            0x00005000,         // Address Length
                            _Y0F)
                        Memory32Fixed (ReadWrite,
                            0xFED45000,         // Address Base
                            0x0004B000,         // Address Length
                            )
                        Memory32Fixed (ReadWrite,
                            0xFEE00000,         // Address Base
                            0x00001000,         // Address Length
                            )
                    })
                    Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
                    {
                        If ((^^TPM.ACC0 != 0xFF))
                        {
                            CreateDWordField (BUF0, \_SB.PCI0.LPC.SYSR._Y0F._LEN, HTPM)  // _LEN: Length
                            HTPM = Zero
                        }

                        Return (BUF0) /* \_SB_.PCI0.LPC_.SYSR.BUF0 */
                    }
                }

                Device (DMAC)
                {
                    Name (_HID, EisaId ("PNP0200") /* PC-class DMA Controller */)  // _HID: Hardware ID
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0000,             // Range Minimum
                            0x0000,             // Range Maximum
                            0x01,               // Alignment
                            0x20,               // Length
                            )
                        IO (Decode16,
                            0x0081,             // Range Minimum
                            0x0081,             // Range Maximum
                            0x01,               // Alignment
                            0x11,               // Length
                            )
                        IO (Decode16,
                            0x0093,             // Range Minimum
                            0x0093,             // Range Maximum
                            0x01,               // Alignment
                            0x0D,               // Length
                            )
                        IO (Decode16,
                            0x00C0,             // Range Minimum
                            0x00C0,             // Range Maximum
                            0x01,               // Alignment
                            0x20,               // Length
                            )
                        DMA (Compatibility, NotBusMaster, Transfer8_16, )
                            {4}
                    })
                }

                Device (RTC)
                {
                    Name (_HID, EisaId ("PNP0B00") /* AT Real-Time Clock */)  // _HID: Hardware ID
                    Name (BUF0, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x0070,             // Range Minimum
                            0x0070,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            )
                    })
                    Name (BUF1, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x0070,             // Range Minimum
                            0x0070,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            )
                        IRQNoFlags ()
                            {8}
                    })
                    Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
                    {
                        If ((HPTS == One))
                        {
                            Return (BUF0) /* \_SB_.PCI0.LPC_.RTC_.BUF0 */
                        }
                        Else
                        {
                            Return (BUF1) /* \_SB_.PCI0.LPC_.RTC_.BUF1 */
                        }
                    }
                }

                Device (HPET)
                {
                    Name (_HID, EisaId ("PNP0103") /* HPET System Timer */)  // _HID: Hardware ID
                    Name (_CID, EisaId ("PNP0C01") /* System Board */)  // _CID: Compatible ID
                    Name (_STA, 0x0F)  // _STA: Status
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IRQNoFlags ()
                            {0,8,11}
                        Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, ,, )
                        {
                            0x00000017,
                        }
                        Memory32Fixed (ReadWrite,
                            0xFED00000,         // Address Base
                            0x00000400,         // Address Length
                            )
                    })
                }

                Device (PIC)
                {
                    Name (_HID, EisaId ("PNP0000") /* 8259-compatible Programmable Interrupt Controller */)  // _HID: Hardware ID
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0020,             // Range Minimum
                            0x0020,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0024,             // Range Minimum
                            0x0024,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0028,             // Range Minimum
                            0x0028,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x002C,             // Range Minimum
                            0x002C,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0030,             // Range Minimum
                            0x0030,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0034,             // Range Minimum
                            0x0034,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0038,             // Range Minimum
                            0x0038,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x003C,             // Range Minimum
                            0x003C,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00A0,             // Range Minimum
                            0x00A0,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00A4,             // Range Minimum
                            0x00A4,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00A8,             // Range Minimum
                            0x00A8,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00AC,             // Range Minimum
                            0x00AC,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00B0,             // Range Minimum
                            0x00B0,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00B4,             // Range Minimum
                            0x00B4,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00B8,             // Range Minimum
                            0x00B8,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00BC,             // Range Minimum
                            0x00BC,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x04D0,             // Range Minimum
                            0x04D0,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IRQNoFlags ()
                            {2}
                    })
                }

                Device (FPU)
                {
                    Name (_HID, EisaId ("PNP0C04") /* x87-compatible Floating Point Processing Unit */)  // _HID: Hardware ID
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x00F0,             // Range Minimum
                            0x00F0,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IRQNoFlags ()
                            {13}
                    })
                }

                Device (TIMR)
                {
                    Name (_HID, EisaId ("PNP0100") /* PC-class System Timer */)  // _HID: Hardware ID
                    Name (BUF0, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x0040,             // Range Minimum
                            0x0040,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            )
                        IO (Decode16,
                            0x0050,             // Range Minimum
                            0x0050,             // Range Maximum
                            0x10,               // Alignment
                            0x04,               // Length
                            )
                    })
                    Name (BUF1, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x0040,             // Range Minimum
                            0x0040,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            )
                        IO (Decode16,
                            0x0050,             // Range Minimum
                            0x0050,             // Range Maximum
                            0x10,               // Alignment
                            0x04,               // Length
                            )
                        IRQNoFlags ()
                            {0}
                    })
                    Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
                    {
                        If (HPTS)
                        {
                            Return (BUF0) /* \_SB_.PCI0.LPC_.TIMR.BUF0 */
                        }

                        Return (BUF1) /* \_SB_.PCI0.LPC_.TIMR.BUF1 */
                    }
                }

                Device (FWHD)
                {
                    Name (_HID, EisaId ("INT0800") /* Intel 82802 Firmware Hub Device */)  // _HID: Hardware ID
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        Memory32Fixed (ReadOnly,
                            0xFF800000,         // Address Base
                            0x00800000,         // Address Length
                            )
                    })
                }

                Device (KBC)
                {
                    Name (_HID, EisaId ("PNP0303") /* IBM Enhanced Keyboard (101/102-key, PS/2 Mouse) */)  // _HID: Hardware ID
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0060,             // Range Minimum
                            0x0060,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0064,             // Range Minimum
                            0x0064,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IRQ (Edge, ActiveHigh, Exclusive, )
                            {1}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
                    {
                        0x18, 
                        0x03
                    })
                    Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
                    {
                        KBWK = Arg0
                    }
                }

                Device (MOUE)
                {
                    Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
                    {
                        Return ("*SYN014F")
                    }

                    Name (_CID, Package (0x03)  // _CID: Compatible ID
                    {
                        EisaId ("SYN0100"), 
                        EisaId ("SYN0002"), 
                        EisaId ("PNP0F13") /* PS/2 Mouse */
                    })
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IRQ (Edge, ActiveHigh, Exclusive, )
                            {12}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
                    {
                        0x18, 
                        0x03
                    })
                    Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
                    {
                        MUWK = Arg0
                    }
                }

                Device (EC0)
                {
                    Name (_HID, EisaId ("PNP0C09") /* Embedded Controller Device */)  // _HID: Hardware ID
                    Name (_UID, One)  // _UID: Unique ID
                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BFFR, ResourceTemplate ()
                        {
                            IO (Decode16,
                                0x0062,             // Range Minimum
                                0x0062,             // Range Maximum
                                0x00,               // Alignment
                                0x01,               // Length
                                )
                            IO (Decode16,
                                0x0066,             // Range Minimum
                                0x0066,             // Range Maximum
                                0x00,               // Alignment
                                0x01,               // Length
                                )
                        })
                        Return (BFFR) /* \_SB_.PCI0.LPC_.EC0_._CRS.BFFR */
                    }

                    OperationRegion (ERAM, EmbeddedControl, Zero, 0xFF)
                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        SMPR,   8, 
                        SMST,   8, 
                        SMAD,   8, 
                        SMCM,   8, 
                        SMD0,   256, 
                        BCNT,   8, 
                        SMAA,   8, 
                        BATD,   16, 
                        Offset (0x40), 
                        SW2S,   1, 
                        Offset (0x41), 
                        W7OS,   1, 
                            ,   3, 
                        CFAN,   1, 
                        PFN2,   1, 
                        WOLF,   1, 
                        PFLG,   1, 
                        Offset (0x43), 
                        BBDA,   1, 
                        CIRB,   1, 
                            ,   4, 
                        NQLB,   1, 
                        Offset (0x44), 
                        NICL,   1, 
                        NICD,   1, 
                        Offset (0x4E), 
                        LIDE,   1, 
                        Offset (0x52), 
                        ECLS,   1, 
                        WBSS,   1, 
                        Offset (0x58), 
                        RTMP,   8, 
                        ECT1,   8, 
                        ECT2,   8, 
                        RG5B,   8, 
                        FSPD,   16, 
                        Offset (0x5F), 
                        CFN2,   1, 
                        SFN2,   1, 
                        Offset (0x70), 
                        BCLB,   8, 
                        BCHB,   8, 
                        Offset (0x74), 
                        BVLB,   8, 
                        BVHB,   8, 
                        Offset (0x7E), 
                        BATP,   8, 
                        Offset (0x82), 
                        MBST,   8, 
                        MCUR,   16, 
                        MBR0,   8, 
                        MBR1,   8, 
                        MBC0,   8, 
                        MBC1,   8, 
                        Offset (0xA0), 
                        QBHK,   8, 
                        Offset (0xA2), 
                        QBBB,   8, 
                        SMTD,   8, 
                        MBTS,   1, 
                        MBTF,   1, 
                        Offset (0xA5), 
                        MBTC,   1, 
                            ,   2, 
                        MBNH,   1, 
                        Offset (0xA6), 
                        BA1C,   8, 
                        Offset (0xAA), 
                        ADIM,   1, 
                            ,   6, 
                        RCDS,   1, 
                        Offset (0xAF), 
                        MCER,   8, 
                        Offset (0xB2), 
                        RPM1,   8, 
                        RPM2,   8, 
                        CLOW,   4, 
                        CMAX,   4, 
                        Offset (0xBC), 
                        MCEA,   8, 
                        Offset (0xCF), 
                        DLYC,   8, 
                        EBPL,   1, 
                        Offset (0xD2), 
                            ,   6, 
                        APWR,   1, 
                        DLYE,   1, 
                        Offset (0xD6), 
                        DBPL,   8, 
                        Offset (0xDA), 
                        EPRW,   8, 
                        PSKB,   1, 
                        PSTP,   1, 
                        PSBA,   1, 
                        PWOL,   1, 
                        Offset (0xDF), 
                        ECBW,   1, 
                        Offset (0xE0), 
                        DLYT,   8, 
                        Offset (0xE2), 
                        BRTL,   8, 
                        Offset (0xE6), 
                        SFHK,   8, 
                        GQKS,   7, 
                        Offset (0xF4), 
                        SFAN,   8
                    }

                    Name (BATO, Zero)
                    Name (BATN, Zero)
                    Name (BATF, 0xC0)
                    Name (WBDS, Zero)
                    Method (_REG, 2, NotSerialized)  // _REG: Region Availability
                    {
                        ECOK = One
                        GBAS ()
                        If ((OSYS >= 0x07D9))
                        {
                            W7OS = One
                        }
                        Else
                        {
                            W7OS = Zero
                        }

                        CMSW (0x6E, Zero)
                        If ((DQ30 != One))
                        {
                            _Q30 ()
                            DQ30 = One
                        }
                    }

                    Method (BPOL, 1, NotSerialized)
                    {
                        DBPL = Arg0
                        EBPL = One
                    }

                    Method (BPOM, 0, NotSerialized)
                    {
                        DBPL = Zero
                        EBPL = Zero
                    }

                    Name (_GPE, 0x17)  // _GPE: General Purpose Events
                    Method (_Q09, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If ((OSYS >= 0x07D1))
                        {
                            BPOM ()
                            Notify (BAT0, 0x80) // Status Change
                            Notify (ACAD, 0x80) // Status Change
                        }

                        If ((OSYS == 0x07D0))
                        {
                            Notify (BAT0, 0x80) // Status Change
                            Notify (BAT0, Zero) // Bus Check
                            Notify (ACAD, Zero) // Bus Check
                        }

                        If (WBDS){}
                    }

                    Method (_Q20, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        CMSW (0x7B, 0x20)
                        GBAS ()
                        CMSW (0x7B, 0x21)
                        Notify (BAT0, 0x81) // Information Change
                        Notify (BAT0, 0x80) // Status Change
                        If ((0x02 & BATF))
                        {
                            CMSW (0x7B, 0x22)
                            Notify (ACAD, 0x80) // Status Change
                            PWRS = SW2S /* \_SB_.PCI0.LPC_.EC0_.SW2S */
                            If (CMPE)
                            {
                                Notify (\_PR.CPU0, 0x81) // C-State Change
                                Notify (\_PR.CPU1, 0x81) // C-State Change
                            }
                            Else
                            {
                                Notify (\_PR.CPU0, 0x81) // C-State Change
                            }

                            TRAP (TRTP, PSSS)
                            _Q30 ()
                            If (SW2S)
                            {
                                If (((OSYS < 0x07D6) && (BRAC < 0x0B)))
                                {
                                    Local0 = BRAC /* \_SB_.BRAC */
                                    Local0 += 0x02
                                    If ((LCDD == 0x2774AF06))
                                    {
                                        BRTL = DerefOf (BCL2 [Local0])
                                    }
                                    Else
                                    {
                                        BRTL = DerefOf (BCL1 [Local0])
                                    }
                                }

                                If (((CRPS == One) && (MCHD >= 0x04)))
                                {
                                    If (!IGDS)
                                    {
                                        ^^^EXP5.J380.D3EF = Zero
                                        TRAP (TRTI, 0x5C)
                                    }
                                }

                                ^^^^WMID.WEID = 0x03
                                ^^^^WMID.WMED = Zero
                                Notify (WMID, 0x80) // Status Change
                            }
                            Else
                            {
                                If (((OSYS < 0x07D6) && (BRDC < 0x0B)))
                                {
                                    Local0 = BRDC /* \_SB_.BRDC */
                                    Local0 += 0x02
                                    If ((LCDD == 0x2774AF06))
                                    {
                                        BRTL = DerefOf (BCL2 [Local0])
                                    }
                                    Else
                                    {
                                        BRTL = DerefOf (BCL1 [Local0])
                                    }
                                }

                                If (((CRPS == One) && (MCHD >= 0x04)))
                                {
                                    If (!IGDS)
                                    {
                                        ^^^EXP5.J380.D3EF = 0x40
                                    }
                                }
                            }
                        }

                        ^^^^ACEL.ADJT ()
                    }

                    Method (GBAS, 0, NotSerialized)
                    {
                        BATF = Zero
                        Local0 = MBTS /* \_SB_.PCI0.LPC_.EC0_.MBTS */
                        Local1 = SW2S /* \_SB_.PCI0.LPC_.EC0_.SW2S */
                        Local0 <<= 0x06
                        Local1 <<= One
                        If (((BATO & 0x40) != Local0))
                        {
                            BATF |= 0x40
                        }

                        If (((BATO & 0x02) != Local1))
                        {
                            BATF |= 0x02
                        }

                        BATO = Zero
                        BATO = (Local0 | Local1)
                    }

                    Method (_Q80, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        Debug = "_Q80 : Temperature Up"
                        Notify (\_TZ.TZ01, 0x80) // Thermal Status Change
                        \_TZ.TZ01.OTHD (RTMP)
                    }

                    Method (_Q81, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        Debug = "_Q81 : Temperature Down"
                        Notify (\_TZ.TZ01, 0x80) // Thermal Status Change
                        \_TZ.TZ01.OTHD (RTMP)
                    }

                    Method (_Q8A, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If (LIDE)
                        {
                            Debug = "_Q8A : LID Switch Event"
                            LIDE = Zero
                            Notify (LID0, 0x80) // Status Change
                            ^^^^ACEL.ADJT ()
                        }
                    }

                    Method (_Q0D, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If (IGDS)
                        {
                            ^^^OVGA.GHDS (Zero)
                            Sleep (0xC8)
                        }
                        Else
                        {
                            TRAP (TRTI, 0x0B)
                            Local3 = NSTE /* \NSTE */
                            ^^^PEGP.GFX0.LCDA = (Local3 & One)
                            ^^^PEGP.GFX0.CRTA = ((Local3 & 0x02) >> One)
                            ^^^PEGP.GFX0.TV0A = ((Local3 & 0x04) >> 0x02)
                            ^^^PEGP.GFX0.HDTV = ((Local3 & 0x10) >> 0x04)
                            Sleep (0xC8)
                            Notify (^^^PEGP.GFX0, 0x80) // Status Change
                            Sleep (0xC8)
                        }
                    }

                    Method (_Q11, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If ((OSYS >= 0x07D6))
                        {
                            If (IGDS)
                            {
                                Notify (^^^OVGA.DD03, 0x86) // Device-Specific
                            }
                            Else
                            {
                                Notify (^^^PEGP.GFX0.LCD, 0x86) // Device-Specific
                            }
                        }
                        Else
                        {
                            BRXP (One)
                        }
                    }

                    Method (_Q10, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If ((OSYS >= 0x07D6))
                        {
                            If (IGDS)
                            {
                                Notify (^^^OVGA.DD03, 0x87) // Device-Specific
                            }
                            Else
                            {
                                Notify (^^^PEGP.GFX0.LCD, 0x87) // Device-Specific
                            }
                        }
                        Else
                        {
                            BRXP (0x02)
                        }
                    }

                    Method (_Q14, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        TRAP (TRTI, 0xAA)
                    }

                    Method (_Q15, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        P80H = 0x15
                        WAB1 = CMSR (0x49)
                        If ((WAB1 & 0x08))
                        {
                            WAB1 &= 0xF7
                        }
                        Else
                        {
                            WAB1 |= 0x08
                        }

                        If ((WAOK == Zero))
                        {
                            WAB1 |= 0x02
                            WAB2 |= 0x02
                            WAB3 |= 0x02
                            WAB5 |= 0x08
                            WAB4 |= 0x08
                        }
                        Else
                        {
                            WAB5 = 0x07
                            WAB4 = Zero
                            If ((WAB1 & 0x02))
                            {
                                WAB4 |= One
                            }

                            If ((WAB2 & 0x02))
                            {
                                WAB4 |= 0x02
                            }

                            If ((WAB3 & 0x02))
                            {
                                WAB4 |= 0x04
                            }
                        }

                        TRAP (TRTI, 0x20)
                        ^^^^WMID.WEID = 0x05
                        ^^^^WMID.WMED = Zero
                        Notify (WMID, 0x80) // Status Change
                    }

                    Method (_Q16, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        Debug = "!!! DVD/Music Button pressed !!!"
                        ^^^^WMID.WEID = 0x04
                        ^^^^WMID.WMED = Zero
                        Notify (WMID, 0x80) // Status Change
                    }

                    Method (_Q8E, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If ((Q8E0 < (PSTN - One)))
                        {
                            Q8E0++
                        }

                        CPUL ()
                        CLOW = CUPS /* \CUPS */
                        TRAP (TRTP, PSSS)
                    }

                    Method (_Q8F, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                        If ((Q8E0 > Zero))
                        {
                            Q8E0--
                        }

                        CPUL ()
                        CLOW = CUPS /* \CUPS */
                        TRAP (TRTP, PSSS)
                    }

                    Method (_Q30, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                    }

                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x04), 
                        SMW8,   8, 
                        SMW9,   8
                    }

                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x04), 
                        SMB0,   8
                    }

                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x04), 
                        FLD0,   64
                    }

                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x04), 
                        FLD1,   128
                    }

                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x04), 
                        FLD2,   192
                    }

                    Field (ERAM, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x04), 
                        FLD3,   256
                    }

                    Mutex (MUT0, 0x00)
                    Mutex (MUT1, 0x00)
                    Method (SMRD, 4, NotSerialized)
                    {
                        If (!ECOK)
                        {
                            Return (0xFF)
                        }

                        If ((Arg0 != 0x07))
                        {
                            If ((Arg0 != 0x09))
                            {
                                If ((Arg0 != 0x0B))
                                {
                                    Return (0x19)
                                }
                            }
                        }

                        Acquire (MUT0, 0xFFFF)
                        Local0 = 0x04
                        While ((Local0 > One))
                        {
                            SMST &= 0x40
                            SMCM = Arg2
                            SMAD = Arg1
                            SMPR = Arg0
                            Local3 = Zero
                            While (!Local1 = (SMST & 0xBF))
                            {
                                Sleep (0x02)
                                Local3++
                                If ((Local3 == 0x32))
                                {
                                    SMST &= 0x40
                                    SMCM = Arg2
                                    SMAD = Arg1
                                    SMPR = Arg0
                                    Local3 = Zero
                                }
                            }

                            If ((Local1 == 0x80))
                            {
                                Local0 = Zero
                            }
                            Else
                            {
                                Local0--
                            }
                        }

                        If (Local0)
                        {
                            Local0 = (Local1 & 0x1F)
                        }
                        Else
                        {
                            If ((Arg0 == 0x07))
                            {
                                Arg3 = SMB0 /* \_SB_.PCI0.LPC_.EC0_.SMB0 */
                            }

                            If ((Arg0 == 0x09))
                            {
                                Arg3 = B1B2 (SMW8, SMW9)
                            }

                            If ((Arg0 == 0x0B))
                            {
                                Local3 = BCNT /* \_SB_.PCI0.LPC_.EC0_.BCNT */
                                Local2 = 0x20
                                If ((Local3 > Local2))
                                {
                                    Local3 = Local2
                                }

                                If ((Local3 < 0x09))
                                {
                                    Local2 = FLD0 /* \_SB_.PCI0.LPC_.EC0_.FLD0 */
                                }
                                ElseIf ((Local3 < 0x11))
                                {
                                    Local2 = FLD1 /* \_SB_.PCI0.LPC_.EC0_.FLD1 */
                                }
                                ElseIf ((Local3 < 0x19))
                                {
                                    Local2 = FLD2 /* \_SB_.PCI0.LPC_.EC0_.FLD2 */
                                }
                                Else
                                {
                                    Local2 = FLD3 /* \_SB_.PCI0.LPC_.EC0_.FLD3 */
                                }

                                Local3++
                                Local4 = Buffer (Local3){}
                                Local3--
                                Local5 = Zero
                                While ((Local3 > Local5))
                                {
                                    GBFE (Local2, Local5, RefOf (Local6))
                                    PBFE (Local4, Local5, Local6)
                                    Local5++
                                }

                                PBFE (Local4, Local5, Zero)
                                Arg3 = Local4
                            }
                        }

                        Release (MUT0)
                        Return (Local0)
                    }

                    Method (SMWR, 4, NotSerialized)
                    {
                        If (!ECOK)
                        {
                            Return (0xFF)
                        }

                        If ((Arg0 != 0x06))
                        {
                            If ((Arg0 != 0x08))
                            {
                                If ((Arg0 != 0x0A))
                                {
                                    Return (0x19)
                                }
                            }
                        }

                        Acquire (MUT0, 0xFFFF)
                        Local0 = 0x04
                        While ((Local0 > One))
                        {
                            If ((Arg0 == 0x06))
                            {
                                SMB0 = Arg3
                            }

                            If ((Arg0 == 0x08))
                            {
                                SMW8 = (Arg3 & 0xFF)
                                SMW9 = ((Arg3 >> 0x08) & 0xFF)
                            }

                            If ((Arg0 == 0x0A))
                            {
                                SMD0 = Arg3
                            }

                            SMST &= 0x40
                            SMCM = Arg2
                            SMAD = Arg1
                            SMPR = Arg0
                            Local3 = Zero
                            While (!Local1 = (SMST & 0xBF))
                            {
                                Sleep (0x02)
                                Local3++
                                If ((Local3 == 0x32))
                                {
                                    SMST &= 0x40
                                    SMCM = Arg2
                                    SMAD = Arg1
                                    SMPR = Arg0
                                    Local3 = Zero
                                }
                            }

                            If ((Local1 == 0x80))
                            {
                                Local0 = Zero
                            }
                            Else
                            {
                                Local0--
                            }
                        }

                        If (Local0)
                        {
                            Local0 = (Local1 & 0x1F)
                        }

                        Release (MUT0)
                        Return (Local0)
                    }

                    Method (GSHK, 0, Serialized)
                    {
                        If (ECOK)
                        {
                            Local0 = SFHK /* \_SB_.PCI0.LPC_.EC0_.SFHK */
                        }

                        Return (Local0)
                    }

                    Method (SSHK, 1, Serialized)
                    {
                        If (ECOK)
                        {
                            SFHK = Arg0
                        }
                    }

                    Method (NHSB, 0, NotSerialized)
                    {
                        Local0 = SVIM /* \_SB_.SVIM */
                        If ((Local0 == 0x04))
                        {
                            Notify (QBTN, 0x02) // Device Wake
                        }

                        If ((Local0 == 0x05))
                        {
                            Notify (DBTN, 0x02) // Device Wake
                        }

                        If ((Local0 == 0x03))
                        {
                            Notify (MBTN, 0x02) // Device Wake
                        }

                        If ((Local0 == 0x10))
                        {
                            Notify (EBTN, 0x02) // Device Wake
                        }

                        If ((Local0 == 0x06))
                        {
                            Notify (PBTN, 0x02) // Device Wake
                        }

                        If ((Local0 == 0x11))
                        {
                            Notify (VBTN, 0x02) // Device Wake
                        }

                        If ((Local0 == 0x12))
                        {
                            Notify (TBTN, 0x02) // Device Wake
                        }

                        SVIM = Zero
                    }
                }

                Device (CIR0)
                {
                    Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
                    {
                        Return ("*ENE0100")
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        Name (BUFA, ResourceTemplate ()
                        {
                            IO (Decode16,
                                0x0380,             // Range Minimum
                                0x0380,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {4}
                        })
                        Return (BUFA) /* \_SB_.PCI0.LPC_.CIR0._CRS.BUFA */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IO (Decode16,
                            0x0380,             // Range Minimum
                            0x0380,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            )
                        IRQNoFlags ()
                            {4}
                    })
                    Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
                    {
                        0x18, 
                        0x05
                    })
                }

                Device (TPM)
                {
                    Name (_HID, EisaId ("PNP0C31"))  // _HID: Hardware ID
                    Name (_STR, Unicode ("TPM 1.2 Device"))  // _STR: Description String
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        Memory32Fixed (ReadWrite,
                            0xFED40000,         // Address Base
                            0x00005000,         // Address Length
                            )
                    })
                    OperationRegion (CMOS, SystemIO, 0x70, 0x04)
                    Field (CMOS, ByteAcc, NoLock, Preserve)
                    {
                        IDX0,   7, 
                        Offset (0x01), 
                        DAT0,   8, 
                        IDX1,   7, 
                        Offset (0x03), 
                        DAT1,   8
                    }

                    IndexField (IDX1, DAT1, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x40), 
                        CCMD,   8, 
                        LCMD,   8, 
                        LRET,   32, 
                        EXST,   8
                    }

                    OperationRegion (SSMI, SystemIO, 0xB2, One)
                    Field (SSMI, ByteAcc, NoLock, Preserve)
                    {
                        SMID,   8
                    }

                    OperationRegion (TPMR, SystemMemory, 0xFED40000, 0x5000)
                    Field (TPMR, AnyAcc, NoLock, Preserve)
                    {
                        ACC0,   8
                    }

                    Method (_INI, 0, NotSerialized)  // _INI: Initialize
                    {
                        EXST = _STA ()
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((ACC0 == 0xFF))
                        {
                            Return (Zero)
                        }

                        Return (0x0F)
                    }

                    Method (HINF, 3, NotSerialized)
                    {
                        Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                        _T_0 = Arg1
                        If ((_T_0 == Zero))
                        {
                            Return (Buffer (One)
                            {
                                 0x01                                             // .
                            })
                        }
                        ElseIf ((_T_0 == One))
                        {
                            If ((_STA () == Zero))
                            {
                                Return (Package (0x01)
                                {
                                    Zero
                                })
                            }

                            Return (Package (0x02)
                            {
                                One, 
                                Package (0x02)
                                {
                                    One, 
                                    0x20
                                }
                            })
                        }
                        Else
                        {
                            BreakPoint
                        }

                        Return (Buffer (Zero){})
                    }

                    Method (TPPI, 3, NotSerialized)
                    {
                        Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                        _T_0 = Arg1
                        If ((_T_0 == Zero))
                        {
                            Return (Buffer (One)
                            {
                                 0x3F                                             // ?
                            })
                        }
                        ElseIf ((_T_0 == One))
                        {
                            Return ("1.0")
                        }
                        ElseIf ((_T_0 == 0x02))
                        {
                            CreateByteField (Arg2, Zero, TPC1)
                            TPCC = (TPC1 | 0x80)
                            SMID = 0x50
                            Return (Zero)
                        }
                        ElseIf ((_T_0 == 0x03))
                        {
                            Name (TCCP, Package (0x02)
                            {
                                Zero, 
                                0xFF
                            })
                            TCCP [One] = TPCC /* \TPCC */
                            Return (TCCP) /* \_SB_.PCI0.LPC_.TPM_.TPPI.TCCP */
                        }
                        ElseIf ((_T_0 == 0x04))
                        {
                            Return (0x02)
                        }
                        ElseIf ((_T_0 == 0x05))
                        {
                            Name (TLCR, Package (0x03)
                            {
                                Zero, 
                                0xFF, 
                                0xFFFF
                            })
                            TLCR [One] = TPLC /* \TPLC */
                            TLCR [0x02] = TPLR /* \TPLR */
                            Return (TLCR) /* \_SB_.PCI0.LPC_.TPM_.TPPI.TLCR */
                        }
                        ElseIf ((_T_0 == 0x06))
                        {
                            Local0 = DerefOf (Arg2 [0x04])
                            Local1 = DerefOf (Arg2 [0x05])
                            If (((Local0 == 0x65) || (Local0 == 0x45)))
                            {
                                If (((Local1 == 0x6E) || (Local1 == 0x4E)))
                                {
                                    Return (Zero)
                                }
                            }

                            Return (One)
                        }
                        Else
                        {
                            BreakPoint
                        }

                        Return (One)
                    }

                    Method (SMOR, 3, NotSerialized)
                    {
                        TPMM = Arg2 [Zero]
                        SMID = 0x48
                        Return (Zero)
                    }

                    Method (_DSM, 4, NotSerialized)  // _DSM: Device-Specific Method
                    {
                        If ((Arg0 == ToUUID ("cf8e16a5-c1e8-4e25-b712-4f54a96702c8") /* TPM Hardware Information */))
                        {
                            Return (HINF (Arg1, Arg2, Arg3))
                        }

                        If ((Arg0 == ToUUID ("3dddfaa6-361b-4eb4-a424-8d10089d1653") /* Physical Presence Interface */))
                        {
                            Return (TPPI (Arg1, Arg2, Arg3))
                        }

                        If ((Arg0 == ToUUID ("376054ed-cc13-4675-901c-4756d7f2d45d") /* TPM Memory Clear */))
                        {
                            Return (SMOR (Arg1, Arg2, Arg3))
                        }

                        Return (Buffer (Zero){})
                    }
                }
            }

            Device (UHC0)
            {
                Name (_ADR, 0x001D0000)  // _ADR: Address
            }

            Device (UHC1)
            {
                Name (_ADR, 0x001D0001)  // _ADR: Address
                Device (RHUB)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Device (PRT1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                        Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
                        {
                            Zero, 
                            0xFF, 
                            Zero, 
                            Zero
                        })
                        Name (_PLD, ToPLD (
                            PLD_Revision           = 0x0,
                            PLD_IgnoreColor        = 0x0,
                            PLD_Red                = 0x0,
                            PLD_Green              = 0x0,
                            PLD_Blue               = 0x81,
                            PLD_Width              = 0x0,
                            PLD_Height             = 0x0,
                            PLD_UserVisible        = 0x0,
                            PLD_Dock               = 0x0,
                            PLD_Lid                = 0x0,
                            PLD_Panel              = "TOP",
                            PLD_VerticalPosition   = "UPPER",
                            PLD_HorizontalPosition = "LEFT",
                            PLD_Shape              = "ROUND",
                            PLD_GroupOrientation   = 0x0,
                            PLD_GroupToken         = 0x0,
                            PLD_GroupPosition      = 0x0,
                            PLD_Bay                = 0x0,
                            PLD_Ejectable          = 0x0,
                            PLD_EjectRequired      = 0x0,
                            PLD_CabinetNumber      = 0x0,
                            PLD_CardCageNumber     = 0x0,
                            PLD_Reference          = 0x0,
                            PLD_Rotation           = 0x0,
                            PLD_Order              = 0x0,
                            PLD_VerticalOffset     = 0x0,
                            PLD_HorizontalOffset   = 0x0)
)  // _PLD: Physical Location of Device
                    }
                }
            }

            Device (UHC2)
            {
                Name (_ADR, 0x001D0002)  // _ADR: Address
                Device (RHUB)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Device (PRT2)
                    {
                        Name (_ADR, 0x02)  // _ADR: Address
                        Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
                        {
                            Zero, 
                            0xFF, 
                            Zero, 
                            Zero
                        })
                        Name (_PLD, ToPLD (
                            PLD_Revision           = 0x0,
                            PLD_IgnoreColor        = 0x0,
                            PLD_Red                = 0x0,
                            PLD_Green              = 0x0,
                            PLD_Blue               = 0x81,
                            PLD_Width              = 0x0,
                            PLD_Height             = 0x0,
                            PLD_UserVisible        = 0x0,
                            PLD_Dock               = 0x0,
                            PLD_Lid                = 0x0,
                            PLD_Panel              = "TOP",
                            PLD_VerticalPosition   = "UPPER",
                            PLD_HorizontalPosition = "LEFT",
                            PLD_Shape              = "ROUND",
                            PLD_GroupOrientation   = 0x0,
                            PLD_GroupToken         = 0x0,
                            PLD_GroupPosition      = 0x0,
                            PLD_Bay                = 0x0,
                            PLD_Ejectable          = 0x0,
                            PLD_EjectRequired      = 0x0,
                            PLD_CabinetNumber      = 0x0,
                            PLD_CardCageNumber     = 0x0,
                            PLD_Reference          = 0x0,
                            PLD_Rotation           = 0x0,
                            PLD_Order              = 0x0,
                            PLD_VerticalOffset     = 0x0,
                            PLD_HorizontalOffset   = 0x0)
)  // _PLD: Physical Location of Device
                    }
                }
            }

            Device (EHC1)
            {
                Name (_ADR, 0x001D0007)  // _ADR: Address
                Device (RHUB)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Device (PRT1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                    }

                    Device (PRT2)
                    {
                        Name (_ADR, 0x02)  // _ADR: Address
                    }

                    Device (PRT3)
                    {
                        Name (_ADR, 0x03)  // _ADR: Address
                    }

                    Device (PRT4)
                    {
                        Name (_ADR, 0x04)  // _ADR: Address
                        Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
                        {
                            Zero, 
                            0xFF, 
                            Zero, 
                            Zero
                        })
                        Name (_PLD, ToPLD (
                            PLD_Revision           = 0x0,
                            PLD_IgnoreColor        = 0x0,
                            PLD_Red                = 0x0,
                            PLD_Green              = 0x0,
                            PLD_Blue               = 0x81,
                            PLD_Width              = 0x0,
                            PLD_Height             = 0x0,
                            PLD_UserVisible        = 0x0,
                            PLD_Dock               = 0x0,
                            PLD_Lid                = 0x0,
                            PLD_Panel              = "TOP",
                            PLD_VerticalPosition   = "UPPER",
                            PLD_HorizontalPosition = "LEFT",
                            PLD_Shape              = "ROUND",
                            PLD_GroupOrientation   = 0x0,
                            PLD_GroupToken         = 0x0,
                            PLD_GroupPosition      = 0x0,
                            PLD_Bay                = 0x0,
                            PLD_Ejectable          = 0x0,
                            PLD_EjectRequired      = 0x0,
                            PLD_CabinetNumber      = 0x0,
                            PLD_CardCageNumber     = 0x0,
                            PLD_Reference          = 0x0,
                            PLD_Rotation           = 0x0,
                            PLD_Order              = 0x0,
                            PLD_VerticalOffset     = 0x0,
                            PLD_HorizontalOffset   = 0x0)
)  // _PLD: Physical Location of Device
                    }

                    Device (PRT5)
                    {
                        Name (_ADR, 0x05)  // _ADR: Address
                    }

                    Device (PRT6)
                    {
                        Name (_ADR, 0x06)  // _ADR: Address
                    }

                    Device (PRT7)
                    {
                        Name (_ADR, 0x07)  // _ADR: Address
                    }

                    Device (PRT8)
                    {
                        Name (_ADR, 0x08)  // _ADR: Address
                        Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
                        {
                            Zero, 
                            0xFF, 
                            Zero, 
                            Zero
                        })
                        Name (_PLD, ToPLD (
                            PLD_Revision           = 0x0,
                            PLD_IgnoreColor        = 0x0,
                            PLD_Red                = 0x0,
                            PLD_Green              = 0x0,
                            PLD_Blue               = 0x81,
                            PLD_Width              = 0x0,
                            PLD_Height             = 0x0,
                            PLD_UserVisible        = 0x0,
                            PLD_Dock               = 0x0,
                            PLD_Lid                = 0x0,
                            PLD_Panel              = "TOP",
                            PLD_VerticalPosition   = "UPPER",
                            PLD_HorizontalPosition = "LEFT",
                            PLD_Shape              = "ROUND",
                            PLD_GroupOrientation   = 0x0,
                            PLD_GroupToken         = 0x0,
                            PLD_GroupPosition      = 0x0,
                            PLD_Bay                = 0x0,
                            PLD_Ejectable          = 0x0,
                            PLD_EjectRequired      = 0x0,
                            PLD_CabinetNumber      = 0x0,
                            PLD_CardCageNumber     = 0x0,
                            PLD_Reference          = 0x0,
                            PLD_Rotation           = 0x0,
                            PLD_Order              = 0x0,
                            PLD_VerticalOffset     = 0x0,
                            PLD_HorizontalOffset   = 0x0)
)  // _PLD: Physical Location of Device
                    }
                }
            }

            Device (UHC3)
            {
                Name (_ADR, 0x001A0000)  // _ADR: Address
            }

            Device (UHC4)
            {
                Name (_ADR, 0x001A0001)  // _ADR: Address
            }

            Device (UHC5)
            {
                Name (_ADR, 0x001D0003)  // _ADR: Address
            }

            Device (EHC2)
            {
                Name (_ADR, 0x001A0007)  // _ADR: Address
                Device (RHUB)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Device (PRT1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                        Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
                        {
                            Zero, 
                            0xFF, 
                            Zero, 
                            Zero
                        })
                        Name (_PLD, ToPLD (
                            PLD_Revision           = 0x0,
                            PLD_IgnoreColor        = 0x0,
                            PLD_Red                = 0x0,
                            PLD_Green              = 0x0,
                            PLD_Blue               = 0x81,
                            PLD_Width              = 0x0,
                            PLD_Height             = 0x0,
                            PLD_UserVisible        = 0x0,
                            PLD_Dock               = 0x0,
                            PLD_Lid                = 0x0,
                            PLD_Panel              = "TOP",
                            PLD_VerticalPosition   = "UPPER",
                            PLD_HorizontalPosition = "LEFT",
                            PLD_Shape              = "ROUND",
                            PLD_GroupOrientation   = 0x0,
                            PLD_GroupToken         = 0x0,
                            PLD_GroupPosition      = 0x0,
                            PLD_Bay                = 0x0,
                            PLD_Ejectable          = 0x0,
                            PLD_EjectRequired      = 0x0,
                            PLD_CabinetNumber      = 0x0,
                            PLD_CardCageNumber     = 0x0,
                            PLD_Reference          = 0x0,
                            PLD_Rotation           = 0x0,
                            PLD_Order              = 0x0,
                            PLD_VerticalOffset     = 0x0,
                            PLD_HorizontalOffset   = 0x0)
)  // _PLD: Physical Location of Device
                    }

                    Device (PRT2)
                    {
                        Name (_ADR, 0x02)  // _ADR: Address
                    }

                    Device (PRT3)
                    {
                        Name (_ADR, 0x03)  // _ADR: Address
                    }

                    Device (PRT4)
                    {
                        Name (_ADR, 0x04)  // _ADR: Address
                    }
                }
            }

            Device (SBUS)
            {
                Name (_ADR, 0x001F0003)  // _ADR: Address
                OperationRegion (SMBP, PCI_Config, 0x20, 0xC0)
                Field (SMBP, DWordAcc, NoLock, Preserve)
                {
                    BMBS,   16, 
                    Offset (0x20), 
                        ,   2, 
                    I2CE,   1
                }

                OperationRegion (SMBI, SystemIO, (BMBS & 0xFFFE), 0x10)
                Field (SMBI, ByteAcc, NoLock, Preserve)
                {
                    HSTS,   8, 
                    Offset (0x02), 
                    HCON,   8, 
                    HCOM,   8, 
                    TXSA,   8, 
                    DAT0,   8, 
                    DAT1,   8, 
                    HBDR,   8, 
                    PECR,   8, 
                    RXSA,   8, 
                    SDAT,   16
                }

                Method (SSXB, 2, Serialized)
                {
                    If (STRT ())
                    {
                        Return (Zero)
                    }

                    HSTS = 0xBF
                    TXSA = Arg0
                    HCOM = Arg1
                    HCON = 0x48
                    If (COMP ())
                    {
                        HSTS |= 0xFF
                        Return (One)
                    }

                    Return (Zero)
                }

                Method (SRXB, 1, Serialized)
                {
                    If (STRT ())
                    {
                        Return (0xFFFF)
                    }

                    HSTS = 0xBF
                    TXSA = (Arg0 | One)
                    HCON = 0x44
                    If (COMP ())
                    {
                        HSTS |= 0xFF
                        Return (DAT0) /* \_SB_.PCI0.SBUS.DAT0 */
                    }

                    Return (0xFFFF)
                }

                Method (SWRB, 3, Serialized)
                {
                    If (STRT ())
                    {
                        Return (Zero)
                    }

                    HSTS = 0xBF
                    TXSA = Arg0
                    HCOM = Arg1
                    DAT0 = Arg2
                    HCON = 0x48
                    If (COMP ())
                    {
                        HSTS |= 0xFF
                        Return (One)
                    }

                    Return (Zero)
                }

                Method (SRDB, 2, Serialized)
                {
                    If (STRT ())
                    {
                        P80H = 0x62
                        Return (0xFFFF)
                    }

                    HSTS = 0xBF
                    TXSA = (Arg0 | One)
                    HCOM = Arg1
                    HCON = 0x48
                    If (COMP ())
                    {
                        P80H = 0x63
                        HSTS |= 0xFF
                        Return (DAT0) /* \_SB_.PCI0.SBUS.DAT0 */
                    }

                    P80H = 0x64
                    Return (0xFFFF)
                }

                Method (SBLW, 3, Serialized)
                {
                    If (STRT ())
                    {
                        Return (Zero)
                    }

                    HSTS = 0xBF
                    TXSA = Arg0
                    HCOM = Arg1
                    DAT0 = SizeOf (Arg2)
                    Local1 = Zero
                    HBDR = DerefOf (Arg2 [Zero])
                    HCON = 0x54
                    While ((SizeOf (Arg2) > Local1))
                    {
                        Local0 = 0x0A
                        While ((!(HSTS & 0x80) && Local0))
                        {
                            Sleep (0x64)
                            Local0--
                        }

                        If (!Local0)
                        {
                            KILL ()
                            Return (Zero)
                        }

                        HSTS = 0x80
                        Local1++
                        If ((SizeOf (Arg2) > Local1))
                        {
                            HBDR = DerefOf (Arg2 [Local1])
                        }
                    }

                    If (COMP ())
                    {
                        HSTS |= 0xFF
                        Return (One)
                    }

                    Return (Zero)
                }

                Method (SBLR, 2, Serialized)
                {
                    Name (TBUF, Buffer (0x0100){})
                    If (STRT ())
                    {
                        Return (Zero)
                    }

                    HSTS = 0xBF
                    TXSA = (Arg0 | One)
                    HCOM = Arg1
                    HCON = 0x54
                    Local0 = 0x0A
                    While ((!(HSTS & 0x80) && Local0))
                    {
                        Sleep (0x64)
                        Local0--
                    }

                    If (!Local0)
                    {
                        KILL ()
                        Return (Zero)
                    }

                    TBUF [Zero] = DAT0 /* \_SB_.PCI0.SBUS.DAT0 */
                    HSTS = 0x80
                    Local1 = One
                    While ((Local1 < DerefOf (TBUF [Zero])))
                    {
                        Local0 = 0x0A
                        While ((!(HSTS & 0x80) && Local0))
                        {
                            Sleep (0x64)
                            Local0--
                        }

                        If (!Local0)
                        {
                            KILL ()
                            Return (Zero)
                        }

                        TBUF [Local1] = HBDR /* \_SB_.PCI0.SBUS.HBDR */
                        HSTS = 0x80
                        Local1++
                    }

                    If (COMP ())
                    {
                        HSTS |= 0xFF
                        Return (TBUF) /* \_SB_.PCI0.SBUS.SBLR.TBUF */
                    }

                    Return (Zero)
                }

                Method (STRT, 0, Serialized)
                {
                    Local0 = 0x64
                    While (Local0)
                    {
                        If ((HSTS & One))
                        {
                            Local0--
                            Sleep (0x0A)
                            If ((Local0 == Zero))
                            {
                                KILL ()
                            }
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Method (COMP, 0, Serialized)
                {
                    Local0 = 0x64
                    While (Local0)
                    {
                        If ((HSTS & 0x02))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Local0--
                            Sleep (0x0A)
                            If ((Local0 == Zero))
                            {
                                KILL ()
                            }
                        }
                    }

                    Return (Zero)
                }

                Method (KILL, 0, Serialized)
                {
                    HCON |= 0x02
                    HSTS |= 0xFF
                }
            }

            Device (EXP1)
            {
                Name (_ADR, 0x001C0000)  // _ADR: Address
                OperationRegion (PXCS, PCI_Config, Zero, 0xE0)
                Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                {
                    VDID,   16, 
                    Offset (0x19), 
                    SECB,   8, 
                    Offset (0x52), 
                        ,   13, 
                    LASX,   1, 
                    Offset (0x5A), 
                    ABPX,   1, 
                        ,   2, 
                    PDCX,   1, 
                        ,   2, 
                    PDSX,   1, 
                    Offset (0x5B), 
                    LSCX,   1, 
                    Offset (0x60), 
                    Offset (0x62), 
                    PSPX,   1, 
                    Offset (0xD8), 
                        ,   30, 
                    HPEN,   1, 
                    PMEN,   1, 
                        ,   30, 
                    HPSX,   1, 
                    PMSX,   1
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKA, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                ^^LPC.LNKB, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                ^^LPC.LNKC, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                ^^LPC.LNKD, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x10
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                Zero, 
                                0x11
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                Zero, 
                                0x12
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                Zero, 
                                0x13
                            }
                        })
                    }
                }
            }

            Device (EXP2)
            {
                Name (_ADR, 0x001C0001)  // _ADR: Address
                OperationRegion (PXCS, PCI_Config, Zero, 0xE0)
                Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                {
                    VDID,   16, 
                    Offset (0x19), 
                    SECB,   8, 
                    Offset (0x52), 
                        ,   13, 
                    LASX,   1, 
                    Offset (0x5A), 
                    ABPX,   1, 
                        ,   2, 
                    PDCX,   1, 
                        ,   2, 
                    PDSX,   1, 
                    Offset (0x5B), 
                    LSCX,   1, 
                    Offset (0x60), 
                    Offset (0x62), 
                    PSPX,   1, 
                    Offset (0xD8), 
                        ,   30, 
                    HPEN,   1, 
                    PMEN,   1, 
                        ,   30, 
                    HPSX,   1, 
                    PMSX,   1
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    If ((MCHD >= 0x04))
                    {
                        Return (Package (0x02)
                        {
                            0x09, 
                            0x05
                        })
                    }
                    Else
                    {
                        Return (Package (0x02)
                        {
                            0x09, 
                            Zero
                        })
                    }
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKB, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                ^^LPC.LNKC, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                ^^LPC.LNKD, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                ^^LPC.LNKA, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x11
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                Zero, 
                                0x12
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                Zero, 
                                0x13
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                Zero, 
                                0x10
                            }
                        })
                    }
                }

                Device (PXSX)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    OperationRegion (RTLD, PCI_Config, Zero, 0x02)
                    Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                    {
                        RVID,   16
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((RVID == 0xFFFF))
                        {
                            Return (Zero)
                        }
                        Else
                        {
                            Return (0x0F)
                        }
                    }

                    Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                    {
                        If ((MCHD >= 0x04))
                        {
                            Return (Package (0x02)
                            {
                                0x09, 
                                0x05
                            })
                        }
                        Else
                        {
                            Return (Package (0x02)
                            {
                                0x09, 
                                Zero
                            })
                        }
                    }

                    Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
                    {
                        If ((MCHD >= 0x04))
                        {
                            LAWK = Arg0
                        }
                    }
                }
            }

            Device (EXP3)
            {
                Name (_ADR, 0x001C0002)  // _ADR: Address
                OperationRegion (PXCS, PCI_Config, Zero, 0xE0)
                Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                {
                    VDID,   16, 
                    Offset (0x19), 
                    SECB,   8, 
                    Offset (0x52), 
                        ,   13, 
                    LASX,   1, 
                    Offset (0x5A), 
                    ABPX,   1, 
                        ,   2, 
                    PDCX,   1, 
                        ,   2, 
                    PDSX,   1, 
                    Offset (0x5B), 
                    LSCX,   1, 
                    Offset (0x60), 
                    Offset (0x62), 
                    PSPX,   1, 
                    Offset (0xD8), 
                        ,   30, 
                    HPEN,   1, 
                    PMEN,   1, 
                        ,   30, 
                    HPSX,   1, 
                    PMSX,   1
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKC, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                ^^LPC.LNKD, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                ^^LPC.LNKA, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                ^^LPC.LNKB, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x12
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                Zero, 
                                0x13
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                Zero, 
                                0x10
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                Zero, 
                                0x11
                            }
                        })
                    }
                }
            }

            Device (EXP4)
            {
                Name (_ADR, 0x001C0003)  // _ADR: Address
                OperationRegion (PXCS, PCI_Config, Zero, 0xE0)
                Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                {
                    VDID,   16, 
                    Offset (0x19), 
                    SECB,   8, 
                    Offset (0x52), 
                        ,   13, 
                    LASX,   1, 
                    Offset (0x5A), 
                    ABPX,   1, 
                        ,   2, 
                    PDCX,   1, 
                        ,   2, 
                    PDSX,   1, 
                    Offset (0x5B), 
                    LSCX,   1, 
                    Offset (0x60), 
                    Offset (0x62), 
                    PSPX,   1, 
                    Offset (0xD8), 
                        ,   30, 
                    HPEN,   1, 
                    PMEN,   1, 
                        ,   30, 
                    HPSX,   1, 
                    PMSX,   1
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKD, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                ^^LPC.LNKA, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                ^^LPC.LNKB, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                ^^LPC.LNKC, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x13
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                Zero, 
                                0x10
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                Zero, 
                                0x11
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                Zero, 
                                0x12
                            }
                        })
                    }
                }
            }

            Device (EXP5)
            {
                Name (_ADR, 0x001C0004)  // _ADR: Address
                OperationRegion (PXCS, PCI_Config, Zero, 0xE0)
                Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                {
                    VDID,   16, 
                    Offset (0x19), 
                    SECB,   8, 
                    Offset (0x52), 
                        ,   13, 
                    LASX,   1, 
                    Offset (0x5A), 
                    ABPX,   1, 
                        ,   2, 
                    PDCX,   1, 
                        ,   2, 
                    PDSX,   1, 
                    Offset (0x5B), 
                    LSCX,   1, 
                    Offset (0x60), 
                    Offset (0x62), 
                    PSPX,   1, 
                    Offset (0xD8), 
                        ,   30, 
                    HPEN,   1, 
                    PMEN,   1, 
                        ,   30, 
                    HPSX,   1, 
                    PMSX,   1
                }

                Device (J380)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    OperationRegion (PCFG, PCI_Config, Zero, 0xFF)
                    Field (PCFG, ByteAcc, NoLock, Preserve)
                    {
                        DVID,   32, 
                        Offset (0x2C), 
                        SSID,   32, 
                        Offset (0xAC), 
                        D3EF,   8, 
                        Offset (0xB2), 
                        LAT0,   8, 
                        Offset (0xCF), 
                        ATRB,   8, 
                        Offset (0xD3), 
                        PMC0,   8
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If ((DVID != Ones))
                        {
                            Return (0x0F)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Method (_RMV, 0, NotSerialized)  // _RMV: Removal Status
                    {
                        If ((MCHD >= 0x04))
                        {
                            If ((CRPS == One))
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }
                }

                Device (J381)
                {
                    Name (_ADR, One)  // _ADR: Address
                    Method (_RMV, 0, NotSerialized)  // _RMV: Removal Status
                    {
                        If ((MCHD >= 0x04))
                        {
                            If ((CRPS == One))
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }
                }

                Device (J382)
                {
                    Name (_ADR, 0x02)  // _ADR: Address
                    Method (_RMV, 0, NotSerialized)  // _RMV: Removal Status
                    {
                        If ((MCHD >= 0x04))
                        {
                            If ((CRPS == One))
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }
                }

                Device (J383)
                {
                    Name (_ADR, 0x03)  // _ADR: Address
                    Method (_RMV, 0, NotSerialized)  // _RMV: Removal Status
                    {
                        If ((MCHD >= 0x04))
                        {
                            If ((CRPS == One))
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }
                }

                Device (J384)
                {
                    Name (_ADR, 0x04)  // _ADR: Address
                    Method (_RMV, 0, NotSerialized)  // _RMV: Removal Status
                    {
                        If ((MCHD >= 0x04))
                        {
                            If ((CRPS == One))
                            {
                                Return (Zero)
                            }
                        }

                        Return (Zero)
                    }
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKA, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                ^^LPC.LNKB, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                ^^LPC.LNKC, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                ^^LPC.LNKD, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x10
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                Zero, 
                                0x11
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                Zero, 
                                0x12
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                Zero, 
                                0x13
                            }
                        })
                    }
                }
            }

            Device (EXP6)
            {
                Name (_ADR, 0x001C0005)  // _ADR: Address
                OperationRegion (PXCS, PCI_Config, Zero, 0xE0)
                Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
                {
                    VDID,   16, 
                    Offset (0x19), 
                    SECB,   8, 
                    Offset (0x52), 
                        ,   13, 
                    LASX,   1, 
                    Offset (0x5A), 
                    ABPX,   1, 
                        ,   2, 
                    PDCX,   1, 
                        ,   2, 
                    PDSX,   1, 
                    Offset (0x5B), 
                    LSCX,   1, 
                    Offset (0x60), 
                    Offset (0x62), 
                    PSPX,   1, 
                    Offset (0xD8), 
                        ,   30, 
                    HPEN,   1, 
                    PMEN,   1, 
                        ,   30, 
                    HPSX,   1, 
                    PMSX,   1
                }

                Method (_BBN, 0, NotSerialized)  // _BBN: BIOS Bus Number
                {
                    Return (SECB) /* \_SB_.PCI0.EXP6.SECB */
                }

                Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                {
                    If ((MCHD >= 0x04))
                    {
                        Return (Package (0x02)
                        {
                            0x09, 
                            Zero
                        })
                    }
                    Else
                    {
                        Return (Package (0x02)
                        {
                            0x09, 
                            0x05
                        })
                    }
                }

                Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
                {
                    If ((GPIC == Zero))
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                ^^LPC.LNKB, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                ^^LPC.LNKC, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                ^^LPC.LNKD, , 
                                Zero
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                ^^LPC.LNKA, , 
                                Zero
                            }
                        })
                    }
                    Else
                    {
                        Return (Package (0x04)
                        {
                            Package (0x04)
                            {
                                0xFFFF, 
                                Zero, 
                                Zero, 
                                0x11
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                One, 
                                Zero, 
                                0x12
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x02, 
                                Zero, 
                                0x13
                            }, 

                            Package (0x04)
                            {
                                0xFFFF, 
                                0x03, 
                                Zero, 
                                0x10
                            }
                        })
                    }
                }

                Device (PXSX)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_RMV, 0, NotSerialized)  // _RMV: Removal Status
                    {
                        If ((MCHD >= 0x04))
                        {
                            Return (One)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PDSX)
                        {
                            Return (0x0F)
                        }
                        Else
                        {
                            Return (Zero)
                        }
                    }

                    Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                    {
                        If ((MCHD >= 0x04))
                        {
                            Return (Package (0x02)
                            {
                                0x09, 
                                Zero
                            })
                        }
                        Else
                        {
                            Return (Package (0x02)
                            {
                                0x09, 
                                0x05
                            })
                        }
                    }

                    Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
                    {
                        If ((MCHD < 0x04))
                        {
                            LAWK = Arg0
                        }
                    }
                }
            }

            Device (SAT0)
            {
                Name (_ADR, 0x001F0002)  // _ADR: Address
                OperationRegion (SACS, PCI_Config, 0x40, 0xC0)
                Field (SACS, DWordAcc, NoLock, Preserve)
                {
                    PRIT,   16, 
                    SECT,   16, 
                    PSIT,   4, 
                    SSIT,   4, 
                    Offset (0x08), 
                    SYNC,   4, 
                    Offset (0x0A), 
                    SDT0,   2, 
                        ,   2, 
                    SDT1,   2, 
                    Offset (0x0B), 
                    SDT2,   2, 
                        ,   2, 
                    SDT3,   2, 
                    Offset (0x14), 
                    ICR0,   4, 
                    ICR1,   4, 
                    ICR2,   4, 
                    ICR3,   4, 
                    ICR4,   4, 
                    ICR5,   4, 
                    Offset (0x50), 
                    MAPV,   2
                }

                Device (PRID)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_GTM, 0, NotSerialized)  // _GTM: Get Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            Name (PBUF, Buffer (0x14)
                            {
                                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0010 */  0x00, 0x00, 0x00, 0x00                           // ....
                            })
                            CreateDWordField (PBUF, Zero, PIO0)
                            CreateDWordField (PBUF, 0x04, DMA0)
                            CreateDWordField (PBUF, 0x08, PIO1)
                            CreateDWordField (PBUF, 0x0C, DMA1)
                            CreateDWordField (PBUF, 0x10, FLAG)
                            PIO0 = GETP (PRIT)
                            DMA0 = GDMA ((SYNC & One), (ICR3 & One), (
                                ICR0 & One), SDT0, (ICR1 & One))
                            If ((DMA0 == Ones))
                            {
                                DMA0 = PIO0 /* \_SB_.PCI0.SAT0.PRID._GTM.PIO0 */
                            }

                            If ((PRIT & 0x4000))
                            {
                                If (((PRIT & 0x90) == 0x80))
                                {
                                    PIO1 = 0x0384
                                }
                                Else
                                {
                                    PIO1 = GETT (PSIT)
                                }
                            }
                            Else
                            {
                                PIO1 = Ones
                            }

                            DMA1 = GDMA ((SYNC & 0x02), (ICR3 & 0x02), (
                                ICR0 & 0x02), SDT1, (ICR1 & 0x02))
                            If ((DMA1 == Ones))
                            {
                                DMA1 = PIO1 /* \_SB_.PCI0.SAT0.PRID._GTM.PIO1 */
                            }

                            FLAG = GETF ((SYNC & One), (SYNC & 0x02), PRIT)
                            Return (PBUF) /* \_SB_.PCI0.SAT0.PRID._GTM.PBUF */
                        }
                    }

                    Method (_STM, 3, NotSerialized)  // _STM: Set Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            CreateDWordField (Arg0, Zero, PIO0)
                            CreateDWordField (Arg0, 0x04, DMA0)
                            CreateDWordField (Arg0, 0x08, PIO1)
                            CreateDWordField (Arg0, 0x0C, DMA1)
                            CreateDWordField (Arg0, 0x10, FLAG)
                            If ((SizeOf (Arg1) == 0x0200))
                            {
                                PRIT &= 0x40F0
                                SYNC &= 0x0E
                                SDT0 = Zero
                                ICR0 &= 0x0E
                                ICR1 &= 0x0E
                                ICR3 &= 0x0E
                                ICR5 &= 0x0E
                                CreateWordField (Arg1, 0x62, W490)
                                CreateWordField (Arg1, 0x6A, W530)
                                CreateWordField (Arg1, 0x7E, W630)
                                CreateWordField (Arg1, 0x80, W640)
                                CreateWordField (Arg1, 0xB0, W880)
                                CreateWordField (Arg1, 0xBA, W930)
                                PRIT |= 0x8004
                                If (((FLAG & 0x02) && (W490 & 0x0800)))
                                {
                                    PRIT |= 0x02
                                }

                                PRIT |= SETP (PIO0, W530, W640)
                                If ((FLAG & One))
                                {
                                    SYNC |= One
                                    SDT0 = SDMA (DMA0)
                                    If ((DMA0 < 0x1E))
                                    {
                                        ICR3 |= One
                                    }

                                    If ((DMA0 < 0x3C))
                                    {
                                        ICR0 |= One
                                    }

                                    ICR1 |= One
                                }
                            }

                            If ((SizeOf (Arg2) == 0x0200))
                            {
                                PRIT &= 0x3F0F
                                PSIT = Zero
                                SYNC &= 0x0D
                                SDT1 = Zero
                                ICR0 &= 0x0D
                                ICR1 &= 0x0D
                                ICR3 &= 0x0D
                                ICR5 &= 0x0D
                                CreateWordField (Arg2, 0x62, W491)
                                CreateWordField (Arg2, 0x6A, W531)
                                CreateWordField (Arg2, 0x7E, W631)
                                CreateWordField (Arg2, 0x80, W641)
                                CreateWordField (Arg2, 0xB0, W881)
                                CreateWordField (Arg2, 0xBA, W931)
                                PRIT |= 0x8040
                                If (((FLAG & 0x08) && (W491 & 0x0800)))
                                {
                                    PRIT |= 0x20
                                }

                                If ((FLAG & 0x10))
                                {
                                    PRIT |= 0x4000
                                    If ((PIO1 > 0xF0))
                                    {
                                        PRIT |= 0x80
                                    }
                                    Else
                                    {
                                        PRIT |= 0x10
                                        PSIT = SETT (PIO1, W531, W641)
                                    }
                                }

                                If ((FLAG & 0x04))
                                {
                                    SYNC |= 0x02
                                    SDT1 = SDMA (DMA1)
                                    If ((DMA1 < 0x1E))
                                    {
                                        ICR3 |= 0x02
                                    }

                                    If ((DMA1 < 0x3C))
                                    {
                                        ICR0 |= 0x02
                                    }

                                    ICR1 |= 0x02
                                }
                            }
                        }
                    }

                    Device (P_D0)
                    {
                        Name (_ADR, Zero)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (PIB0, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF               // ......
                                })
                                CreateByteField (PIB0, One, PMD0)
                                CreateByteField (PIB0, 0x08, DMD0)
                                If ((PRIT & 0x02))
                                {
                                    If (((PRIT & 0x09) == 0x08))
                                    {
                                        PMD0 = 0x08
                                    }
                                    Else
                                    {
                                        PMD0 = 0x0A
                                        Local0 = ((PRIT & 0x0300) >> 0x08)
                                        Local1 = ((PRIT & 0x3000) >> 0x0C)
                                        Local2 = (Local0 + Local1)
                                        If ((0x03 == Local2))
                                        {
                                            PMD0 = 0x0B
                                        }

                                        If ((0x05 == Local2))
                                        {
                                            PMD0 = 0x0C
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD0 = One
                                }

                                If ((SYNC & One))
                                {
                                    DMD0 = (SDT0 | 0x40)
                                    If ((ICR1 & One))
                                    {
                                        If ((ICR0 & One))
                                        {
                                            DMD0 += 0x02
                                        }

                                        If ((ICR3 & One))
                                        {
                                            DMD0 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD0 = (((PMD0 & 0x07) - 0x02) | 0x20)
                                }

                                Return (PIB0) /* \_SB_.PCI0.SAT0.PRID.P_D0._GTF.PIB0 */
                            }
                        }
                    }

                    Device (P_D1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (PIB1, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF               // ......
                                })
                                CreateByteField (PIB1, One, PMD1)
                                CreateByteField (PIB1, 0x08, DMD1)
                                If ((PRIT & 0x20))
                                {
                                    If (((PRIT & 0x90) == 0x80))
                                    {
                                        PMD1 = 0x08
                                    }
                                    Else
                                    {
                                        Local0 = ((PSIT & 0x03) + ((PSIT & 0x0C) >> 0x02
                                            ))
                                        If ((0x05 == Local0))
                                        {
                                            PMD1 = 0x0C
                                        }
                                        ElseIf ((0x03 == Local0))
                                        {
                                            PMD1 = 0x0B
                                        }
                                        Else
                                        {
                                            PMD1 = 0x0A
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD1 = One
                                }

                                If ((SYNC & 0x02))
                                {
                                    DMD1 = (SDT1 | 0x40)
                                    If ((ICR1 & 0x02))
                                    {
                                        If ((ICR0 & 0x02))
                                        {
                                            DMD1 += 0x02
                                        }

                                        If ((ICR3 & 0x02))
                                        {
                                            DMD1 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD1 = (((PMD1 & 0x07) - 0x02) | 0x20)
                                }

                                Return (PIB1) /* \_SB_.PCI0.SAT0.PRID.P_D1._GTF.PIB1 */
                            }
                        }
                    }
                }

                Device (SECD)
                {
                    Name (_ADR, One)  // _ADR: Address
                    Method (_GTM, 0, NotSerialized)  // _GTM: Get Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            Name (SBUF, Buffer (0x14)
                            {
                                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0010 */  0x00, 0x00, 0x00, 0x00                           // ....
                            })
                            CreateDWordField (SBUF, Zero, PIO0)
                            CreateDWordField (SBUF, 0x04, DMA0)
                            CreateDWordField (SBUF, 0x08, PIO1)
                            CreateDWordField (SBUF, 0x0C, DMA1)
                            CreateDWordField (SBUF, 0x10, FLAG)
                            PIO0 = GETP (SECT)
                            DMA0 = GDMA ((SYNC & 0x04), (ICR3 & 0x04), (
                                ICR0 & 0x04), SDT2, (ICR1 & 0x04))
                            If ((DMA0 == Ones))
                            {
                                DMA0 = PIO0 /* \_SB_.PCI0.SAT0.SECD._GTM.PIO0 */
                            }

                            If ((SECT & 0x4000))
                            {
                                If (((SECT & 0x90) == 0x80))
                                {
                                    PIO1 = 0x0384
                                }
                                Else
                                {
                                    PIO1 = GETT (SSIT)
                                }
                            }
                            Else
                            {
                                PIO1 = Ones
                            }

                            DMA1 = GDMA ((SYNC & 0x08), (ICR3 & 0x08), (
                                ICR0 & 0x08), SDT3, (ICR1 & 0x08))
                            If ((DMA1 == Ones))
                            {
                                DMA1 = PIO1 /* \_SB_.PCI0.SAT0.SECD._GTM.PIO1 */
                            }

                            FLAG = GETF ((SYNC & 0x04), (SYNC & 0x08), SECT)
                            Return (SBUF) /* \_SB_.PCI0.SAT0.SECD._GTM.SBUF */
                        }
                    }

                    Method (_STM, 3, NotSerialized)  // _STM: Set Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            CreateDWordField (Arg0, Zero, PIO0)
                            CreateDWordField (Arg0, 0x04, DMA0)
                            CreateDWordField (Arg0, 0x08, PIO1)
                            CreateDWordField (Arg0, 0x0C, DMA1)
                            CreateDWordField (Arg0, 0x10, FLAG)
                            If ((SizeOf (Arg1) == 0x0200))
                            {
                                SECT &= 0x40F0
                                SYNC &= 0x0B
                                SDT2 = Zero
                                ICR0 &= 0x0B
                                ICR1 &= 0x0B
                                ICR3 &= 0x0B
                                ICR5 &= 0x0B
                                CreateWordField (Arg1, 0x62, W490)
                                CreateWordField (Arg1, 0x6A, W530)
                                CreateWordField (Arg1, 0x7E, W630)
                                CreateWordField (Arg1, 0x80, W640)
                                CreateWordField (Arg1, 0xB0, W880)
                                CreateWordField (Arg1, 0xBA, W930)
                                SECT |= 0x8004
                                If (((FLAG & 0x02) && (W490 & 0x0800)))
                                {
                                    SECT |= 0x02
                                }

                                SECT |= SETP (PIO0, W530, W640)
                                If ((FLAG & One))
                                {
                                    SYNC |= 0x04
                                    SDT2 = SDMA (DMA0)
                                    If ((DMA0 < 0x1E))
                                    {
                                        ICR3 |= 0x04
                                    }

                                    If ((DMA0 < 0x3C))
                                    {
                                        ICR0 |= 0x04
                                    }

                                    ICR1 |= 0x04
                                }
                            }

                            If ((SizeOf (Arg2) == 0x0200))
                            {
                                SECT &= 0x3F0F
                                SSIT = Zero
                                SYNC &= 0x07
                                SDT3 = Zero
                                ICR0 &= 0x07
                                ICR1 &= 0x07
                                ICR3 &= 0x07
                                ICR5 &= 0x07
                                CreateWordField (Arg2, 0x62, W491)
                                CreateWordField (Arg2, 0x6A, W531)
                                CreateWordField (Arg2, 0x7E, W631)
                                CreateWordField (Arg2, 0x80, W641)
                                CreateWordField (Arg2, 0xB0, W881)
                                CreateWordField (Arg2, 0xBA, W931)
                                SECT |= 0x8040
                                If (((FLAG & 0x08) && (W491 & 0x0800)))
                                {
                                    SECT |= 0x20
                                }

                                If ((FLAG & 0x10))
                                {
                                    SECT |= 0x4000
                                    If ((PIO1 > 0xF0))
                                    {
                                        SECT |= 0x80
                                    }
                                    Else
                                    {
                                        SECT |= 0x10
                                        SSIT = SETT (PIO1, W531, W641)
                                    }
                                }

                                If ((FLAG & 0x04))
                                {
                                    SYNC |= 0x08
                                    SDT3 = SDMA (DMA1)
                                    If ((DMA1 < 0x1E))
                                    {
                                        ICR3 |= 0x08
                                    }

                                    If ((DMA1 < 0x3C))
                                    {
                                        ICR0 |= 0x08
                                    }

                                    ICR1 |= 0x08
                                }
                            }
                        }
                    }

                    Device (S_D0)
                    {
                        Name (_ADR, Zero)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (SIB0, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF               // ......
                                })
                                CreateByteField (SIB0, One, PMD0)
                                CreateByteField (SIB0, 0x08, DMD0)
                                If ((SECT & 0x02))
                                {
                                    If (((SECT & 0x09) == 0x08))
                                    {
                                        PMD0 = 0x08
                                    }
                                    Else
                                    {
                                        PMD0 = 0x0A
                                        Local0 = ((SECT & 0x0300) >> 0x08)
                                        Local1 = ((SECT & 0x3000) >> 0x0C)
                                        Local2 = (Local0 + Local1)
                                        If ((0x03 == Local2))
                                        {
                                            PMD0 = 0x0B
                                        }

                                        If ((0x05 == Local2))
                                        {
                                            PMD0 = 0x0C
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD0 = One
                                }

                                If ((SYNC & 0x04))
                                {
                                    DMD0 = (SDT2 | 0x40)
                                    If ((ICR1 & 0x04))
                                    {
                                        If ((ICR0 & 0x04))
                                        {
                                            DMD0 += 0x02
                                        }

                                        If ((ICR3 & 0x04))
                                        {
                                            DMD0 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD0 = (((PMD0 & 0x07) - 0x02) | 0x20)
                                }

                                Return (SIB0) /* \_SB_.PCI0.SAT0.SECD.S_D0._GTF.SIB0 */
                            }
                        }
                    }

                    Device (S_D1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (SIB1, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF               // ......
                                })
                                CreateByteField (SIB1, One, PMD1)
                                CreateByteField (SIB1, 0x08, DMD1)
                                If ((SECT & 0x20))
                                {
                                    If (((SECT & 0x90) == 0x80))
                                    {
                                        PMD1 = 0x08
                                    }
                                    Else
                                    {
                                        Local0 = ((SSIT & 0x03) + ((SSIT & 0x0C) >> 0x02
                                            ))
                                        If ((0x05 == Local0))
                                        {
                                            PMD1 = 0x0C
                                        }
                                        ElseIf ((0x03 == Local0))
                                        {
                                            PMD1 = 0x0B
                                        }
                                        Else
                                        {
                                            PMD1 = 0x0A
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD1 = One
                                }

                                If ((SYNC & 0x08))
                                {
                                    DMD1 = (SDT3 | 0x40)
                                    If ((ICR1 & 0x08))
                                    {
                                        If ((ICR0 & 0x08))
                                        {
                                            DMD1 += 0x02
                                        }

                                        If ((ICR3 & 0x08))
                                        {
                                            DMD1 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD1 = (((PMD1 & 0x07) - 0x02) | 0x20)
                                }

                                Return (SIB1) /* \_SB_.PCI0.SAT0.SECD.S_D1._GTF.SIB1 */
                            }
                        }
                    }
                }
            }

            Device (SAT1)
            {
                Name (_ADR, 0x001F0005)  // _ADR: Address
                OperationRegion (SACS, PCI_Config, 0x40, 0xC0)
                Field (SACS, DWordAcc, NoLock, Preserve)
                {
                    PRIT,   16, 
                    SECT,   16, 
                    PSIT,   4, 
                    SSIT,   4, 
                    Offset (0x08), 
                    SYNC,   4, 
                    Offset (0x0A), 
                    SDT0,   2, 
                        ,   2, 
                    SDT1,   2, 
                    Offset (0x0B), 
                    SDT2,   2, 
                        ,   2, 
                    SDT3,   2, 
                    Offset (0x14), 
                    ICR0,   4, 
                    ICR1,   4, 
                    ICR2,   4, 
                    ICR3,   4, 
                    ICR4,   4, 
                    ICR5,   4, 
                    Offset (0x50), 
                    MAPV,   2
                }

                Device (PRID)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_GTM, 0, NotSerialized)  // _GTM: Get Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            Name (PBUF, Buffer (0x14)
                            {
                                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0010 */  0x00, 0x00, 0x00, 0x00                           // ....
                            })
                            CreateDWordField (PBUF, Zero, PIO0)
                            CreateDWordField (PBUF, 0x04, DMA0)
                            CreateDWordField (PBUF, 0x08, PIO1)
                            CreateDWordField (PBUF, 0x0C, DMA1)
                            CreateDWordField (PBUF, 0x10, FLAG)
                            PIO0 = GETP (PRIT)
                            DMA0 = GDMA ((SYNC & One), (ICR3 & One), (
                                ICR0 & One), SDT0, (ICR1 & One))
                            If ((DMA0 == Ones))
                            {
                                DMA0 = PIO0 /* \_SB_.PCI0.SAT1.PRID._GTM.PIO0 */
                            }

                            If ((PRIT & 0x4000))
                            {
                                If (((PRIT & 0x90) == 0x80))
                                {
                                    PIO1 = 0x0384
                                }
                                Else
                                {
                                    PIO1 = GETT (PSIT)
                                }
                            }
                            Else
                            {
                                PIO1 = Ones
                            }

                            DMA1 = GDMA ((SYNC & 0x02), (ICR3 & 0x02), (
                                ICR0 & 0x02), SDT1, (ICR1 & 0x02))
                            If ((DMA1 == Ones))
                            {
                                DMA1 = PIO1 /* \_SB_.PCI0.SAT1.PRID._GTM.PIO1 */
                            }

                            FLAG = GETF ((SYNC & One), (SYNC & 0x02), PRIT)
                            Return (PBUF) /* \_SB_.PCI0.SAT1.PRID._GTM.PBUF */
                        }
                    }

                    Method (_STM, 3, NotSerialized)  // _STM: Set Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            CreateDWordField (Arg0, Zero, PIO0)
                            CreateDWordField (Arg0, 0x04, DMA0)
                            CreateDWordField (Arg0, 0x08, PIO1)
                            CreateDWordField (Arg0, 0x0C, DMA1)
                            CreateDWordField (Arg0, 0x10, FLAG)
                            If ((SizeOf (Arg1) == 0x0200))
                            {
                                PRIT &= 0x40F0
                                SYNC &= 0x0E
                                SDT0 = Zero
                                ICR0 &= 0x0E
                                ICR1 &= 0x0E
                                ICR3 &= 0x0E
                                ICR5 &= 0x0E
                                CreateWordField (Arg1, 0x62, W490)
                                CreateWordField (Arg1, 0x6A, W530)
                                CreateWordField (Arg1, 0x7E, W630)
                                CreateWordField (Arg1, 0x80, W640)
                                CreateWordField (Arg1, 0xB0, W880)
                                CreateWordField (Arg1, 0xBA, W930)
                                PRIT |= 0x8004
                                If (((FLAG & 0x02) && (W490 & 0x0800)))
                                {
                                    PRIT |= 0x02
                                }

                                PRIT |= SETP (PIO0, W530, W640)
                                If ((FLAG & One))
                                {
                                    SYNC |= One
                                    SDT0 = SDMA (DMA0)
                                    If ((DMA0 < 0x1E))
                                    {
                                        ICR3 |= One
                                    }

                                    If ((DMA0 < 0x3C))
                                    {
                                        ICR0 |= One
                                    }

                                    ICR1 |= One
                                }
                            }

                            If ((SizeOf (Arg2) == 0x0200))
                            {
                                PRIT &= 0x3F0F
                                PSIT = Zero
                                SYNC &= 0x0D
                                SDT1 = Zero
                                ICR0 &= 0x0D
                                ICR1 &= 0x0D
                                ICR3 &= 0x0D
                                ICR5 &= 0x0D
                                CreateWordField (Arg2, 0x62, W491)
                                CreateWordField (Arg2, 0x6A, W531)
                                CreateWordField (Arg2, 0x7E, W631)
                                CreateWordField (Arg2, 0x80, W641)
                                CreateWordField (Arg2, 0xB0, W881)
                                CreateWordField (Arg2, 0xBA, W931)
                                PRIT |= 0x8040
                                If (((FLAG & 0x08) && (W491 & 0x0800)))
                                {
                                    PRIT |= 0x20
                                }

                                If ((FLAG & 0x10))
                                {
                                    PRIT |= 0x4000
                                    If ((PIO1 > 0xF0))
                                    {
                                        PRIT |= 0x80
                                    }
                                    Else
                                    {
                                        PRIT |= 0x10
                                        PSIT = SETT (PIO1, W531, W641)
                                    }
                                }

                                If ((FLAG & 0x04))
                                {
                                    SYNC |= 0x02
                                    SDT1 = SDMA (DMA1)
                                    If ((DMA1 < 0x1E))
                                    {
                                        ICR3 |= 0x02
                                    }

                                    If ((DMA1 < 0x3C))
                                    {
                                        ICR0 |= 0x02
                                    }

                                    ICR1 |= 0x02
                                }
                            }
                        }
                    }

                    Device (P_D0)
                    {
                        Name (_ADR, Zero)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (PIB0, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF               // ......
                                })
                                CreateByteField (PIB0, One, PMD0)
                                CreateByteField (PIB0, 0x08, DMD0)
                                If ((PRIT & 0x02))
                                {
                                    If (((PRIT & 0x09) == 0x08))
                                    {
                                        PMD0 = 0x08
                                    }
                                    Else
                                    {
                                        PMD0 = 0x0A
                                        Local0 = ((PRIT & 0x0300) >> 0x08)
                                        Local1 = ((PRIT & 0x3000) >> 0x0C)
                                        Local2 = (Local0 + Local1)
                                        If ((0x03 == Local2))
                                        {
                                            PMD0 = 0x0B
                                        }

                                        If ((0x05 == Local2))
                                        {
                                            PMD0 = 0x0C
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD0 = One
                                }

                                If ((SYNC & One))
                                {
                                    DMD0 = (SDT0 | 0x40)
                                    If ((ICR1 & One))
                                    {
                                        If ((ICR0 & One))
                                        {
                                            DMD0 += 0x02
                                        }

                                        If ((ICR3 & One))
                                        {
                                            DMD0 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD0 = (((PMD0 & 0x07) - 0x02) | 0x20)
                                }

                                Return (PIB0) /* \_SB_.PCI0.SAT1.PRID.P_D0._GTF.PIB0 */
                            }
                        }
                    }

                    Device (P_D1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (PIB1, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF               // ......
                                })
                                CreateByteField (PIB1, One, PMD1)
                                CreateByteField (PIB1, 0x08, DMD1)
                                If ((PRIT & 0x20))
                                {
                                    If (((PRIT & 0x90) == 0x80))
                                    {
                                        PMD1 = 0x08
                                    }
                                    Else
                                    {
                                        Local0 = ((PSIT & 0x03) + ((PSIT & 0x0C) >> 0x02
                                            ))
                                        If ((0x05 == Local0))
                                        {
                                            PMD1 = 0x0C
                                        }
                                        ElseIf ((0x03 == Local0))
                                        {
                                            PMD1 = 0x0B
                                        }
                                        Else
                                        {
                                            PMD1 = 0x0A
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD1 = One
                                }

                                If ((SYNC & 0x02))
                                {
                                    DMD1 = (SDT1 | 0x40)
                                    If ((ICR1 & 0x02))
                                    {
                                        If ((ICR0 & 0x02))
                                        {
                                            DMD1 += 0x02
                                        }

                                        If ((ICR3 & 0x02))
                                        {
                                            DMD1 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD1 = (((PMD1 & 0x07) - 0x02) | 0x20)
                                }

                                Return (PIB1) /* \_SB_.PCI0.SAT1.PRID.P_D1._GTF.PIB1 */
                            }
                        }
                    }
                }

                Device (SECD)
                {
                    Name (_ADR, One)  // _ADR: Address
                    Method (_GTM, 0, NotSerialized)  // _GTM: Get Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            Name (SBUF, Buffer (0x14)
                            {
                                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0010 */  0x00, 0x00, 0x00, 0x00                           // ....
                            })
                            CreateDWordField (SBUF, Zero, PIO0)
                            CreateDWordField (SBUF, 0x04, DMA0)
                            CreateDWordField (SBUF, 0x08, PIO1)
                            CreateDWordField (SBUF, 0x0C, DMA1)
                            CreateDWordField (SBUF, 0x10, FLAG)
                            PIO0 = GETP (SECT)
                            DMA0 = GDMA ((SYNC & 0x04), (ICR3 & 0x04), (
                                ICR0 & 0x04), SDT2, (ICR1 & 0x04))
                            If ((DMA0 == Ones))
                            {
                                DMA0 = PIO0 /* \_SB_.PCI0.SAT1.SECD._GTM.PIO0 */
                            }

                            If ((SECT & 0x4000))
                            {
                                If (((SECT & 0x90) == 0x80))
                                {
                                    PIO1 = 0x0384
                                }
                                Else
                                {
                                    PIO1 = GETT (SSIT)
                                }
                            }
                            Else
                            {
                                PIO1 = Ones
                            }

                            DMA1 = GDMA ((SYNC & 0x08), (ICR3 & 0x08), (
                                ICR0 & 0x08), SDT3, (ICR1 & 0x08))
                            If ((DMA1 == Ones))
                            {
                                DMA1 = PIO1 /* \_SB_.PCI0.SAT1.SECD._GTM.PIO1 */
                            }

                            FLAG = GETF ((SYNC & 0x04), (SYNC & 0x08), SECT)
                            Return (SBUF) /* \_SB_.PCI0.SAT1.SECD._GTM.SBUF */
                        }
                    }

                    Method (_STM, 3, NotSerialized)  // _STM: Set Timing Mode
                    {
                        If ((SCFG == Zero))
                        {
                            CreateDWordField (Arg0, Zero, PIO0)
                            CreateDWordField (Arg0, 0x04, DMA0)
                            CreateDWordField (Arg0, 0x08, PIO1)
                            CreateDWordField (Arg0, 0x0C, DMA1)
                            CreateDWordField (Arg0, 0x10, FLAG)
                            If ((SizeOf (Arg1) == 0x0200))
                            {
                                SECT &= 0x40F0
                                SYNC &= 0x0B
                                SDT2 = Zero
                                ICR0 &= 0x0B
                                ICR1 &= 0x0B
                                ICR3 &= 0x0B
                                ICR5 &= 0x0B
                                CreateWordField (Arg1, 0x62, W490)
                                CreateWordField (Arg1, 0x6A, W530)
                                CreateWordField (Arg1, 0x7E, W630)
                                CreateWordField (Arg1, 0x80, W640)
                                CreateWordField (Arg1, 0xB0, W880)
                                CreateWordField (Arg1, 0xBA, W930)
                                SECT |= 0x8004
                                If (((FLAG & 0x02) && (W490 & 0x0800)))
                                {
                                    SECT |= 0x02
                                }

                                SECT |= SETP (PIO0, W530, W640)
                                If ((FLAG & One))
                                {
                                    SYNC |= 0x04
                                    SDT2 = SDMA (DMA0)
                                    If ((DMA0 < 0x1E))
                                    {
                                        ICR3 |= 0x04
                                    }

                                    If ((DMA0 < 0x3C))
                                    {
                                        ICR0 |= 0x04
                                    }

                                    ICR1 |= 0x04
                                }
                            }

                            If ((SizeOf (Arg2) == 0x0200))
                            {
                                SECT &= 0x3F0F
                                SSIT = Zero
                                SYNC &= 0x07
                                SDT3 = Zero
                                ICR0 &= 0x07
                                ICR1 &= 0x07
                                ICR3 &= 0x07
                                ICR5 &= 0x07
                                CreateWordField (Arg2, 0x62, W491)
                                CreateWordField (Arg2, 0x6A, W531)
                                CreateWordField (Arg2, 0x7E, W631)
                                CreateWordField (Arg2, 0x80, W641)
                                CreateWordField (Arg2, 0xB0, W881)
                                CreateWordField (Arg2, 0xBA, W931)
                                SECT |= 0x8040
                                If (((FLAG & 0x08) && (W491 & 0x0800)))
                                {
                                    SECT |= 0x20
                                }

                                If ((FLAG & 0x10))
                                {
                                    SECT |= 0x4000
                                    If ((PIO1 > 0xF0))
                                    {
                                        SECT |= 0x80
                                    }
                                    Else
                                    {
                                        SECT |= 0x10
                                        SSIT = SETT (PIO1, W531, W641)
                                    }
                                }

                                If ((FLAG & 0x04))
                                {
                                    SYNC |= 0x08
                                    SDT3 = SDMA (DMA1)
                                    If ((DMA1 < 0x1E))
                                    {
                                        ICR3 |= 0x08
                                    }

                                    If ((DMA1 < 0x3C))
                                    {
                                        ICR0 |= 0x08
                                    }

                                    ICR1 |= 0x08
                                }
                            }
                        }
                    }

                    Device (S_D0)
                    {
                        Name (_ADR, Zero)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (SIB0, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xA0, 0xEF               // ......
                                })
                                CreateByteField (SIB0, One, PMD0)
                                CreateByteField (SIB0, 0x08, DMD0)
                                If ((SECT & 0x02))
                                {
                                    If (((SECT & 0x09) == 0x08))
                                    {
                                        PMD0 = 0x08
                                    }
                                    Else
                                    {
                                        PMD0 = 0x0A
                                        Local0 = ((SECT & 0x0300) >> 0x08)
                                        Local1 = ((SECT & 0x3000) >> 0x0C)
                                        Local2 = (Local0 + Local1)
                                        If ((0x03 == Local2))
                                        {
                                            PMD0 = 0x0B
                                        }

                                        If ((0x05 == Local2))
                                        {
                                            PMD0 = 0x0C
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD0 = One
                                }

                                If ((SYNC & 0x04))
                                {
                                    DMD0 = (SDT2 | 0x40)
                                    If ((ICR1 & 0x04))
                                    {
                                        If ((ICR0 & 0x04))
                                        {
                                            DMD0 += 0x02
                                        }

                                        If ((ICR3 & 0x04))
                                        {
                                            DMD0 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD0 = (((PMD0 & 0x07) - 0x02) | 0x20)
                                }

                                Return (SIB0) /* \_SB_.PCI0.SAT1.SECD.S_D0._GTF.SIB0 */
                            }
                        }
                    }

                    Device (S_D1)
                    {
                        Name (_ADR, One)  // _ADR: Address
                        Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
                        {
                            If ((SCFG == Zero))
                            {
                                Name (SIB1, Buffer (0x0E)
                                {
                                    /* 0000 */  0x03, 0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF, 0x03,  // ........
                                    /* 0008 */  0x00, 0x00, 0x00, 0x00, 0xB0, 0xEF               // ......
                                })
                                CreateByteField (SIB1, One, PMD1)
                                CreateByteField (SIB1, 0x08, DMD1)
                                If ((SECT & 0x20))
                                {
                                    If (((SECT & 0x90) == 0x80))
                                    {
                                        PMD1 = 0x08
                                    }
                                    Else
                                    {
                                        Local0 = ((SSIT & 0x03) + ((SSIT & 0x0C) >> 0x02
                                            ))
                                        If ((0x05 == Local0))
                                        {
                                            PMD1 = 0x0C
                                        }
                                        ElseIf ((0x03 == Local0))
                                        {
                                            PMD1 = 0x0B
                                        }
                                        Else
                                        {
                                            PMD1 = 0x0A
                                        }
                                    }
                                }
                                Else
                                {
                                    PMD1 = One
                                }

                                If ((SYNC & 0x08))
                                {
                                    DMD1 = (SDT3 | 0x40)
                                    If ((ICR1 & 0x08))
                                    {
                                        If ((ICR0 & 0x08))
                                        {
                                            DMD1 += 0x02
                                        }

                                        If ((ICR3 & 0x08))
                                        {
                                            DMD1 = 0x45
                                        }
                                    }
                                }
                                Else
                                {
                                    DMD1 = (((PMD1 & 0x07) - 0x02) | 0x20)
                                }

                                Return (SIB1) /* \_SB_.PCI0.SAT1.SECD.S_D1._GTF.SIB1 */
                            }
                        }
                    }
                }
            }

            Method (BRXP, 1, NotSerialized)
            {
                Local0 = ^LPC.EC0.BRTL /* \_SB_.PCI0.LPC_.EC0_.BRTL */
                If ((Local0 == 0x46))
                {
                    If ((LCDD == 0x2774AF06))
                    {
                        Local0 = 0x48
                    }
                    Else
                    {
                        Local0 = 0x48
                    }
                }

                Local1 = Zero
                While ((Local1 < 0x0C))
                {
                    Local2 = (Local1 + 0x02)
                    If ((LCDD == 0x2774AF06))
                    {
                        Local3 = DerefOf (BCL2 [Local2])
                    }
                    Else
                    {
                        Local3 = DerefOf (BCL1 [Local2])
                    }

                    If ((Local0 == Local3))
                    {
                        If ((Arg0 == One))
                        {
                            Local2++
                        }

                        If ((Arg0 == 0x02))
                        {
                            Local2--
                        }

                        If (((Local2 < 0x0E) && (Local2 > One)))
                        {
                            If ((LCDD == 0x2774AF06))
                            {
                                ^LPC.EC0.BRTL = DerefOf (BCL2 [Local2])
                            }
                            Else
                            {
                                ^LPC.EC0.BRTL = DerefOf (BCL1 [Local2])
                            }

                            Local2 -= 0x02
                            If (^LPC.EC0.SW2S)
                            {
                                BRAC = Local2
                            }
                            Else
                            {
                                BRDC = Local2
                            }

                            Local1 = 0x0C
                        }
                        Else
                        {
                            Local1 = 0x0C
                        }
                    }

                    Local1++
                }
            }
        }

        OperationRegion (EXCO, SystemIO, 0x72, 0x02)
        Field (EXCO, ByteAcc, NoLock, Preserve)
        {
            INDX,   8, 
            DATA,   8
        }

        IndexField (INDX, DATA, ByteAcc, NoLock, Preserve)
        {
            Offset (0x31), 
                ,   4, 
            ACST,   1, 
            Offset (0x36), 
            BTWL,   2, 
            BTLS,   1, 
            BWLS,   1, 
            WWLS,   1, 
            Offset (0x37), 
                ,   2, 
            PFID,   4, 
            PTPE,   2, 
                ,   2, 
            TJ85,   1, 
                ,   1, 
            WOL5,   1, 
            Offset (0x3D), 
                ,   3, 
            DCKS,   1, 
            Offset (0x4E), 
            BRAC,   8, 
            BRDC,   8, 
            Offset (0x7F), 
            SVIM,   8
        }

        Device (WMID)
        {
            Name (WCDS, Package (0x1A)
            {
                0x04, 
                0x04, 
                0x04, 
                Zero, 
                0x04, 
                0x04, 
                Zero, 
                Zero, 
                0x04, 
                0x04, 
                0x0C, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                0x05, 
                Zero, 
                Zero, 
                0x04, 
                0x04, 
                0x04, 
                0x04, 
                0x04, 
                0x04, 
                0x04, 
                0x04
            })
            Method (CSMI, 2, Serialized)
            {
                CMTF = Arg0
                CMTI = Arg1
                SSMP = 0xC1
                Return (CMTO) /* \CMTO */
            }

            Method (HWMC, 2, NotSerialized)
            {
                CreateDWordField (Arg1, Zero, SNIN)
                CreateDWordField (Arg1, 0x04, COMD)
                CreateDWordField (Arg1, 0x08, CMTP)
                CreateDWordField (Arg1, 0x0C, DASI)
                If ((Arg0 == One))
                {
                    Local0 = Zero
                }

                If ((Arg0 == 0x02))
                {
                    Local0 = 0x04
                }

                If ((Arg0 == 0x03))
                {
                    Local0 = 0x80
                }

                If ((Arg0 == 0x04))
                {
                    Local0 = 0x0400
                }

                If ((Arg0 == 0x05))
                {
                    Local0 = 0x1000
                }

                Local1 = Buffer ((0x08 + Local0)){}
                CreateDWordField (Local1, Zero, SNOU)
                CreateDWordField (Local1, 0x04, RTCD)
                Local5 = DASI /* \_SB_.WMID.HWMC.DASI */
                If ((DASI > 0x02F0))
                {
                    Local5 = 0x02F0
                }

                CreateField (Arg1, Zero, ((Local5 + 0x10) * 0x08), DAIN)
                SNOU = 0x4C494146
                RTCD = 0x02
                If ((SNIN == 0x55434553))
                {
                    RTCD = 0x03
                    If ((COMD == One))
                    {
                        RTCD = 0x04
                        If ((CMTP == 0x05))
                        {
                            Local2 = GWLS ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x0E))
                        {
                            Local2 = GWID ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x10))
                        {
                            Local2 = GHPI ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x07))
                        {
                            If (DASI)
                            {
                                Local3 = DerefOf (Arg1 [0x10])
                                Local2 = GBAI (Local3)
                                RTCD = Zero
                            }
                            Else
                            {
                                RTCD = 0x05
                            }
                        }

                        If ((CMTP == One))
                        {
                            Local2 = GDPS ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x08))
                        {
                            Local2 = GBBT ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x09))
                        {
                            Local2 = GHKS ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x0A))
                        {
                            Local2 = GHKF ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x0C))
                        {
                            Local2 = GBBV ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x0B))
                        {
                            Local2 = GBBS ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x13))
                        {
                            Local2 = GBNS ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x17))
                        {
                            Local2 = GDIM ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x0F))
                        {
                            Local2 = SMAT ()
                            RTCD = Zero
                        }

                        If ((CMTP == 0x1A))
                        {
                            Local2 = GMSR ()
                            RTCD = Zero
                        }
                    }

                    If ((COMD == 0x02))
                    {
                        RTCD = 0x04
                        If (((CMTP > Zero) && (CMTP <= 0x1A)))
                        {
                            If ((DASI < DerefOf (WCDS [(CMTP - One)])))
                            {
                                RTCD = 0x05
                            }
                            Else
                            {
                                CreateDWordField (Arg1, 0x10, DDWD)
                                If ((CMTP == 0x05))
                                {
                                    Local2 = SWLS (DDWD)
                                    RTCD = Zero
                                }

                                If ((CMTP == One))
                                {
                                    Local2 = SDPS (DDWD)
                                    RTCD = Zero
                                }

                                If ((CMTP == 0x09))
                                {
                                    Local2 = SHKS (DDWD)
                                    RTCD = Zero
                                }

                                If ((CMTP == 0x0A))
                                {
                                    Local2 = SHKF (DDWD)
                                    RTCD = Zero
                                }

                                If ((CMTP == 0x10))
                                {
                                    If ((DASI != DerefOf (WCDS [(CMTP - One)])))
                                    {
                                        RTCD = 0x05
                                    }
                                    Else
                                    {
                                        CreateByteField (Arg1, 0x10, DAB0)
                                        CreateByteField (Arg1, 0x11, DAB1)
                                        CreateByteField (Arg1, 0x12, DAB2)
                                        CreateByteField (Arg1, 0x13, DAB3)
                                        CreateByteField (Arg1, 0x14, DAB4)
                                        Local2 = SHPI (DAB0, DAB1, DAB2, DAB3, DAB4)
                                        RTCD = Zero
                                    }
                                }

                                If ((CMTP == 0x13))
                                {
                                    Local2 = SBNS (DDWD)
                                    RTCD = Zero
                                }

                                If ((CMTP == 0x17))
                                {
                                    Local2 = SDIM (DDWD)
                                    RTCD = Zero
                                }

                                If ((CMTP == 0x1A))
                                {
                                    Local2 = SMSR (DDWD)
                                    RTCD = Zero
                                }
                            }
                        }
                    }

                    If ((COMD == 0x00020002))
                    {
                        RTCD = 0x21
                        If ((CMTP == One))
                        {
                            P80H = 0xC1
                            Local2 = Package (0x03)
                                {
                                    Zero, 
                                    Zero, 
                                    Buffer (0x04)
                                    {
                                         0x00, 0x00, 0x00, 0x00                           // ....
                                    }
                                }
                            Local2 [Zero] = Zero
                            Local2 [One] = 0x04
                            CSMI (One, Zero)
                            DerefOf (Local2 [0x02]) [Zero] = CMTO /* \CMTO */
                            RTCD = Zero
                            P80H = 0x1C
                        }

                        If ((CMTP == 0x02))
                        {
                            P80H = 0xC2
                            Local2 = Package (0x02)
                                {
                                    Zero, 
                                    Zero
                                }
                            CSMI (0x02, DAIN)
                            RTCD = CMTO /* \CMTO */
                            P80H = 0x2C
                        }

                        If ((CMTP == 0x03))
                        {
                            P80H = 0xC3
                            Local2 = Package (0x02)
                                {
                                    Zero, 
                                    Zero
                                }
                            CSMI (0x03, DAIN)
                            RTCD = CMTO /* \CMTO */
                            P80H = 0x3C
                        }
                    }
                }

                If ((RTCD == Zero))
                {
                    RTCD = DerefOf (Local2 [Zero])
                    If ((RTCD == Zero))
                    {
                        If ((DerefOf (Local2 [One]) <= Local0))
                        {
                            Local0 = Zero
                            While ((Local0 < DerefOf (Local2 [One])))
                            {
                                Local1 [(Local0 + 0x08)] = DerefOf (DerefOf (
                                    Local2 [0x02]) [Local0])
                                Local0++
                            }

                            SNOU = 0x53534150
                        }
                        Else
                        {
                            RTCD = 0x05
                        }
                    }
                }

                Return (Local1)
            }

            Name (_HID, "PNP0C14" /* Windows Management Instrumentation Device */)  // _HID: Hardware ID
            Name (_UID, Zero)  // _UID: Unique ID
            Name (WEID, Zero)
            Name (WMED, Zero)
            Name (BUFF, Buffer (0x04)
            {
                 0x00, 0x00, 0x00, 0x00                           // ....
            })
            CreateByteField (BUFF, Zero, OB0)
            CreateByteField (BUFF, One, OB1)
            CreateByteField (BUFF, 0x02, OB2)
            CreateByteField (BUFF, 0x03, OB3)
            Name (_WDG, Buffer (0x50)
            {
                /* 0000 */  0x34, 0xF0, 0xB7, 0x5F, 0x63, 0x2C, 0xE9, 0x45,  // 4.._c,.E
                /* 0008 */  0xBE, 0x91, 0x3D, 0x44, 0xE2, 0xC7, 0x07, 0xE4,  // ..=D....
                /* 0010 */  0x41, 0x44, 0x01, 0x02, 0x79, 0x42, 0xF2, 0x95,  // AD..yB..
                /* 0018 */  0x7B, 0x4D, 0x34, 0x43, 0x93, 0x87, 0xAC, 0xCD,  // {M4C....
                /* 0020 */  0xC6, 0x7E, 0xF6, 0x1C, 0x80, 0x00, 0x01, 0x08,  // .~......
                /* 0028 */  0x21, 0x12, 0x90, 0x05, 0x66, 0xD5, 0xD1, 0x11,  // !...f...
                /* 0030 */  0xB2, 0xF0, 0x00, 0xA0, 0xC9, 0x06, 0x29, 0x10,  // ......).
                /* 0038 */  0x41, 0x45, 0x01, 0x00, 0xD4, 0x2B, 0x99, 0xD0,  // AE...+..
                /* 0040 */  0x7C, 0xA4, 0xFE, 0x4E, 0xB0, 0x72, 0x32, 0x4A,  // |..N.r2J
                /* 0048 */  0xEC, 0x92, 0x29, 0x6C, 0x42, 0x43, 0x01, 0x00   // ..)lBC..
            })
            Method (WQBC, 1, NotSerialized)
            {
                Local0 = WMIA /* \WMIA */
                Return (Local0)
            }

            Method (WMAD, 3, NotSerialized)
            {
                Return (HWMC (Arg1, Arg2))
            }

            Method (GWLS, 0, NotSerialized)
            {
                WAOK = One
                TRAP (TRTI, 0x1F)
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04)
                        {
                             0x01, 0x02, 0x03, 0x04                           // ....
                        }
                    }
                DerefOf (Local0 [0x02]) [Zero] = WAB0 /* \WAB0 */
                DerefOf (Local0 [0x02]) [One] = WAB1 /* \WAB1 */
                DerefOf (Local0 [0x02]) [0x02] = WAB2 /* \WAB2 */
                DerefOf (Local0 [0x02]) [0x03] = WAB3 /* \WAB3 */
                Return (Local0)
            }

            Method (SWLS, 1, NotSerialized)
            {
                WAB4 = (Arg0 & 0xFF)
                WAB5 = ((Arg0 >> 0x08) & 0xFF)
                TRAP (TRTI, 0x20)
                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (GWID, 0, NotSerialized)
            {
                Local0 = Zero
                If ((((WBD0 + WBD1) != 0x01FE) && ((
                    WBD0 + WBD1) != Zero)))
                {
                    Local1 = Buffer (0x06)
                        {
                             0x02, 0x02, 0x00, 0x00, 0x00, 0x00               // ......
                        }
                    Local1 [0x02] = WBD0 /* \WBD0 */
                    Local1 [0x03] = WBD1 /* \WBD1 */
                    Local1 [0x04] = WBD2 /* \WBD2 */
                    Local1 [0x05] = WBD3 /* \WBD3 */
                    Local0 += 0x06
                }

                If ((((WWD0 + WWD1) != 0x01FE) && ((
                    WWD0 + WWD1) != Zero)))
                {
                    Local2 = Buffer (0x06)
                        {
                             0x02, 0x03, 0x00, 0x00, 0x00, 0x00               // ......
                        }
                    Local2 [0x02] = WWD0 /* \WWD0 */
                    Local2 [0x03] = WWD1 /* \WWD1 */
                    Local2 [0x04] = WWD2 /* \WWD2 */
                    Local2 [0x05] = WWD3 /* \WWD3 */
                    If ((Local0 == Zero))
                    {
                        Local1 = Local2
                    }
                    Else
                    {
                        Concatenate (Local1, Local2, Local3)
                        Local1 = Local3
                    }

                    Local0 += 0x06
                }

                If ((((WLD0 + WLD1) != 0x01FE) && ((
                    WLD0 + WLD1) != Zero)))
                {
                    Local2 = Buffer (0x0A)
                        {
                            /* 0000 */  0x01, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                            /* 0008 */  0x00, 0x00                                       // ..
                        }
                    Local2 [0x02] = WLD0 /* \WLD0 */
                    Local2 [0x03] = WLD1 /* \WLD1 */
                    Local2 [0x04] = WLD2 /* \WLD2 */
                    Local2 [0x05] = WLD3 /* \WLD3 */
                    Local2 [0x06] = WLD4 /* \WLD4 */
                    Local2 [0x07] = WLD5 /* \WLD5 */
                    Local2 [0x08] = WLD6 /* \WLD6 */
                    Local2 [0x09] = WLD7 /* \WLD7 */
                    If ((Local0 == Zero))
                    {
                        Local1 = Local2
                    }
                    Else
                    {
                        Concatenate (Local1, Local2, Local3)
                        Local1 = Local3
                    }

                    Local0 += 0x0A
                }

                Local2 = Package (0x03){}
                Local2 [Zero] = Zero
                Local2 [One] = Local0
                Local2 [0x02] = Local1
                Return (Local2)
            }

            Method (GHPI, 0, NotSerialized)
            {
                Local0 = Buffer (0x05)
                    {
                         0x00, 0x00, 0x00, 0x00, 0x00                     // .....
                    }
                TRAP (TRTI, 0x1D)
                Local0 [Zero] = SID0 /* \SID0 */
                Local0 [One] = SID1 /* \SID1 */
                Local0 [0x02] = SID2 /* \SID2 */
                Local0 [0x03] = SID3 /* \SID3 */
                Local0 [0x04] = SID4 /* \SID4 */
                Local1 = Package (0x03)
                    {
                        Zero, 
                        0x05, 
                        Zero
                    }
                Local1 [0x02] = Local0
                Return (Local1)
            }

            Method (SHPI, 5, NotSerialized)
            {
                SID0 = Arg0
                SID1 = Arg1
                SID2 = Arg2
                SID3 = Arg3
                SID4 = Arg4
                TRAP (TRTI, 0x1E)
                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (GBAI, 1, NotSerialized)
            {
                Acquire (^^PCI0.LPC.EC0.MUT1, 0xFFFF)
                If (!ECOK)
                {
                    Local0 = Package (0x02)
                        {
                            0x0D, 
                            Zero
                        }
                    Sleep (0x96)
                    Release (^^PCI0.LPC.EC0.MUT1)
                    Return (Local0)
                }

                If (Arg0)
                {
                    Local0 = Package (0x02)
                        {
                            0x06, 
                            Zero
                        }
                    Sleep (0x96)
                    Release (^^PCI0.LPC.EC0.MUT1)
                    Return (Local0)
                }

                If (!^^PCI0.LPC.EC0.MBTS)
                {
                    Local0 = Package (0x02)
                        {
                            0x06, 
                            Zero
                        }
                    Sleep (0x96)
                    Release (^^PCI0.LPC.EC0.MUT1)
                    Return (Local0)
                }

                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x80, 
                        Buffer (0x80){}
                    }
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x18, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [One])
                DerefOf (Local0 [0x02]) [Zero] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x10, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x03])
                DerefOf (Local0 [0x02]) [0x02] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x0F, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x05])
                DerefOf (Local0 [0x02]) [0x04] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x0C, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x07])
                DerefOf (Local0 [0x02]) [0x06] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x17, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x09])
                DerefOf (Local0 [0x02]) [0x08] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x08, RefOf (Local1))
                Local1 -= 0x0AAA
                Divide (Local1, 0x0A, Local2, Local1)
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x0B])
                DerefOf (Local0 [0x02]) [0x0A] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x09, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x0D])
                DerefOf (Local0 [0x02]) [0x0C] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x0A, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x0F])
                DerefOf (Local0 [0x02]) [0x0E] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x19, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x11])
                DerefOf (Local0 [0x02]) [0x10] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x16, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x13])
                DerefOf (Local0 [0x02]) [0x12] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x3F, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x15])
                DerefOf (Local0 [0x02]) [0x14] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x3E, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x17])
                DerefOf (Local0 [0x02]) [0x16] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x3D, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x19])
                DerefOf (Local0 [0x02]) [0x18] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x3C, RefOf (Local1))
                Divide (Local1, 0x0100, Local2, DerefOf (Local0 [0x02]) [0x1B])
                DerefOf (Local0 [0x02]) [0x1A] = Local2
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x1C, RefOf (Local1))
                Local3 = ITOS (ToBCD (Local1))
                Local2 = 0x1C
                Local4 = Zero
                Local1 = SizeOf (Local3)
                While (Local1)
                {
                    GBFE (Local3, Local4, RefOf (Local5))
                    PBFE (DerefOf (Local0 [0x02]), Local2, Local5)
                    Local1--
                    Local2++
                    Local4++
                }

                DerefOf (Local0 [0x02]) [Local2] = 0x20
                Local2++
                ^^PCI0.LPC.EC0.SMRD (0x09, 0x16, 0x1B, RefOf (Local1))
                Local7 = (Local1 & 0x1F)
                Local6 = ITOS (ToBCD (Local7))
                Local7 = (Local1 & 0x01E0)
                Local7 >>= 0x05
                Local5 = ITOS (ToBCD (Local7))
                Local7 = (Local1 >> 0x09)
                Local7 += 0x07BC
                Local4 = ITOS (ToBCD (Local7))
                Local1 = 0x02
                Local7 = 0x03
                While (Local1)
                {
                    GBFE (Local5, Local7, RefOf (Local3))
                    PBFE (DerefOf (Local0 [0x02]), Local2, Local3)
                    Local1--
                    Local2++
                    Local7++
                }

                DerefOf (Local0 [0x02]) [Local2] = "/"
                Local2++
                Local1 = 0x02
                Local7 = 0x03
                While (Local1)
                {
                    GBFE (Local6, Local7, RefOf (Local3))
                    PBFE (DerefOf (Local0 [0x02]), Local2, Local3)
                    Local1--
                    Local2++
                    Local7++
                }

                DerefOf (Local0 [0x02]) [Local2] = "/"
                Local2++
                Local1 = 0x04
                Local7 = One
                While (Local1)
                {
                    GBFE (Local4, Local7, RefOf (Local3))
                    PBFE (DerefOf (Local0 [0x02]), Local2, Local3)
                    Local1--
                    Local2++
                    Local7++
                }

                DerefOf (Local0 [0x02]) [Local2] = Zero
                ^^PCI0.LPC.EC0.SMRD (0x0B, 0x16, 0x20, RefOf (Local1))
                Local3 = SizeOf (Local1)
                Local2 = 0x2C
                Local4 = Zero
                While (Local3)
                {
                    GBFE (Local1, Local4, RefOf (Local5))
                    PBFE (DerefOf (Local0 [0x02]), Local2, Local5)
                    Local3--
                    Local2++
                    Local4++
                }

                DerefOf (Local0 [0x02]) [Local2] = Zero
                Sleep (0x96)
                Release (^^PCI0.LPC.EC0.MUT1)
                Return (Local0)
                Local0 = Package (0x02)
                    {
                        0x06, 
                        Zero
                    }
                Return (Local0)
            }

            Method (GDPS, 0, NotSerialized)
            {
                OB0 = Zero
                If (IGDS)
                {
                    If (((^^PCI0.OVGA.CPDL == 0x0100) || (^^PCI0.OVGA.CPL2 == 0x0100)))
                    {
                        OB0 |= 0x02
                    }

                    If ((^^PCI0.OVGA.CPL3 == 0x0100))
                    {
                        OB0 |= 0x02
                    }

                    If (((^^PCI0.OVGA.CPDL == 0x0400) || (^^PCI0.OVGA.CPL2 == 0x0400)))
                    {
                        OB0 |= One
                    }

                    If ((^^PCI0.OVGA.CPL3 == 0x0400))
                    {
                        OB0 |= One
                    }

                    If (((^^PCI0.OVGA.CPDL == 0x0300) || (^^PCI0.OVGA.CPL2 == 0x0300)))
                    {
                        OB0 |= 0x10
                    }

                    If ((^^PCI0.OVGA.CPL3 == 0x0300))
                    {
                        OB0 |= 0x10
                    }
                }
                Else
                {
                    TRAP (TRTI, 0x0B)
                    Sleep (0x64)
                    Local0 = CADL /* \CADL */
                    If ((Local0 == One))
                    {
                        OB0 = One
                    }

                    If ((Local0 == 0x03))
                    {
                        OB0 = 0x03
                    }

                    If ((Local0 == 0x11))
                    {
                        OB0 = 0x11
                    }

                    If ((Local0 == 0x13))
                    {
                        OB0 = 0x13
                    }
                }

                OB1 = Zero
                OB2 = Zero
                OB3 = Zero
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04)
                        {
                             0x01, 0x02, 0x03, 0x04                           // ....
                        }
                    }
                DerefOf (Local0 [0x02]) [Zero] = OB0 /* \_SB_.WMID.OB0_ */
                DerefOf (Local0 [0x02]) [One] = OB1 /* \_SB_.WMID.OB1_ */
                DerefOf (Local0 [0x02]) [0x02] = OB2 /* \_SB_.WMID.OB2_ */
                DerefOf (Local0 [0x02]) [0x03] = OB3 /* \_SB_.WMID.OB3_ */
                Return (Local0)
            }

            Method (SDPS, 1, NotSerialized)
            {
                Local0 = (Arg0 & 0x07)
                If (IGDS)
                {
                    Local1 = WMIO /* \WMIO */
                    If ((Local0 == Local1))
                    {
                        Return (Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                    }
                    Else
                    {
                        NSTE = Zero
                        If ((Local0 == One))
                        {
                            NSTE |= 0x0808
                        }

                        If ((Local0 == 0x02))
                        {
                            NSTE |= 0x0101
                        }

                        If ((Local0 == 0x03))
                        {
                            NSTE |= 0x0909
                        }

                        If ((Local0 == 0x04))
                        {
                            NSTE |= 0x0202
                        }

                        If ((Local0 == 0x05))
                        {
                            NSTE |= 0x0A0A
                        }

                        If ((Local0 == 0x06))
                        {
                            NSTE |= 0x0303
                        }

                        If ((Local0 == 0x07))
                        {
                            NSTE |= 0x0B0B
                        }

                        PADL = CADL /* \CADL */
                        If ((OSYS >= 0x07D1))
                        {
                            Notify (PCI0, Zero) // Bus Check
                        }
                        Else
                        {
                            Notify (^^PCI0.OVGA, Zero) // Bus Check
                        }

                        Sleep (0x02EE)
                        Notify (^^PCI0.OVGA, 0x80) // Status Change
                        Return (Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                    }
                }
                Else
                {
                    Local1 = NCDD /* \NCDD */
                    If ((Local0 == Local1))
                    {
                        Return (Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                    }
                    Else
                    {
                        If ((Local0 == One))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = One
                            ^^PCI0.PEGP.GFX0.CRTA = Zero
                            ^^PCI0.PEGP.GFX0.TV0A = Zero
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((Local0 == 0x02))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = Zero
                            ^^PCI0.PEGP.GFX0.CRTA = One
                            ^^PCI0.PEGP.GFX0.TV0A = Zero
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((Local0 == 0x03))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = One
                            ^^PCI0.PEGP.GFX0.CRTA = One
                            ^^PCI0.PEGP.GFX0.TV0A = Zero
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((Local0 == 0x04))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = Zero
                            ^^PCI0.PEGP.GFX0.CRTA = Zero
                            ^^PCI0.PEGP.GFX0.TV0A = One
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((Local0 == 0x05))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = One
                            ^^PCI0.PEGP.GFX0.CRTA = Zero
                            ^^PCI0.PEGP.GFX0.TV0A = One
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((Local0 == 0x06))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = Zero
                            ^^PCI0.PEGP.GFX0.CRTA = One
                            ^^PCI0.PEGP.GFX0.TV0A = One
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((Local0 == 0x07))
                        {
                            ^^PCI0.PEGP.GFX0.LCDA = One
                            ^^PCI0.PEGP.GFX0.CRTA = One
                            ^^PCI0.PEGP.GFX0.TV0A = One
                            ^^PCI0.PEGP.GFX0.HDTV = Zero
                        }

                        If ((OSYS >= 0x07D1))
                        {
                            Notify (PCI0, Zero) // Bus Check
                        }
                        Else
                        {
                            Notify (^^PCI0.PEGP.GFX0, Zero) // Bus Check
                        }

                        Sleep (0x02EE)
                        Notify (^^PCI0.PEGP.GFX0, 0x80) // Status Change
                        Return (Package (0x02)
                        {
                            Zero, 
                            Zero
                        })
                    }
                }
            }

            Method (SMCE, 3, NotSerialized)
            {
                Local1 = Zero
                Local2 = Zero
                If (Arg0)
                {
                    Local1 |= One
                }
                Else
                {
                    Local1 &= 0xFE
                }

                If (Arg1)
                {
                    Local1 |= ((Local1 & 0x8000) >> 0x09)
                    Local2 |= ((Local2 & 0x7000) >> 0x0C)
                }
                Else
                {
                    Local1 &= 0xBF
                }

                If (Arg2)
                {
                    Local1 |= 0x80
                }
                Else
                {
                    Local1 &= 0x7F
                }

                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (GBBT, 0, NotSerialized)
            {
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x80, 
                        Buffer (0x80)
                        {
                            /* 0000 */  0x31, 0x01, 0x9B, 0x01, 0xFF, 0x01, 0x63, 0x02,  // 1.....c.
                            /* 0008 */  0xAE, 0x01, 0x64, 0x02, 0x9D, 0x01, 0xB6, 0x01,  // ..d.....
                            /* 0010 */  0xB7, 0x01, 0x65, 0x02, 0x66, 0x02, 0x67, 0x02,  // ..e.f.g.
                            /* 0018 */  0x68, 0x02, 0xFF, 0xFF, 0xE4, 0x20, 0xE6, 0x20,  // h.... . 
                            /* 0020 */  0x42, 0x21, 0x70, 0x21, 0x8D, 0x21, 0x8E, 0x21,  // B!p!.!.!
                            /* 0028 */  0x8F, 0x21, 0x90, 0x21, 0x91, 0x21, 0x92, 0x21,  // .!.!.!.!
                            /* 0030 */  0x93, 0x21, 0x00, 0x00                           // .!..
                        }
                    }
                Return (Local0)
            }

            Method (GHKS, 0, NotSerialized)
            {
                Acquire (^^PCI0.LPC.EC0.MUT1, 0xFFFF)
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04){}
                    }
                DerefOf (Local0 [0x02]) [Zero] = ^^PCI0.LPC.EC0.GSHK ()
                Release (^^PCI0.LPC.EC0.MUT1)
                Return (Local0)
            }

            Method (SHKS, 1, NotSerialized)
            {
                Acquire (^^PCI0.LPC.EC0.MUT1, 0xFFFF)
                ^^PCI0.LPC.EC0.SSHK (Arg0)
                Release (^^PCI0.LPC.EC0.MUT1)
                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (HKFR, 0, NotSerialized)
            {
                Acquire (^^PCI0.LPC.EC0.MUT1, 0xFFFF)
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04){}
                    }
                If (ECOK)
                {
                    Local1 = ^^PCI0.LPC.EC0.QBHK /* \_SB_.PCI0.LPC_.EC0_.QBHK */
                }

                Release (^^PCI0.LPC.EC0.MUT1)
                If ((Local1 == 0x0D))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x31
                    DerefOf (Local0 [0x02]) [One] = One
                }

                If ((Local1 == One))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x9B
                    DerefOf (Local0 [0x02]) [One] = One
                }

                If ((Local1 == 0x04))
                {
                    If (IGDS)
                    {
                        Local3 = Zero
                        DerefOf (Local0 [0x02]) [Zero] = 0xAE
                        DerefOf (Local0 [0x02]) [One] = One
                        If (((^^PCI0.OVGA.CADL == 0x0100) || (^^PCI0.OVGA.CAL2 == 0x0100)))
                        {
                            Local3 |= 0x02
                        }

                        If (((^^PCI0.OVGA.CADL == 0x0400) || (^^PCI0.OVGA.CAL2 == 0x0400)))
                        {
                            Local3 |= One
                        }

                        If (((^^PCI0.OVGA.CADL == 0x0300) || (^^PCI0.OVGA.CAL2 == 0x0300)))
                        {
                            Local3 |= 0x10
                        }

                        DerefOf (Local0 [0x02]) [0x03] = Local3
                        Local3 = Zero
                        If (((^^PCI0.OVGA.NADL == 0x0100) || (^^PCI0.OVGA.NDL2 == 0x0100)))
                        {
                            Local3 |= 0x02
                        }

                        If (((^^PCI0.OVGA.NADL == 0x0400) || (^^PCI0.OVGA.NDL2 == 0x0400)))
                        {
                            Local3 |= One
                        }

                        If (((^^PCI0.OVGA.NADL == 0x0300) || (^^PCI0.OVGA.NDL2 == 0x0300)))
                        {
                            Local3 |= 0x10
                        }

                        DerefOf (Local0 [0x02]) [0x02] = Local3
                        ^^PCI0.OVGA.GHDS (Zero)
                    }
                    Else
                    {
                        TRAP (TRTI, 0x0B)
                        Sleep (0x64)
                        Local3 = NSTE /* \NSTE */
                        ^^PCI0.PEGP.GFX0.LCDA = (Local3 & One)
                        ^^PCI0.PEGP.GFX0.CRTA = ((Local3 & 0x02) >> One)
                        ^^PCI0.PEGP.GFX0.HDTV = ((Local3 & 0x10) >> 0x04)
                        Notify (^^PCI0.PEGP.GFX0, 0x80) // Status Change
                        Sleep (0x64)
                        DerefOf (Local0 [0x02]) [Zero] = 0xAE
                        DerefOf (Local0 [0x02]) [One] = One
                        DerefOf (Local0 [0x02]) [0x02] = Zero
                        DerefOf (Local0 [0x02]) [0x02] = (((NSTE & 
                            0x03) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x02]))
                        DerefOf (Local0 [0x02]) [0x02] = (((NSTE & 
                            0x10) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x02]))
                        DerefOf (Local0 [0x02]) [0x03] = Zero
                        DerefOf (Local0 [0x02]) [0x03] = (((CSTE & 
                            0x03) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x03]))
                        DerefOf (Local0 [0x02]) [0x03] = (((CSTE & 
                            0x10) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x03]))
                    }
                }

                If ((Local1 == 0x06))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x9D
                    DerefOf (Local0 [0x02]) [One] = One
                }

                If ((Local1 == 0x07))
                {
                    If ((OSYS >= 0x07D6))
                    {
                        If (IGDS)
                        {
                            Notify (^^PCI0.OVGA.DD03, 0x87) // Device-Specific
                        }
                        Else
                        {
                            Notify (^^PCI0.PEGP.GFX0.LCD, 0x87) // Device-Specific
                        }
                    }
                    Else
                    {
                        ^^PCI0.BRXP (0x02)
                    }

                    Sleep (0x32)
                    DerefOf (Local0 [0x02]) [Zero] = 0xB6
                    DerefOf (Local0 [0x02]) [One] = One
                }

                If ((Local1 == 0x08))
                {
                    If ((OSYS >= 0x07D6))
                    {
                        If (IGDS)
                        {
                            Notify (^^PCI0.OVGA.DD03, 0x86) // Device-Specific
                        }
                        Else
                        {
                            Notify (^^PCI0.PEGP.GFX0.LCD, 0x86) // Device-Specific
                        }
                    }
                    Else
                    {
                        ^^PCI0.BRXP (One)
                    }

                    Sleep (0x32)
                    DerefOf (Local0 [0x02]) [Zero] = 0xB7
                    DerefOf (Local0 [0x02]) [One] = One
                }

                Return (Local0)
            }

            Method (GHKF, 0, NotSerialized)
            {
                Return (HKFR ())
            }

            Method (SHKF, 1, NotSerialized)
            {
                Local1 = (Arg0 & 0xFF)
                Local3 = (Arg0 & 0xFF00)
                Local2 = (Local3 >> 0x08)
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04){}
                    }
                DerefOf (Local0 [0x02]) [Zero] = Local1
                DerefOf (Local0 [0x02]) [One] = Local2
                If ((Arg0 == 0x01AE))
                {
                    If ((^^PCI0.LPC.EC0.W7OS == One))
                    {
                        If (ECOK)
                        {
                            ^^PCI0.LPC.EC0.RCDS = One
                        }
                    }
                    ElseIf (IGDS)
                    {
                        Local3 = Zero
                        DerefOf (Local0 [0x02]) [Zero] = 0xAE
                        DerefOf (Local0 [0x02]) [One] = One
                        If (((^^PCI0.OVGA.CADL == 0x0100) || (^^PCI0.OVGA.CAL2 == 0x0100)))
                        {
                            Local3 |= 0x02
                        }

                        If (((^^PCI0.OVGA.CADL == 0x0400) || (^^PCI0.OVGA.CAL2 == 0x0400)))
                        {
                            Local3 |= One
                        }

                        If (((^^PCI0.OVGA.CADL == 0x0300) || (^^PCI0.OVGA.CAL2 == 0x0300)))
                        {
                            Local3 |= 0x10
                        }

                        DerefOf (Local0 [0x02]) [0x03] = Local3
                        Local3 = Zero
                        If (((^^PCI0.OVGA.NADL == 0x0100) || (^^PCI0.OVGA.NDL2 == 0x0100)))
                        {
                            Local3 |= 0x02
                        }

                        If (((^^PCI0.OVGA.NADL == 0x0400) || (^^PCI0.OVGA.NDL2 == 0x0400)))
                        {
                            Local3 |= One
                        }

                        If (((^^PCI0.OVGA.NADL == 0x0300) || (^^PCI0.OVGA.NDL2 == 0x0300)))
                        {
                            Local3 |= 0x10
                        }

                        DerefOf (Local0 [0x02]) [0x02] = Local3
                        ^^PCI0.OVGA.GHDS (Zero)
                    }
                    Else
                    {
                        TRAP (TRTI, 0x0B)
                        Sleep (0x64)
                        Local3 = NSTE /* \NSTE */
                        ^^PCI0.PEGP.GFX0.LCDA = (Local3 & One)
                        ^^PCI0.PEGP.GFX0.CRTA = ((Local3 & 0x02) >> One)
                        ^^PCI0.PEGP.GFX0.HDTV = ((Local3 & 0x10) >> 0x04)
                        Notify (^^PCI0.PEGP.GFX0, 0x80) // Status Change
                        Sleep (0x64)
                        DerefOf (Local0 [0x02]) [Zero] = 0xAE
                        DerefOf (Local0 [0x02]) [One] = One
                        DerefOf (Local0 [0x02]) [0x02] = Zero
                        DerefOf (Local0 [0x02]) [0x02] = (((NSTE & 
                            0x03) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x02]))
                        DerefOf (Local0 [0x02]) [0x02] = (((NSTE & 
                            0x10) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x02]))
                        DerefOf (Local0 [0x02]) [0x03] = Zero
                        DerefOf (Local0 [0x02]) [0x03] = (((CSTE & 
                            0x03) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x03]))
                        DerefOf (Local0 [0x02]) [0x03] = (((CSTE & 
                            0x10) << Zero) | DerefOf (DerefOf (Local0 [0x02]) [0x03]))
                    }
                }

                Return (Local0)
            }

            Method (GBBS, 0, NotSerialized)
            {
                Debug = "HP WMI Command 0xB (BIOS Read)"
                ^^PCI0.LPC.EC0.NQLB = One
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04)
                        {
                             0x01, 0x00, 0x00, 0x00                           // ....
                        }
                    }
                Return (Local0)
            }

            Method (GBBV, 0, NotSerialized)
            {
                Acquire (^^PCI0.LPC.EC0.MUT1, 0xFFFF)
                Local0 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04){}
                    }
                If (ECOK)
                {
                    Local1 = ^^PCI0.LPC.EC0.QBBB /* \_SB_.PCI0.LPC_.EC0_.QBBB */
                    ^^PCI0.LPC.EC0.QBBB = Zero
                }

                If ((Local1 == 0x03))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0xE4
                    DerefOf (Local0 [0x02]) [One] = 0x20
                }

                If ((Local1 == 0x04))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x42
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = Zero
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x02
                    }
                }

                If ((Local1 == 0x05))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0xE6
                    DerefOf (Local0 [0x02]) [One] = 0x20
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = Zero
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x02
                    }
                }

                If ((Local1 == 0x10))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x70
                    DerefOf (Local0 [0x02]) [One] = 0x21
                }

                If ((Local1 == 0x20))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x8D
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                If ((Local1 == 0x21))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x8E
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                If ((Local1 == 0x22))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x8F
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                If ((Local1 == 0x23))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x90
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                If ((Local1 == 0x24))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x91
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                If ((Local1 == 0x25))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x92
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                If ((Local1 == 0x26))
                {
                    DerefOf (Local0 [0x02]) [Zero] = 0x93
                    DerefOf (Local0 [0x02]) [One] = 0x21
                    If ((BTND == Zero))
                    {
                        DerefOf (Local0 [0x02]) [0x02] = One
                    }
                    Else
                    {
                        DerefOf (Local0 [0x02]) [0x02] = 0x03
                    }
                }

                Release (^^PCI0.LPC.EC0.MUT1)
                Return (Local0)
            }

            Method (GBNS, 0, NotSerialized)
            {
                Local0 = Zero
                If (ECOK)
                {
                    Local0 = ^^PCI0.LPC.EC0.BBDA /* \_SB_.PCI0.LPC_.EC0_.BBDA */
                }

                If (Local0)
                {
                    Local1 = Package (0x03)
                        {
                            Zero, 
                            0x04, 
                            Zero
                        }
                }
                Else
                {
                    Local1 = Package (0x03)
                        {
                            Zero, 
                            0x04, 
                            One
                        }
                }

                Return (Local1)
            }

            Method (SBNS, 1, NotSerialized)
            {
                Local0 = Arg0
                If (Local0)
                {
                    ^^PCI0.LPC.EC0.BBDA = Zero
                }
                Else
                {
                    ^^PCI0.LPC.EC0.BBDA = One
                }

                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (GDIM, 0, NotSerialized)
            {
                Local0 = Zero
                Local1 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Zero
                    }
                If (ECOK)
                {
                    Local0 = ^^PCI0.LPC.EC0.ADIM /* \_SB_.PCI0.LPC_.EC0_.ADIM */
                }

                If ((Local0 == Zero))
                {
                    Local1 = Package (0x03)
                        {
                            Zero, 
                            0x04, 
                            Zero
                        }
                }
                ElseIf ((Local0 == One))
                {
                    Local1 = Package (0x03)
                        {
                            Zero, 
                            0x04, 
                            One
                        }
                }

                Return (Local1)
            }

            Method (SDIM, 1, NotSerialized)
            {
                If ((Arg0 & 0xFF))
                {
                    Local0 = One
                }
                Else
                {
                    Local0 = Zero
                }

                If (ECOK)
                {
                    ^^PCI0.LPC.EC0.ADIM = Local0
                }

                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (SMAT, 0, NotSerialized)
            {
                Local0 = Zero
                Local1 = 0x02
                If (ECOK)
                {
                    Local0 = ^^PCI0.LPC.EC0.SMTD /* \_SB_.PCI0.LPC_.EC0_.SMTD */
                }

                If ((Local0 == 0x03))
                {
                    Local1 = 0x02
                }
                Else
                {
                    Local1 = One
                }

                If ((Local0 == 0xFF))
                {
                    Local1 = 0x02
                }

                Local1 = One
                Local2 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04)
                        {
                             0x02, 0x00, 0x00, 0x00                           // ....
                        }
                    }
                DerefOf (Local2 [0x02]) [Zero] = Local1
                Return (Local2)
            }

            Method (GMSR, 0, NotSerialized)
            {
                Local0 = MSRA /* \MSRA */
                Local1 = Package (0x03)
                    {
                        Zero, 
                        0x04, 
                        Buffer (0x04)
                        {
                             0x00, 0x00, 0x00, 0x00                           // ....
                        }
                    }
                DerefOf (Local1 [0x02]) [Zero] = Local0
                Return (Local1)
            }

            Method (SMSR, 1, NotSerialized)
            {
                Local0 = Arg0
                MSRA = Local0
                Return (Package (0x02)
                {
                    Zero, 
                    Zero
                })
            }

            Method (_WED, 1, NotSerialized)  // _Wxx: Wake Event, xx=0x00-0xFF
            {
                Concatenate (WEID, WMED, Local0)
                Return (Local0)
            }

            Name (WQAE, Buffer (0x08A9)
            {
                /* 0000 */  0x46, 0x4F, 0x4D, 0x42, 0x01, 0x00, 0x00, 0x00,  // FOMB....
                /* 0008 */  0x99, 0x08, 0x00, 0x00, 0x8A, 0x3A, 0x00, 0x00,  // .....:..
                /* 0010 */  0x44, 0x53, 0x00, 0x01, 0x1A, 0x7D, 0xDA, 0x54,  // DS...}.T
                /* 0018 */  0x98, 0x4B, 0x9C, 0x00, 0x01, 0x06, 0x18, 0x42,  // .K.....B
                /* 0020 */  0x10, 0x13, 0x10, 0x22, 0x21, 0x04, 0x12, 0x01,  // ..."!...
                /* 0028 */  0xA1, 0xC8, 0x2C, 0x0C, 0x86, 0x10, 0x38, 0x2E,  // ..,...8.
                /* 0030 */  0x84, 0x1C, 0x40, 0x88, 0x59, 0x50, 0x08, 0x21,  // ..@.YP.!
                /* 0038 */  0x10, 0xEA, 0x4F, 0x20, 0xBF, 0x02, 0x10, 0x3A,  // ..O ...:
                /* 0040 */  0x14, 0x20, 0x53, 0x80, 0x41, 0x01, 0x4E, 0x11,  // . S.A.N.
                /* 0048 */  0x44, 0xD0, 0xAB, 0x00, 0x9B, 0x02, 0x4C, 0x0A,  // D.....L.
                /* 0050 */  0xB0, 0x28, 0x40, 0xBB, 0x00, 0xCB, 0x02, 0x74,  // .(@....t
                /* 0058 */  0x0B, 0x90, 0x0E, 0x4B, 0x44, 0x82, 0xA3, 0xC4,  // ...KD...
                /* 0060 */  0x80, 0xA3, 0x74, 0x62, 0x0B, 0x37, 0x6C, 0xF0,  // ..tb.7l.
                /* 0068 */  0x42, 0x51, 0x34, 0x83, 0x28, 0x09, 0x2A, 0x17,  // BQ4.(.*.
                /* 0070 */  0xE0, 0x1B, 0x41, 0xE0, 0xE5, 0x0A, 0x90, 0x3C,  // ..A....<
                /* 0078 */  0x01, 0x69, 0x16, 0x60, 0x58, 0x80, 0x75, 0x01,  // .i.`X.u.
                /* 0080 */  0xB2, 0x87, 0x40, 0xA5, 0x0E, 0x01, 0x25, 0x67,  // ..@...%g
                /* 0088 */  0x08, 0xA8, 0x01, 0xB4, 0x3A, 0x01, 0xE1, 0x57,  // ....:..W
                /* 0090 */  0x3A, 0x25, 0x24, 0x41, 0x38, 0x63, 0x15, 0x8F,  // :%$A8c..
                /* 0098 */  0xAF, 0x59, 0x34, 0x3D, 0x27, 0x39, 0xC7, 0x90,  // .Y4='9..
                /* 00A0 */  0xE3, 0x71, 0xA1, 0x07, 0xC1, 0x05, 0x78, 0x18,  // .q....x.
                /* 00A8 */  0x06, 0x1D, 0xB2, 0x22, 0x6B, 0x80, 0xC1, 0x58,  // ..."k..X
                /* 00B0 */  0x18, 0x0B, 0x75, 0x31, 0x6A, 0xD4, 0x48, 0xD9,  // ..u1j.H.
                /* 00B8 */  0x80, 0x0C, 0x51, 0x12, 0x1C, 0x6A, 0xD4, 0x96,  // ..Q..j..
                /* 00C0 */  0x28, 0xC0, 0xFC, 0x38, 0x34, 0xBB, 0xB6, 0xC7,  // (..84...
                /* 00C8 */  0x42, 0x20, 0x99, 0xB4, 0xA1, 0xA0, 0xA4, 0x40,  // B .....@
                /* 00D0 */  0x68, 0x6C, 0x67, 0xEA, 0x19, 0x45, 0x3C, 0x52,  // hlg..E<R
                /* 00D8 */  0xC3, 0x24, 0xF0, 0x28, 0x22, 0x1B, 0x8D, 0x43,  // .$.("..C
                /* 00E0 */  0x63, 0x87, 0xE1, 0x61, 0x06, 0x3B, 0x88, 0xC3,  // c..a.;..
                /* 00E8 */  0x38, 0xE6, 0xC8, 0x09, 0x3C, 0xA1, 0x23, 0x3D,  // 8...<.#=
                /* 00F0 */  0xF2, 0xC2, 0xE6, 0x29, 0xD4, 0x18, 0xCD, 0x41,  // ...)...A
                /* 00F8 */  0x11, 0xB8, 0xD0, 0x18, 0x19, 0x10, 0xF2, 0x3C,  // .......<
                /* 0100 */  0x7E, 0x8D, 0xC4, 0x04, 0x76, 0x2F, 0xC0, 0x1A,  // ~...v/..
                /* 0108 */  0xA6, 0x60, 0x1B, 0x9B, 0x98, 0xFE, 0xFF, 0x10,  // .`......
                /* 0110 */  0x47, 0x1E, 0xA3, 0xAD, 0xB9, 0x0B, 0x29, 0x4C,  // G.....)L
                /* 0118 */  0x8C, 0x28, 0xC1, 0xE2, 0x55, 0x3C, 0x0D, 0xA1,  // .(..U<..
                /* 0120 */  0x3C, 0x29, 0x84, 0x8A, 0x54, 0x19, 0x8A, 0x86,  // <)..T...
                /* 0128 */  0x1E, 0xA5, 0x42, 0x01, 0xCE, 0xE6, 0x21, 0xDC,  // ..B...!.
                /* 0130 */  0x1A, 0x41, 0x85, 0x10, 0x2B, 0x52, 0xAC, 0xF6,  // .A..+R..
                /* 0138 */  0x07, 0x41, 0x42, 0x2E, 0x5B, 0xC7, 0x07, 0x47,  // .AB.[..G
                /* 0140 */  0x1A, 0x0D, 0xEA, 0x50, 0xE0, 0xB1, 0x7B, 0xDC,  // ...P..{.
                /* 0148 */  0xCF, 0x02, 0x3E, 0x08, 0x9C, 0x5B, 0x90, 0xA3,  // ..>..[..
                /* 0150 */  0x3B, 0x8B, 0x47, 0x85, 0x83, 0xF6, 0xF0, 0xD8,  // ;.G.....
                /* 0158 */  0x6D, 0xC0, 0x67, 0x08, 0x9F, 0x02, 0xF0, 0xAE,  // m.g.....
                /* 0160 */  0x01, 0x35, 0xFD, 0x83, 0x67, 0x82, 0xE0, 0x50,  // .5..g..P
                /* 0168 */  0x43, 0xF4, 0xA8, 0xC3, 0x9D, 0xC0, 0x21, 0x32,  // C.....!2
                /* 0170 */  0x40, 0x4F, 0xEA, 0xB8, 0xB1, 0x83, 0x3B, 0x99,  // @O....;.
                /* 0178 */  0x83, 0x7E, 0x6F, 0x68, 0xF6, 0xC6, 0x40, 0x08,  // .~oh..@.
                /* 0180 */  0x8E, 0xC7, 0x97, 0x05, 0x36, 0xE1, 0x04, 0x96,  // ....6...
                /* 0188 */  0x3F, 0x08, 0xD4, 0xC8, 0x0C, 0xED, 0x51, 0x9E,  // ?.....Q.
                /* 0190 */  0x56, 0xCC, 0x90, 0xCF, 0x0C, 0x26, 0xB0, 0x58,  // V....&.X
                /* 0198 */  0x08, 0x29, 0x80, 0xD0, 0x78, 0xC0, 0x7F, 0x03,  // .)..x...
                /* 01A0 */  0x78, 0xC0, 0xF0, 0xCD, 0xC0, 0xF3, 0x35, 0xC1,  // x.....5.
                /* 01A8 */  0xB0, 0x10, 0x32, 0xB2, 0x0A, 0x8F, 0x87, 0x8E,  // ..2.....
                /* 01B0 */  0xC2, 0xD7, 0x83, 0xC3, 0x39, 0xAD, 0x78, 0x26,  // ....9.x&
                /* 01B8 */  0x18, 0x0E, 0x42, 0x27, 0x09, 0x8B, 0x1A, 0x36,  // ..B'...6
                /* 01C0 */  0x3D, 0x39, 0xF0, 0x43, 0x03, 0xBB, 0x19, 0x9C,  // =9.C....
                /* 01C8 */  0xC1, 0x23, 0x80, 0x47, 0x72, 0x42, 0xFE, 0x98,  // .#.GrB..
                /* 01D0 */  0x78, 0x60, 0xF0, 0x01, 0xF1, 0xDE, 0xA7, 0x4C,  // x`.....L
                /* 01D8 */  0x46, 0x70, 0xA6, 0x06, 0xF4, 0x71, 0xC0, 0xFF,  // Fp...q..
                /* 01E0 */  0xFF, 0xA1, 0xF0, 0x21, 0x7A, 0x7C, 0xA7, 0x7C,  // ...!z|.|
                /* 01E8 */  0xBC, 0x96, 0x00, 0x21, 0x59, 0xE3, 0x84, 0x7E,  // ...!Y..~
                /* 01F0 */  0x87, 0xF0, 0xF1, 0xC3, 0x47, 0x16, 0x47, 0x84,  // ....G.G.
                /* 01F8 */  0x90, 0x93, 0x53, 0x00, 0x1A, 0xF8, 0x74, 0xCF,  // ..S...t.
                /* 0200 */  0x2E, 0xC2, 0xE9, 0x7A, 0x52, 0x0E, 0x34, 0x0C,  // ...zR.4.
                /* 0208 */  0x3A, 0x4E, 0x70, 0x9C, 0x07, 0xC0, 0x31, 0x4E,  // :Np...1N
                /* 0210 */  0xF8, 0xE7, 0x02, 0xF8, 0x03, 0xE4, 0xA7, 0x8C,  // ........
                /* 0218 */  0x57, 0x8C, 0x04, 0x8E, 0x39, 0x42, 0xF4, 0xB9,  // W...9B..
                /* 0220 */  0xC6, 0x23, 0xC4, 0xC2, 0x3F, 0x55, 0x14, 0x3E,  // .#..?U.>
                /* 0228 */  0x10, 0x32, 0x46, 0x70, 0x01, 0x7A, 0x8C, 0xC0,  // .2Fp.z..
                /* 0230 */  0x37, 0xE0, 0x18, 0xD1, 0x47, 0x09, 0xAE, 0xFE,  // 7...G...
                /* 0238 */  0xA0, 0x41, 0x07, 0x88, 0xFB, 0xFF, 0x0F, 0x10,  // .A......
                /* 0240 */  0x3E, 0xA8, 0x07, 0x08, 0x7C, 0xA3, 0x1F, 0x3D,  // >...|..=
                /* 0248 */  0xD0, 0xE3, 0xB2, 0xE8, 0xF3, 0x80, 0x8C, 0x9F,  // ........
                /* 0250 */  0x68, 0x34, 0x2F, 0x7E, 0x3A, 0xE0, 0x87, 0x0F,  // h4/~:...
                /* 0258 */  0xF0, 0x80, 0x7A, 0x48, 0x38, 0x50, 0xCC, 0xB4,  // ..zH8P..
                /* 0260 */  0x39, 0xE8, 0xB3, 0xCB, 0xA1, 0x63, 0x87, 0x0B,  // 9....c..
                /* 0268 */  0xFE, 0x13, 0x08, 0xB8, 0xE4, 0x1D, 0xC2, 0x40,  // .......@
                /* 0270 */  0x31, 0x62, 0xFC, 0x39, 0xC8, 0xA7, 0x30, 0xF0,  // 1b.9..0.
                /* 0278 */  0xFF, 0xFF, 0x4F, 0x61, 0xB8, 0x11, 0xF0, 0x20,  // ..Oa... 
                /* 0280 */  0xAF, 0x05, 0x9F, 0xB6, 0xA8, 0x74, 0x18, 0xD4,  // .....t..
                /* 0288 */  0x81, 0x0B, 0x30, 0x09, 0x1A, 0xE1, 0x59, 0xA2,  // ..0...Y.
                /* 0290 */  0x36, 0x08, 0x01, 0xBF, 0x4D, 0xBC, 0x6D, 0xF9,  // 6...M.m.
                /* 0298 */  0x16, 0x10, 0xE7, 0xC8, 0x7B, 0x3B, 0x70, 0x11,  // ....{;p.
                /* 02A0 */  0x8C, 0x08, 0xA7, 0x1D, 0xCA, 0x63, 0x88, 0x18,  // .....c..
                /* 02A8 */  0x23, 0xCA, 0xE3, 0x96, 0x51, 0xDE, 0xB6, 0x5E,  // #...Q..^
                /* 02B0 */  0x00, 0xE2, 0x9D, 0xE5, 0xF3, 0x96, 0x31, 0x82,  // ......1.
                /* 02B8 */  0x47, 0x7E, 0xE0, 0x62, 0x62, 0xDF, 0x13, 0xFA,  // G~.bb...
                /* 02C0 */  0xB9, 0xF9, 0xC0, 0x05, 0x38, 0xFB, 0xFF, 0x1F,  // ....8...
                /* 02C8 */  0xB8, 0x00, 0x0E, 0x05, 0x3D, 0x0C, 0xA1, 0x87,  // ....=...
                /* 02D0 */  0xE1, 0xA9, 0x9C, 0xCB, 0x13, 0xE5, 0xA9, 0x44,  // .......D
                /* 02D8 */  0x8C, 0x1A, 0x26, 0xEA, 0x33, 0x94, 0x2F, 0x1A,  // ..&.3./.
                /* 02E0 */  0x3E, 0x10, 0x81, 0xEF, 0xCC, 0x05, 0xFC, 0xFE,  // >.......
                /* 02E8 */  0xFF, 0x07, 0x22, 0x38, 0x02, 0xCF, 0x34, 0xA0,  // .."8..4.
                /* 02F0 */  0xF4, 0x39, 0x03, 0x81, 0x9C, 0x8A, 0x0F, 0x35,  // .9.....5
                /* 02F8 */  0xC0, 0x48, 0xF4, 0xAB, 0xC1, 0x27, 0x1A, 0x2A,  // .H...'.*
                /* 0300 */  0x13, 0x06, 0x75, 0xA8, 0x01, 0x4C, 0x5E, 0x61,  // ..u..L^a
                /* 0308 */  0x9E, 0x46, 0xCF, 0xF9, 0x59, 0xC6, 0xA7, 0x1A,  // .F..Y...
                /* 0310 */  0x1F, 0x4A, 0x8D, 0x63, 0x88, 0x97, 0x99, 0x87,  // .J.c....
                /* 0318 */  0x1A, 0x1F, 0x0B, 0x5E, 0x49, 0x7D, 0xA8, 0x31,  // ...^I}.1
                /* 0320 */  0x54, 0x9C, 0x87, 0x1A, 0x9F, 0x48, 0x03, 0x45,  // T....H.E
                /* 0328 */  0x7D, 0xB3, 0x79, 0xB6, 0x31, 0x7A, 0x7C, 0xDF,  // }.y.1z|.
                /* 0330 */  0x50, 0x0D, 0xF1, 0x50, 0xC3, 0x84, 0xBD, 0x23,  // P..P...#
                /* 0338 */  0xF4, 0xC1, 0xF5, 0xA1, 0x06, 0x1C, 0xFF, 0xFF,  // ........
                /* 0340 */  0x43, 0x0D, 0xC0, 0xFF, 0xFF, 0xFF, 0xA1, 0x06,  // C.......
                /* 0348 */  0x70, 0x74, 0x34, 0x80, 0x73, 0x64, 0xC4, 0x1D,  // pt4.sd..
                /* 0350 */  0x0D, 0xC0, 0x75, 0x28, 0x05, 0x0E, 0x47, 0x03,  // ..u(..G.
                /* 0358 */  0xE0, 0x71, 0x14, 0x02, 0xF3, 0x85, 0xC6, 0x47,  // .q.....G
                /* 0360 */  0x21, 0x60, 0xF1, 0xFF, 0x3F, 0x0A, 0xE1, 0x64,  // !`..?..d
                /* 0368 */  0x9F, 0x83, 0x50, 0x42, 0x8F, 0x42, 0x80, 0x54,  // ..PB.B.T
                /* 0370 */  0xC8, 0xA7, 0x88, 0x67, 0x1F, 0x5F, 0x7E, 0x1E,  // ...g._~.
                /* 0378 */  0x08, 0x22, 0xBC, 0xE6, 0xFB, 0x14, 0xE4, 0x43,  // .".....C
                /* 0380 */  0xBE, 0x8F, 0x42, 0x0C, 0xC6, 0x50, 0xBE, 0x06,  // ..B..P..
                /* 0388 */  0xF9, 0x28, 0xC4, 0xA0, 0x5E, 0x83, 0x7C, 0xDF,  // .(..^.|.
                /* 0390 */  0x37, 0xC8, 0x91, 0x18, 0xFB, 0x99, 0xC0, 0x47,  // 7......G
                /* 0398 */  0x21, 0x26, 0xED, 0x28, 0x04, 0x28, 0xFC, 0xFF,  // !&.(.(..
                /* 03A0 */  0x1F, 0x85, 0x00, 0xFE, 0xFF, 0xFF, 0x8F, 0x42,  // .......B
                /* 03A8 */  0x80, 0xB3, 0x00, 0x47, 0x03, 0xD0, 0x4D, 0xEB,  // ...G..M.
                /* 03B0 */  0x51, 0x08, 0xBC, 0x77, 0x96, 0xD3, 0x3E, 0x01,  // Q..w..>.
                /* 03B8 */  0x9F, 0x85, 0x00, 0xB3, 0xFF, 0xFF, 0xB3, 0x10,  // ........
                /* 03C0 */  0x30, 0x3B, 0x0A, 0x45, 0x3D, 0xE8, 0x57, 0xA1,  // 0;.E=.W.
                /* 03C8 */  0x27, 0x80, 0x17, 0x80, 0x18, 0x61, 0xDE, 0x81,  // '....a..
                /* 03D0 */  0x5E, 0x32, 0xD9, 0x5D, 0xDC, 0x38, 0x4F, 0x2E,  // ^2.].8O.
                /* 03D8 */  0xA7, 0x6D, 0x94, 0x97, 0x20, 0x1F, 0x28, 0x9E,  // .m.. .(.
                /* 03E0 */  0x85, 0x0C, 0xF5, 0x2E, 0x14, 0xF4, 0x8D, 0xDC,  // ........
                /* 03E8 */  0xA3, 0x8C, 0x19, 0x3F, 0xC4, 0xF3, 0x90, 0x21,  // ...?...!
                /* 03F0 */  0x9E, 0x85, 0x00, 0x76, 0xFD, 0xFF, 0xCF, 0x42,  // ...v...B
                /* 03F8 */  0x00, 0xFF, 0xFF, 0xFF, 0x47, 0x03, 0xF8, 0x2F,  // ....G../
                /* 0400 */  0x00, 0x9F, 0x85, 0x80, 0xE7, 0x09, 0xE0, 0x41,  // .......A
                /* 0408 */  0xDB, 0x67, 0x21, 0x80, 0x33, 0x87, 0xCB, 0xF3,  // .g!.3...
                /* 0410 */  0x0F, 0x7A, 0x60, 0xEF, 0x11, 0x9E, 0xF5, 0x71,  // .z`....q
                /* 0418 */  0xBF, 0x5E, 0x7A, 0xE0, 0x0F, 0x05, 0xCF, 0x42,  // .^z....B
                /* 0420 */  0x0C, 0xEB, 0x98, 0x7C, 0x16, 0x62, 0x10, 0x2F,  // ...|.b./
                /* 0428 */  0x9A, 0x86, 0x78, 0xE1, 0xF4, 0x61, 0xC0, 0xFF,  // ..x..a..
                /* 0430 */  0x7F, 0xBC, 0xC0, 0xAF, 0x9C, 0x06, 0x0A, 0x12,  // ........
                /* 0438 */  0xE8, 0x59, 0x08, 0x60, 0xFC, 0xFF, 0xFF, 0x2C,  // .Y.`...,
                /* 0440 */  0x04, 0x90, 0x71, 0x8D, 0x3A, 0x0B, 0x01, 0xCB,  // ..q.:...
                /* 0448 */  0x63, 0x0C, 0x3B, 0xAD, 0x24, 0xF8, 0xFF, 0x3F,  // c.;.$..?
                /* 0450 */  0x0B, 0x01, 0x9F, 0x5C, 0x46, 0x0E, 0x42, 0x98,  // ...\F.B.
                /* 0458 */  0x88, 0x6F, 0x05, 0x1F, 0x33, 0x01, 0xA5, 0xE7,  // .o..3...
                /* 0460 */  0xA0, 0x17, 0x77, 0x63, 0x04, 0x7E, 0x91, 0x78,  // ..wc.~.x
                /* 0468 */  0xCC, 0x64, 0x47, 0x4D, 0xC3, 0x3C, 0x0B, 0x19,  // .dGM.<..
                /* 0470 */  0xEF, 0x30, 0xCE, 0xE0, 0x09, 0xDE, 0x93, 0x7F,  // .0......
                /* 0478 */  0x16, 0x62, 0x60, 0xC7, 0x18, 0xEC, 0x51, 0xC8,  // .b`...Q.
                /* 0480 */  0xA0, 0x06, 0x8F, 0x1D, 0x22, 0x4C, 0xA0, 0x67,  // ...."L.g
                /* 0488 */  0x21, 0x16, 0x6A, 0xDC, 0x3A, 0x7F, 0xF8, 0x2C,  // !.j.:..,
                /* 0490 */  0x04, 0xBC, 0xFF, 0xFF, 0x67, 0x21, 0xC0, 0xD3,  // ....g!..
                /* 0498 */  0x61, 0xC3, 0x67, 0x0D, 0xF0, 0x0C, 0xDF, 0xA3,  // a.g.....
                /* 04A0 */  0x3A, 0x87, 0xC7, 0x63, 0xE0, 0x92, 0x55, 0xC7,  // :..c..U.
                /* 04A8 */  0x09, 0x83, 0xE5, 0x5E, 0xA7, 0x6C, 0x9C, 0x61,  // ...^.l.a
                /* 04B0 */  0xE8, 0x20, 0xAC, 0x0E, 0x48, 0xC3, 0xC1, 0xDC,  // . ..H...
                /* 04B8 */  0x43, 0x0E, 0xE2, 0x7C, 0xD8, 0x40, 0xAD, 0x08,  // C..|.@..
                /* 04C0 */  0x4E, 0xC7, 0x24, 0x0F, 0xDA, 0x5A, 0x28, 0xA4,  // N.$..Z(.
                /* 04C8 */  0x80, 0x46, 0x03, 0x32, 0xBC, 0x33, 0x9F, 0x96,  // .F.2.3..
                /* 04D0 */  0x28, 0x88, 0x01, 0x7D, 0x02, 0xB2, 0x8D, 0x73,  // (..}...s
                /* 04D8 */  0x00, 0x6A, 0x2F, 0x9A, 0x02, 0x39, 0xDA, 0x60,  // .j/..9.`
                /* 04E0 */  0xF4, 0x5F, 0x16, 0xE8, 0x6C, 0x7C, 0x0D, 0xE0,  // ._..l|..
                /* 04E8 */  0x1A, 0x20, 0x74, 0x30, 0x30, 0xB4, 0xD5, 0xDC,  // . t00...
                /* 04F0 */  0x62, 0x50, 0x60, 0xC6, 0x7F, 0x70, 0x31, 0x81,  // bP`..p1.
                /* 04F8 */  0x8F, 0x2E, 0xF8, 0xB3, 0x00, 0xEE, 0xFF, 0x3F,  // .......?
                /* 0500 */  0x5C, 0x8F, 0xF6, 0x5D, 0xA0, 0xEA, 0xC9, 0xEA,  // \..]....
                /* 0508 */  0x8A, 0x60, 0x75, 0x97, 0x17, 0x08, 0x33, 0x32,  // .`u...32
                /* 0510 */  0x41, 0x7D, 0x07, 0x02, 0x50, 0x00, 0xF9, 0x0E,  // A}..P...
                /* 0518 */  0xE0, 0xA3, 0xD3, 0x73, 0x00, 0x9B, 0x48, 0x88,  // ...s..H.
                /* 0520 */  0x30, 0xD1, 0x8C, 0x8E, 0x98, 0x30, 0x2A, 0xFA,  // 0....0*.
                /* 0528 */  0x84, 0x29, 0x88, 0x27, 0xEC, 0x58, 0x13, 0x46,  // .).'.X.F
                /* 0530 */  0xCF, 0xC4, 0x77, 0x1B, 0x36, 0x62, 0x4C, 0x88,  // ..w.6bL.
                /* 0538 */  0xDB, 0x06, 0xB4, 0x09, 0x06, 0xF5, 0x3D, 0x08,  // ......=.
                /* 0540 */  0xD6, 0x90, 0xF9, 0x58, 0x7C, 0x67, 0xC0, 0x4D,  // ...X|g.M
                /* 0548 */  0x19, 0x8C, 0x73, 0x62, 0xD7, 0x04, 0x0B, 0x9C,  // ..sb....
                /* 0550 */  0x33, 0xC8, 0xE1, 0x31, 0xD7, 0x2F, 0x7E, 0x5B,  // 3..1./~[
                /* 0558 */  0xF2, 0xE8, 0xF8, 0x41, 0xC1, 0x37, 0x1C, 0x86,  // ...A.7..
                /* 0560 */  0xFD, 0x30, 0xE6, 0x19, 0xBD, 0x8A, 0xF9, 0xE6,  // .0......
                /* 0568 */  0x86, 0x81, 0xF5, 0x78, 0x39, 0xAC, 0xD1, 0xC2,  // ...x9...
                /* 0570 */  0x1E, 0xDA, 0xAB, 0x87, 0xCF, 0x2D, 0x3E, 0x4F,  // .....->O
                /* 0578 */  0x18, 0x23, 0xAC, 0x2F, 0x2C, 0xE0, 0x00, 0xFC,  // .#./,...
                /* 0580 */  0xFF, 0xBF, 0x5A, 0xC1, 0xBE, 0x6B, 0x80, 0xE7,  // ..Z..k..
                /* 0588 */  0x26, 0xE4, 0xBB, 0x06, 0xC0, 0xDA, 0xFF, 0xFF,  // &.......
                /* 0590 */  0x5D, 0x03, 0xFE, 0x35, 0xC1, 0x77, 0x0D, 0xE0,  // ]..5.w..
                /* 0598 */  0x3D, 0x74, 0xDF, 0x35, 0x80, 0x6B, 0xF6, 0xBB,  // =t.5.k..
                /* 05A0 */  0x06, 0xEA, 0x18, 0x60, 0x85, 0x77, 0x0D, 0x68,  // ...`.w.h
                /* 05A8 */  0xB7, 0xB4, 0x57, 0xB4, 0x87, 0x2A, 0x6B, 0xBA,  // ..W..*k.
                /* 05B0 */  0x6C, 0xA0, 0xD4, 0x5C, 0x36, 0x00, 0x6D, 0xFF,  // l..\6.m.
                /* 05B8 */  0xFF, 0xCB, 0x06, 0xB0, 0x91, 0x32, 0x61, 0x54,  // .....2aT
                /* 05C0 */  0xF8, 0x09, 0x53, 0x10, 0x4F, 0xD8, 0xC1, 0x2E,  // ..S.O...
                /* 05C8 */  0x1B, 0xA0, 0x88, 0x71, 0xD9, 0x00, 0xFD, 0xD8,  // ...q....
                /* 05D0 */  0x5E, 0x36, 0x80, 0xC1, 0x3D, 0x81, 0xDF, 0x36,  // ^6..=..6
                /* 05D8 */  0x80, 0x37, 0xA4, 0x6F, 0x1B, 0xC0, 0xF4, 0xFF,  // .7.o....
                /* 05E0 */  0x0F, 0x31, 0xFF, 0x6D, 0x03, 0xC5, 0x61, 0x95,  // .1.m..a.
                /* 05E8 */  0xB7, 0x0D, 0x88, 0x87, 0x77, 0x46, 0x60, 0x55,  // ....wF`U
                /* 05F0 */  0xD7, 0x0D, 0x94, 0x9E, 0xEB, 0x06, 0x40, 0x02,  // ......@.
                /* 05F8 */  0x31, 0x13, 0x46, 0xC5, 0x9F, 0x30, 0x05, 0xF1,  // 1.F..0..
                /* 0600 */  0x84, 0x1D, 0xED, 0xBA, 0x01, 0x8A, 0x20, 0xD7,  // ...... .
                /* 0608 */  0x0D, 0xD0, 0xCF, 0xEB, 0x94, 0xC1, 0xFA, 0xFF,  // ........
                /* 0610 */  0xBF, 0x6E, 0x60, 0x2F, 0x0A, 0x98, 0xFB, 0x06,  // .n`/....
                /* 0618 */  0xF0, 0x86, 0xE5, 0xF7, 0x0D, 0xC0, 0xC7, 0xE5,  // ........
                /* 0620 */  0x1B, 0x73, 0xDF, 0x00, 0x6C, 0xFE, 0xFF, 0xEF,  // .s..l...
                /* 0628 */  0x1B, 0x00, 0x13, 0x2E, 0x0A, 0xB8, 0xFB, 0x06,  // ........
                /* 0630 */  0xF0, 0xBE, 0x48, 0xFB, 0xBE, 0x01, 0x5C, 0x83,  // ..H...\.
                /* 0638 */  0x49, 0xF8, 0xFF, 0xDF, 0xF5, 0xE8, 0x0B, 0x40,  // I......@
                /* 0640 */  0x51, 0x60, 0x50, 0x43, 0xF2, 0x99, 0x00, 0x3F,  // Q`PC...?
                /* 0648 */  0xBA, 0x83, 0x3B, 0xA6, 0xE0, 0x4C, 0x12, 0x1C,  // ..;..L..
                /* 0650 */  0x6A, 0xE0, 0xBE, 0x02, 0x3C, 0xCD, 0x9F, 0xD6,  // j...<...
                /* 0658 */  0x7B, 0xBD, 0xE7, 0xF1, 0x24, 0x10, 0x92, 0x1D,  // {...$...
                /* 0660 */  0x61, 0x7C, 0x6C, 0x43, 0x9C, 0x0C, 0xC8, 0x41,  // a|lC...A
                /* 0668 */  0xDC, 0x47, 0xF7, 0x88, 0xEF, 0xE1, 0x86, 0x49,  // .G.....I
                /* 0670 */  0xE0, 0x21, 0x33, 0x34, 0x0E, 0x8D, 0x1D, 0x86,  // .!34....
                /* 0678 */  0xEF, 0x02, 0xC1, 0x0E, 0xE2, 0x30, 0xCE, 0xD7,  // .....0..
                /* 0680 */  0x04, 0x9E, 0xD0, 0x83, 0xC0, 0x7B, 0xF9, 0xA3,  // .....{..
                /* 0688 */  0x41, 0xF1, 0x77, 0x03, 0x4A, 0x60, 0xB8, 0xD0,  // A.w.J`..
                /* 0690 */  0x98, 0x91, 0xFA, 0x6C, 0xFF, 0x8E, 0x70, 0x24,  // ...l..p$
                /* 0698 */  0x26, 0xB0, 0x7B, 0x48, 0x59, 0x13, 0xA0, 0xF1,  // &.{HY...
                /* 06A0 */  0x96, 0x43, 0x20, 0x7A, 0xC3, 0x91, 0x2D, 0x14,  // .C z..-.
                /* 06A8 */  0xCD, 0x2D, 0xCA, 0xFB, 0x42, 0x14, 0x3B, 0x43,  // .-..B.;C
                /* 06B0 */  0x10, 0x46, 0x94, 0x60, 0x41, 0x9E, 0xD6, 0x62,  // .F.`A..b
                /* 06B8 */  0x45, 0x79, 0x66, 0x37, 0x42, 0xC4, 0x10, 0xAF,  // Eyf7B...
                /* 06C0 */  0x0C, 0x81, 0x5E, 0x12, 0xC2, 0x07, 0x79, 0xEC,  // ..^...y.
                /* 06C8 */  0x89, 0xD3, 0xFE, 0x20, 0x88, 0xF8, 0x17, 0x82,  // ... ....
                /* 06D0 */  0x3C, 0x80, 0x28, 0xD2, 0x68, 0x50, 0xE7, 0x06,  // <.(.hP..
                /* 06D8 */  0x8F, 0xDD, 0x87, 0x10, 0x5F, 0xFE, 0x7D, 0xB8,  // ...._.}.
                /* 06E0 */  0xF7, 0xE8, 0x0E, 0xEE, 0x45, 0xFE, 0xA0, 0x3D,  // ....E..=
                /* 06E8 */  0x3C, 0x76, 0xC2, 0xF0, 0x41, 0x03, 0x8E, 0x6B,  // <v..A..k
                /* 06F0 */  0x40, 0x4D, 0xFF, 0x19, 0x01, 0x2C, 0x97, 0x7F,  // @M...,..
                /* 06F8 */  0xF8, 0xE3, 0xF1, 0x3D, 0xC1, 0xF3, 0x39, 0xE1,  // ...=..9.
                /* 0700 */  0x04, 0x96, 0x3F, 0x08, 0xD4, 0x71, 0x84, 0xCF,  // ..?..q..
                /* 0708 */  0xF3, 0x85, 0xC3, 0x90, 0xCF, 0x02, 0x87, 0xC5,  // ........
                /* 0710 */  0xC4, 0x0A, 0xF8, 0xFF, 0x9F, 0x4C, 0xD8, 0x78,  // .....L.x
                /* 0718 */  0xC0, 0x7F, 0x0F, 0x79, 0xFD, 0xF7, 0xCD, 0xC0,  // ...y....
                /* 0720 */  0xF3, 0x35, 0xC1, 0x88, 0x10, 0x72, 0x32, 0x1E,  // .5...r2.
                /* 0728 */  0x34, 0xE8, 0xD9, 0xF8, 0x80, 0xE1, 0xEB, 0x09,  // 4.......
                /* 0730 */  0x3B, 0x77, 0x70, 0x51, 0xE7, 0x0E, 0xD4, 0xD1,  // ;wpQ....
                /* 0738 */  0xC1, 0xA7, 0x06, 0x76, 0xB3, 0xC1, 0x1C, 0xB7,  // ...v....
                /* 0740 */  0xF9, 0x59, 0x03, 0xFC, 0x23, 0x84, 0x7F, 0x7B,  // .Y..#..{
                /* 0748 */  0xF0, 0xBC, 0x7C, 0x65, 0x78, 0x75, 0x48, 0xE0,  // ..|exuH.
                /* 0750 */  0x90, 0x23, 0x44, 0x8F, 0xCB, 0x23, 0xC4, 0x9C,  // .#D..#..
                /* 0758 */  0x6F, 0x30, 0x43, 0x04, 0xD7, 0x59, 0x00, 0x1C,  // o0C..Y..
                /* 0760 */  0x43, 0x04, 0x3E, 0x67, 0x4C, 0x9F, 0x71, 0x60,  // C.>gL.q`
                /* 0768 */  0xFE, 0xFF, 0xCF, 0x38, 0xEC, 0xD2, 0xC3, 0x07,  // ...8....
                /* 0770 */  0x6A, 0x78, 0x13, 0xF8, 0xFE, 0x8C, 0x3B, 0xD2,  // jx....;.
                /* 0778 */  0x18, 0x9C, 0x1F, 0x33, 0x1E, 0x76, 0x18, 0xF8,  // ...3.v..
                /* 0780 */  0xFB, 0x8E, 0x67, 0x70, 0x34, 0x3E, 0xA0, 0x18,  // ..gp4>..
                /* 0788 */  0x21, 0xF8, 0x73, 0xC9, 0x73, 0x8A, 0x35, 0x0F,  // !.s.s.5.
                /* 0790 */  0x52, 0x33, 0x7A, 0x67, 0x38, 0x04, 0x76, 0xB3,  // R3zg8.v.
                /* 0798 */  0xC2, 0x1D, 0x38, 0x3C, 0x04, 0x3E, 0x80, 0x56,  // ..8<.>.V
                /* 07A0 */  0x27, 0x47, 0x4E, 0x3F, 0xA7, 0x84, 0x1B, 0x3E,  // 'GN?...>
                /* 07A8 */  0xBF, 0x0A, 0x60, 0x0E, 0x41, 0x38, 0x85, 0x36,  // ..`.A8.6
                /* 07B0 */  0x7D, 0x6A, 0x34, 0x6A, 0xD5, 0xA0, 0x4C, 0x8D,  // }j4j..L.
                /* 07B8 */  0x32, 0x0D, 0x6A, 0xF5, 0xA9, 0xD4, 0x98, 0xB1,  // 2.j.....
                /* 07C0 */  0x0B, 0x8B, 0x03, 0xBE, 0x02, 0x74, 0x1C, 0xB0,  // .....t..
                /* 07C8 */  0x3C, 0x0A, 0x1D, 0xC1, 0xC8, 0x9B, 0x40, 0x20,  // <.....@ 
                /* 07D0 */  0x0E, 0x0B, 0x42, 0x23, 0xBD, 0x71, 0x04, 0x62,  // ..B#.q.b
                /* 07D8 */  0xC9, 0xEF, 0x2F, 0x81, 0x58, 0xEE, 0x03, 0x45,  // ../.X..E
                /* 07E0 */  0x20, 0x0E, 0x68, 0x02, 0x9C, 0xAA, 0x00, 0xA7,  //  .h.....
                /* 07E8 */  0xAF, 0x01, 0x81, 0x38, 0x32, 0x08, 0x15, 0xFA,  // ...82...
                /* 07F0 */  0x35, 0x13, 0x88, 0x63, 0x82, 0xD0, 0x50, 0x3E,  // 5..c..P>
                /* 07F8 */  0x40, 0x98, 0xF4, 0x17, 0x80, 0x00, 0x89, 0x11,  // @.......
                /* 0800 */  0x10, 0x16, 0xEE, 0xE5, 0x20, 0x10, 0x4B, 0x7B,  // .... .K{
                /* 0808 */  0x2D, 0x08, 0xC4, 0x42, 0xAC, 0x80, 0xB0, 0xB8,  // -..B....
                /* 0810 */  0x20, 0x34, 0x9C, 0x16, 0x10, 0x26, 0xC9, 0x0C,  //  4...&..
                /* 0818 */  0x08, 0x0B, 0x04, 0x42, 0xE5, 0x3F, 0xD3, 0x04,  // ...B.?..
                /* 0820 */  0x62, 0x91, 0x6E, 0x00, 0xE9, 0xBA, 0x05, 0xE2,  // b.n.....
                /* 0828 */  0x20, 0x7A, 0x40, 0x98, 0x0C, 0x3F, 0x20, 0x2C,  //  z@..? ,
                /* 0830 */  0x34, 0x08, 0x8D, 0xF6, 0x6C, 0x10, 0x20, 0x31,  // 4...l. 1
                /* 0838 */  0x04, 0xC2, 0xE2, 0x3B, 0x02, 0x61, 0xE2, 0xDF,  // ...;.a..
                /* 0840 */  0x44, 0x02, 0x71, 0x4A, 0x4B, 0x10, 0x37, 0xA5,  // D.qJK.7.
                /* 0848 */  0x01, 0x06, 0x11, 0x90, 0x93, 0x6A, 0x02, 0x62,  // .....j.b
                /* 0850 */  0xB9, 0x41, 0x34, 0x24, 0xF2, 0xB0, 0x10, 0x90,  // .A4$....
                /* 0858 */  0x93, 0x82, 0x68, 0xC0, 0xC4, 0x14, 0x90, 0xFF,  // ..h.....
                /* 0860 */  0xFF, 0x43, 0x13, 0x88, 0x80, 0x9C, 0xCA, 0x15,  // .C......
                /* 0868 */  0x10, 0x8B, 0x08, 0x22, 0x20, 0x27, 0x7B, 0x52,  // ..." '{R
                /* 0870 */  0x09, 0xC8, 0x39, 0x41, 0x74, 0x04, 0x20, 0xBA,  // ..9At. .
                /* 0878 */  0x80, 0x58, 0x3E, 0x10, 0x01, 0x39, 0x96, 0x2F,  // .X>..9./
                /* 0880 */  0x20, 0x16, 0x12, 0x44, 0x40, 0x4E, 0xF4, 0xF3,  //  ..D@N..
                /* 0888 */  0x09, 0x44, 0xE2, 0x81, 0x68, 0x10, 0xE4, 0x3F,  // .D..h..?
                /* 0890 */  0x21, 0x20, 0x67, 0x04, 0x11, 0x10, 0x79, 0x12,  // ! g...y.
                /* 0898 */  0x05, 0x21, 0x9A, 0x3E, 0x62, 0x02, 0x71, 0x6A,  // .!.>b.qj
                /* 08A0 */  0x10, 0x9A, 0xEC, 0x27, 0x14, 0x84, 0xFC, 0xFF,  // ...'....
                /* 08A8 */  0x01                                             // .
            })
        }

        Device (ACEL)
        {
            Name (_HID, EisaId ("HPQ0004"))  // _HID: Hardware ID
            Name (DVPN, 0xFF)
            Name (CNST, 0xFF)
            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                INIT ()
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                Interrupt (ResourceConsumer, Edge, ActiveLow, Exclusive, ,, )
                {
                    0x00000017,
                }
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                P80H = 0x50
                If ((OSYS >= 0x07D6))
                {
                    If ((DVPN == 0xFF))
                    {
                        P80H = 0x60
                        Local0 = 0x0F
                        Local1 = ^^PCI0.SBUS.SRDB (0x39, 0x20)
                        P80H = 0x61
                        If ((Local1 == 0xFFFF))
                        {
                            Local0 = Zero
                        }

                        DVPN = Local0
                    }
                }
                Else
                {
                    DVPN = Zero
                }

                Return (DVPN) /* \_SB_.ACEL.DVPN */
            }

            Method (INIT, 0, Serialized)
            {
                If (_STA ())
                {
                    P80H = 0x51
                    ^^PCI0.SBUS.SWRB (0x38, 0x20, 0x47)
                    ^^PCI0.SBUS.SWRB (0x38, 0x21, 0x0A)
                    ^^PCI0.SBUS.SWRB (0x38, 0x32, 0x14)
                    ^^PCI0.SBUS.SWRB (0x38, 0x33, 0x02)
                    ^^PCI0.SBUS.SWRB (0x38, 0x30, 0x95)
                    Local0 = ^^PCI0.SBUS.SRDB (0x39, 0x23)
                    ^^PCI0.SBUS.SWRB (0x38, 0x36, 0x11)
                    ^^PCI0.SBUS.SWRB (0x38, 0x37, One)
                    ^^PCI0.SBUS.SWRB (0x38, 0x34, 0x2A)
                    CNST = 0xFF
                    ADJT ()
                }
            }

            Method (ADJT, 0, Serialized)
            {
                If (_STA ())
                {
                    P80H = 0x52
                    Local0 = PWRS /* \PWRS */
                    If (((^^LID0._LID () == Zero) && (Local0 == Zero)))
                    {
                        If ((CNST != One))
                        {
                            CNST = One
                            ^^PCI0.SBUS.SWRB (0x38, 0x22, 0xC2)
                        }
                    }
                    ElseIf ((CNST != Zero))
                    {
                        CNST = Zero
                        ^^PCI0.SBUS.SWRB (0x38, 0x22, 0xC1)
                    }
                }
            }

            Method (CLRI, 0, Serialized)
            {
                P80H = 0x53
                Local0 = Zero
                If ((PWRS == Zero))
                {
                    If ((^^BAT0._STA () == 0x1F))
                    {
                        If (ECOK)
                        {
                            If ((B1B2 (^^PCI0.LPC.EC0.MBR0, ^^PCI0.LPC.EC0.MBR1) <= 0x96))
                            {
                                Local0 = Zero
                            }
                        }
                    }
                }

                Return (Local0)
            }

            Method (ALRD, 1, Serialized)
            {
                P80H = 0x54
                Local0 = ^^PCI0.SBUS.SRDB (0x39, Arg0)
                Return (Local0)
            }

            Method (ALWR, 2, Serialized)
            {
                P80H = 0x55
                Local0 = ^^PCI0.SBUS.SWRB (0x38, Arg0, Arg1)
                Return (Local0)
            }

            Method (ALED, 1, Serialized)
            {
                P80H = 0x56
                If (Arg0)
                {
                    HLED = One
                }
                Else
                {
                    HLED = Zero
                }
            }

            Method (ALID, 1, Serialized)
            {
                P80H = 0x57
                Return (^^LID0._LID ())
            }

            Method (ADSN, 0, Serialized)
            {
                P80H = 0x58
                Local0 = Zero
                Return (Local0)
            }
        }

        Device (QBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x04))
                {
                    Notify (QBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x01                                             // .
                })
            }
        }

        Device (DBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, 0x02)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x05))
                {
                    Notify (DBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x02                                             // .
                })
            }
        }

        Device (MBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, 0x03)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x03))
                {
                    Notify (MBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x03                                             // .
                })
            }
        }

        Device (EBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, 0x04)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x10))
                {
                    Notify (EBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x04                                             // .
                })
            }
        }

        Device (PBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, 0x06)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x06))
                {
                    Notify (PBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x06                                             // .
                })
            }
        }

        Device (VBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, 0x07)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x09))
                {
                    Notify (VBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x07                                             // .
                })
            }
        }

        Device (TBTN)
        {
            Name (_HID, EisaId ("PNP0C32") /* Direct App Launch Button */)  // _HID: Hardware ID
            Name (_UID, 0x08)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((^^PCI0.TPOS == 0x40))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (GHID, 0, NotSerialized)
            {
                If ((SVIM == 0x12))
                {
                    Notify (TBTN, 0x02) // Device Wake
                }

                Return (Buffer (One)
                {
                     0x08                                             // .
                })
            }
        }
    }
}

