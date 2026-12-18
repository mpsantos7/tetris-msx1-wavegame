;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module tetris1
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _PSG_SetVolume
	.globl _PSG_SetTone
	.globl _PSG_SetRegister
	.globl _Math_GetRandom8
	.globl _VDP_LoadColor_GM2
	.globl _VDP_LoadPattern_GM2
	.globl _VDP_Poke_16K
	.globl _VDP_FillVRAM_16K
	.globl _VDP_WriteVRAM_16K
	.globl _VDP_RegWriteBakMask
	.globl _VDP_RegWrite
	.globl _VDP_SetMode
	.globl _VDP_ClearVRAM
	.globl _Keyboard_Read
	.globl _Joystick_Read
	.globl _g_SLTSL
	.globl _g_GRPACY
	.globl _g_GRPACX
	.globl _g_LOGOPR
	.globl _g_CMASK
	.globl _g_CLOC
	.globl _g_FNKSTR
	.globl _g_GETPNT
	.globl _g_PUTPNT
	.globl _g_ATRBYT
	.globl _g_BDRCLR
	.globl _g_BAKCLR
	.globl _g_FORCLR
	.globl _g_CSRX
	.globl _g_CSRY
	.globl _g_CLIKSW
	.globl _g_MLTPAT
	.globl _g_MLTATR
	.globl _g_MLTCGP
	.globl _g_MLTCOL
	.globl _g_MLTNAM
	.globl _g_GRPPAT
	.globl _g_GRPATR
	.globl _g_GRPCGP
	.globl _g_GRPCOL
	.globl _g_GRPNAM
	.globl _g_T32PAT
	.globl _g_T32ATR
	.globl _g_T32CGP
	.globl _g_T32COL
	.globl _g_T32NAM
	.globl _g_TXTPAT
	.globl _g_TXTATR
	.globl _g_TXTCGP
	.globl _g_TXTCOL
	.globl _g_TXTNAM
	.globl _g_CLMLST
	.globl _g_CRTCNT
	.globl _g_LINLEN
	.globl _g_LINL32
	.globl _g_LINL40
	.globl _g_Font_MGL_Sys1
	.globl _g_BDOS
	.globl _g_MASTER
	.globl _g_RAMAD3
	.globl _g_RAMAD2
	.globl _g_RAMAD1
	.globl _g_RAMAD0
	.globl _g_BREAKV
	.globl _g_DISKVE
	.globl _g_KANJTABLE
	.globl _g_STRSRC
	.globl _g_SUBRID
	.globl _g_CHAR_16
	.globl _g_MSXMID
	.globl _g_MSXVER
	.globl _g_ROMVersion
	.globl _g_BASRVN
	.globl _g_VDP_DW
	.globl _g_VDP_DR
	.globl _g_CGTABL
	.globl _g_SVFFFD
	.globl _g_RG27SAV
	.globl _g_RG26SAV
	.globl _g_RG25SAV
	.globl _g_SVFFF8
	.globl _g_MINROM
	.globl _g_RG23SAV
	.globl _g_RG22SAV
	.globl _g_RG21SAV
	.globl _g_RG20SAV
	.globl _g_RG19SAV
	.globl _g_RG18SAV
	.globl _g_RG17SAV
	.globl _g_RG16SAV
	.globl _g_RG15SAV
	.globl _g_RG14SAV
	.globl _g_RG13SAV
	.globl _g_RG12SAV
	.globl _g_RG11SAV
	.globl _g_RG10SAV
	.globl _g_RG09SAV
	.globl _g_RG08SAV
	.globl _g_PROCNM
	.globl _g_SLTWRK
	.globl _g_SLTATR
	.globl _g_SLTTBL
	.globl _g_EXPTBL
	.globl _g_MNROM
	.globl _g_DRWANG
	.globl _g_DRWSCL
	.globl _g_DRWFLG
	.globl _g_GYPOS
	.globl _g_GXPOS
	.globl _g_BRDATR
	.globl _g_CASPRV
	.globl _g_OLDSCR
	.globl _g_SCRMOD
	.globl _g_FLBMEM
	.globl _g_KANAMD
	.globl _g_KANAST
	.globl _g_CAPST
	.globl _g_CSTYLE
	.globl _g_CSRSW
	.globl _g_INSFLG
	.globl _g_ESCCNT
	.globl _g_GRPHED
	.globl _g_WINWID
	.globl _g_LOWLIM
	.globl _g_INTCNT
	.globl _g_INTVAL
	.globl _g_JIFFY
	.globl _g_PADX
	.globl _g_PADY
	.globl _g_INTFLG
	.globl _g_RTYCNT
	.globl _g_TRPTBL
	.globl _g_HIMEM
	.globl _g_BOTTOM
	.globl _g_PATWRK
	.globl _g_LINWRK
	.globl _g_KEYBUF
	.globl _g_NEWKEY
	.globl _g_OLDKEY
	.globl _g_CLIKFL
	.globl _g_ONGSBF
	.globl _g_FNKFLG
	.globl _g_FNKSWI
	.globl _g_CODSAV
	.globl _g_FSTPOS
	.globl _g_LINTTB
	.globl _g_BASROM
	.globl _g_ENSTOP
	.globl _g_VCBC
	.globl _g_VCBB
	.globl _g_VCBA
	.globl _g_PLYCNT
	.globl _g_MUSICF
	.globl _g_QUEUEN
	.globl _g_MCLPTR
	.globl _g_MCLLEN
	.globl _g_SAVVOL
	.globl _g_VOICEN
	.globl _g_SAVSP
	.globl _g_PRSCNT
	.globl _g_LSTMOD
	.globl _g_LSTCOM
	.globl _g_COMMSK
	.globl _g_ESTBLS
	.globl _g_FLAGS
	.globl _g_ERRORS
	.globl _g_DATCNT
	.globl _g_DEVNUM
	.globl _g_OLDINT
	.globl _g_OLDSTT
	.globl _g_MEXBIh
	.globl _g_RSIQLN
	.globl _g_RSFCB
	.globl _g_TOCNT
	.globl _g_RSTMP
	.globl _g_YSAVE
	.globl _g_XSAVE
	.globl _g_NORUSE
	.globl _g_MODE
	.globl _g_ROMA
	.globl _g_CHRCNT
	.globl _g_EXBRSA
	.globl _g_AVCSAV
	.globl _g_ACPAGE
	.globl _g_DPPAGE
	.globl _g_RS2IQ
	.globl _g_VOICCQ
	.globl _g_VOICBQ
	.globl _g_VOICAQ
	.globl _g_QUEBAK
	.globl _g_QUETAB
	.globl _g_ASPCT2
	.globl _g_ASPCT1
	.globl _g_HEADER
	.globl _g_HIGH
	.globl _g_LOW
	.globl _g_CS240
	.globl _g_CS120
	.globl _g_REPCNT
	.globl _g_SCNCNT
	.globl _g_FRCNEW
	.globl _g_QUEUES
	.globl _g_MINUPD
	.globl _g_MAXUPD
	.globl _g_TRGFLG
	.globl _g_STATFL
	.globl _g_RG7SAV
	.globl _g_RG6SAV
	.globl _g_RG5SAV
	.globl _g_RG4SAV
	.globl _g_RG3SAV
	.globl _g_RG2SAV
	.globl _g_RG1SAV
	.globl _g_RG0SAV
	.globl _g_CNSDFG
	.globl _g_USRTAB
	.globl _g_CLPRIM
	.globl _g_WRPRIM
	.globl _g_RDPRIM
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
_g_PSG_RegPort	=	0x00a0
_g_PSG_DataPort	=	0x00a1
_g_PSG_StatPort	=	0x00a2
_g_PSG_Ext_RegPort	=	0x0010
_g_PSG_Ext_DataPort	=	0x0011
_g_PSG_Ext_StatPort	=	0x0012
_g_Printer_ControlPort	=	0x0090
_g_Printer_DataPort	=	0x0091
_g_MSXMusic_IndexPort	=	0x007c
_g_MSXMusic_DataPort	=	0x007d
_g_VDP_DataPort	=	0x0098
_g_VDP_RegPort	=	0x0099
_g_VDP_AddrPort	=	0x0099
_g_VDP_StatPort	=	0x0099
_g_PortPrimarySlot	=	0x00a8
_g_PortReadKeyboard	=	0x00a9
_g_PortAccessKeyboard	=	0x00aa
_g_PortControl	=	0x00ab
_g_RTC_AddrPort	=	0x00b4
_g_RTC_DataPort	=	0x00b5
_g_MSXAudio_IndexPort	=	0x00c0
_g_MSXAudio_DataPort	=	0x00c1
_g_MSXAudio_IndexPort2	=	0x00c2
_g_MSXAudio_DataPort2	=	0x00c3
_g_Kanji_Level1LowPort	=	0x00d8
_g_Kanji_Level1HighPort	=	0x00d9
_g_Kanji_Level2LowPort	=	0x00da
_g_Kanji_Level2HighPort	=	0x00db
_g_TimerLowPort	=	0x00e6
_g_TimerHighPort	=	0x00e7
_g_PortWaveGame	=	0x0092
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_g_LINL40	=	0xf3ae
_g_LINL32	=	0xf3af
_g_LINLEN	=	0xf3b0
_g_CRTCNT	=	0xf3b1
_g_CLMLST	=	0xf3b2
_g_TXTNAM	=	0xf3b3
_g_TXTCOL	=	0xf3b5
_g_TXTCGP	=	0xf3b7
_g_TXTATR	=	0xf3b9
_g_TXTPAT	=	0xf3bb
_g_T32NAM	=	0xf3bd
_g_T32COL	=	0xf3bf
_g_T32CGP	=	0xf3c1
_g_T32ATR	=	0xf3c3
_g_T32PAT	=	0xf3c5
_g_GRPNAM	=	0xf3c7
_g_GRPCOL	=	0xf3c9
_g_GRPCGP	=	0xf3cb
_g_GRPATR	=	0xf3cd
_g_GRPPAT	=	0xf3cf
_g_MLTNAM	=	0xf3d1
_g_MLTCOL	=	0xf3d3
_g_MLTCGP	=	0xf3d5
_g_MLTATR	=	0xf3d7
_g_MLTPAT	=	0xf3d9
_g_CLIKSW	=	0xf3db
_g_CSRY	=	0xf3dc
_g_CSRX	=	0xf3dd
_g_FORCLR	=	0xf3e9
_g_BAKCLR	=	0xf3ea
_g_BDRCLR	=	0xf3eb
_g_ATRBYT	=	0xf3f2
_g_PUTPNT	=	0xf3f8
_g_GETPNT	=	0xf3fa
_g_FNKSTR	=	0xf87f
_g_CLOC	=	0xf92a
_g_CMASK	=	0xf92c
_g_LOGOPR	=	0xfb02
_g_GRPACX	=	0xfcb7
_g_GRPACY	=	0xfcb9
_g_SLTSL	=	0xffff
_g_Field:
	.ds 200
_g_State:
	.ds 1
_g_Kind:
	.ds 1
_g_Next:
	.ds 1
_g_Rot:
	.ds 1
_g_PX:
	.ds 1
_g_PY:
	.ds 1
_g_Last:
	.ds 1
_g_Level:
	.ds 1
_g_StartLevel:
	.ds 1
_g_Period:
	.ds 1
_g_Fall:
	.ds 1
_g_Das:
	.ds 1
_g_DasDelay:
	.ds 1
_g_DasRate:
	.ds 1
_g_Song:
	.ds 1
_g_Hz50:
	.ds 1
_g_Paused:
	.ds 1
_g_WaveHold:
	.ds 1
_g_WaveNew:
	.ds 1
_g_SfxT:
	.ds 1
_g_Tick:
	.ds 1
_g_ClearN:
	.ds 1
_g_ClearT:
	.ds 1
_g_ClearY:
	.ds 4
_g_Lines:
	.ds 2
_g_Stat:
	.ds 14
_g_Score:
	.ds 4
_g_Hi:
	.ds 4
_g_Buf:
	.ds 32
_g_Scr:
	.ds 768
_g_EyeLast:
	.ds 1
_g_FlyT:
	.ds 1
_g_ShapeOff:
	.ds 128
_g_HoldLeft:
	.ds 1
_g_HoldRight:
	.ds 1
_g_HoldDown:
	.ds 1
_g_EdgeLeft:
	.ds 1
_g_EdgeRight:
	.ds 1
_g_EdgeDown:
	.ds 1
_g_EdgeRot:
	.ds 1
_g_EdgeRotL:
	.ds 1
_g_EdgeSpace:
	.ds 1
_g_EdgeJoy:
	.ds 1
_g_EdgeF1:
	.ds 1
_g_EdgeEsc:
	.ds 1
_g_EdgeM:
	.ds 1
_g_EdgeRet:
	.ds 1
_g_Edge1:
	.ds 1
_g_Edge2:
	.ds 1
_g_Edge3:
	.ds 1
_g_FlyP:
	.ds 144
_Input_Read_pLeft_10000_1078:
	.ds 1
_Input_Read_pRight_10000_1078:
	.ds 1
_Input_Read_pDown_10000_1078:
	.ds 1
_Input_Read_pUp_10000_1078:
	.ds 1
_Input_Read_pJoy_10000_1078:
	.ds 1
_Input_Read_pJoy2_10000_1078:
	.ds 1
_Input_Read_pGraph_10000_1078:
	.ds 1
_Input_Read_pSpace_10000_1078:
	.ds 1
_Input_Read_pF1_10000_1078:
	.ds 1
_Input_Read_pEsc_10000_1078:
	.ds 1
_Input_Read_pM_10000_1078:
	.ds 1
_Input_Read_pRet_10000_1078:
	.ds 1
_Input_Read_p1_10000_1078:
	.ds 1
_Input_Read_p2_10000_1078:
	.ds 1
_Input_Read_p3_10000_1078:
	.ds 1
_g_DropT:
	.ds 1
_g_DropRest:
	.ds 1
_g_DropOrd:
	.ds 18
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
_g_SongName:
	.ds 6
;--------------------------------------------------------
; absolute ram data
;--------------------------------------------------------
	.area _DABS (ABS)
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;./tetris1.c:575: static u16 NameAddr(u8 x, u8 y)
;	---------------------------------
; Function NameAddr
; ---------------------------------
_NameAddr:
	ld	c, a
;./tetris1.c:577: return (u16)(VRAM_NT + ((u16)y << 5) + x);
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x1800
	add	hl, de
	ld	b, #0x00
	add	hl, bc
	ex	de, hl
;./tetris1.c:578: }
	ret
_g_RDPRIM	=	0xf380
_g_WRPRIM	=	0xf385
_g_CLPRIM	=	0xf38c
_g_USRTAB	=	0xf39a
_g_CNSDFG	=	0xf3de
_g_RG0SAV	=	0xf3df
_g_RG1SAV	=	0xf3e0
_g_RG2SAV	=	0xf3e1
_g_RG3SAV	=	0xf3e2
_g_RG4SAV	=	0xf3e3
_g_RG5SAV	=	0xf3e4
_g_RG6SAV	=	0xf3e5
_g_RG7SAV	=	0xf3e6
_g_STATFL	=	0xf3e7
_g_TRGFLG	=	0xf3e8
_g_MAXUPD	=	0xf3ec
_g_MINUPD	=	0xf3ef
_g_QUEUES	=	0xf3f3
_g_FRCNEW	=	0xf3f5
_g_SCNCNT	=	0xf3f6
_g_REPCNT	=	0xf3f7
_g_CS120	=	0xf3fc
_g_CS240	=	0xf401
_g_LOW	=	0xf406
_g_HIGH	=	0xf408
_g_HEADER	=	0xf40a
_g_ASPCT1	=	0xf40b
_g_ASPCT2	=	0xf40d
_g_QUETAB	=	0xf959
_g_QUEBAK	=	0xf971
_g_VOICAQ	=	0xf975
_g_VOICBQ	=	0xf9f5
_g_VOICCQ	=	0xfa75
_g_RS2IQ	=	0xfaf5
_g_DPPAGE	=	0xfaf5
_g_ACPAGE	=	0xfaf6
_g_AVCSAV	=	0xfaf7
_g_EXBRSA	=	0xfaf8
_g_CHRCNT	=	0xfaf9
_g_ROMA	=	0xfafa
_g_MODE	=	0xfafc
_g_NORUSE	=	0xfafd
_g_XSAVE	=	0xfafe
_g_YSAVE	=	0xfb00
_g_RSTMP	=	0xfb03
_g_TOCNT	=	0xfb03
_g_RSFCB	=	0xfb04
_g_RSIQLN	=	0xfb06
_g_MEXBIh	=	0xfb07
_g_OLDSTT	=	0xfb0c
_g_OLDINT	=	0xfb0c
_g_DEVNUM	=	0xfb16
_g_DATCNT	=	0xfb17
_g_ERRORS	=	0xfb1a
_g_FLAGS	=	0xfb1b
_g_ESTBLS	=	0xfb1c
_g_COMMSK	=	0xfb1d
_g_LSTCOM	=	0xfb1e
_g_LSTMOD	=	0xfb1f
_g_PRSCNT	=	0xfb35
_g_SAVSP	=	0xfb36
_g_VOICEN	=	0xfb38
_g_SAVVOL	=	0xfb39
_g_MCLLEN	=	0xfb3b
_g_MCLPTR	=	0xfb3c
_g_QUEUEN	=	0xfb3e
_g_MUSICF	=	0xfb3f
_g_PLYCNT	=	0xfb40
_g_VCBA	=	0xfb41
_g_VCBB	=	0xfb66
_g_VCBC	=	0xfb8b
_g_ENSTOP	=	0xfbb0
_g_BASROM	=	0xfbb1
_g_LINTTB	=	0xfbb2
_g_FSTPOS	=	0xfbca
_g_CODSAV	=	0xfbcc
_g_FNKSWI	=	0xfbcd
_g_FNKFLG	=	0xfbce
_g_ONGSBF	=	0xfbd8
_g_CLIKFL	=	0xfbd9
_g_OLDKEY	=	0xfbda
_g_NEWKEY	=	0xfbe5
_g_KEYBUF	=	0xfbf0
_g_LINWRK	=	0xfc18
_g_PATWRK	=	0xfc40
_g_BOTTOM	=	0xfc48
_g_HIMEM	=	0xfc4a
_g_TRPTBL	=	0xfc4c
_g_RTYCNT	=	0xfc9a
_g_INTFLG	=	0xfc9b
_g_PADY	=	0xfc9c
_g_PADX	=	0xfc9d
_g_JIFFY	=	0xfc9e
_g_INTVAL	=	0xfca0
_g_INTCNT	=	0xfca2
_g_LOWLIM	=	0xfca4
_g_WINWID	=	0xfca5
_g_GRPHED	=	0xfca6
_g_ESCCNT	=	0xfca7
_g_INSFLG	=	0xfca8
_g_CSRSW	=	0xfca9
_g_CSTYLE	=	0xfcaa
_g_CAPST	=	0xfcab
_g_KANAST	=	0xfcac
_g_KANAMD	=	0xfcad
_g_FLBMEM	=	0xfcae
_g_SCRMOD	=	0xfcaf
_g_OLDSCR	=	0xfcb0
_g_CASPRV	=	0xfcb1
_g_BRDATR	=	0xfcb2
_g_GXPOS	=	0xfcb3
_g_GYPOS	=	0xfcb5
_g_DRWFLG	=	0xfcbb
_g_DRWSCL	=	0xfcbc
_g_DRWANG	=	0xfcbd
_g_MNROM	=	0xfcc1
_g_EXPTBL	=	0xfcc1
_g_SLTTBL	=	0xfcc5
_g_SLTATR	=	0xfcc9
_g_SLTWRK	=	0xfd09
_g_PROCNM	=	0xfd89
_g_RG08SAV	=	0xffe7
_g_RG09SAV	=	0xffe8
_g_RG10SAV	=	0xffe9
_g_RG11SAV	=	0xffea
_g_RG12SAV	=	0xffeb
_g_RG13SAV	=	0xffec
_g_RG14SAV	=	0xffed
_g_RG15SAV	=	0xffee
_g_RG16SAV	=	0xffef
_g_RG17SAV	=	0xfff0
_g_RG18SAV	=	0xfff1
_g_RG19SAV	=	0xfff2
_g_RG20SAV	=	0xfff3
_g_RG21SAV	=	0xfff4
_g_RG22SAV	=	0xfff5
_g_RG23SAV	=	0xfff6
_g_MINROM	=	0xfff7
_g_SVFFF8	=	0xfff8
_g_RG25SAV	=	0xfffa
_g_RG26SAV	=	0xfffb
_g_RG27SAV	=	0xfffc
_g_SVFFFD	=	0xfffd
_g_CGTABL	=	0x0004
_g_VDP_DR	=	0x0006
_g_VDP_DW	=	0x0007
_g_BASRVN	=	0x002b
_g_ROMVersion	=	0x002b
_g_MSXVER	=	0x002d
_g_MSXMID	=	0x002e
_g_CHAR_16	=	0x0034
_g_SUBRID	=	0x0000
_g_STRSRC	=	0x0002
_g_KANJTABLE	=	0xf30f
_g_DISKVE	=	0xf323
_g_BREAKV	=	0xf325
_g_RAMAD0	=	0xf341
_g_RAMAD1	=	0xf342
_g_RAMAD2	=	0xf343
_g_RAMAD3	=	0xf344
_g_MASTER	=	0xf348
_g_BDOS	=	0xf37d
_g_Font_MGL_Sys1:
	.db #0x88	; 136
	.db #0x88	; 136
	.db #0x21	; 33
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x48	; 72	'H'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x2c	; 44
	.db #0x7e	; 126
	.db #0x2c	; 44
	.db #0x2c	; 44
	.db #0x7e	; 126
	.db #0x2c	; 44
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x3e	; 62
	.db #0x58	; 88	'X'
	.db #0x3c	; 60
	.db #0x1a	; 26
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x62	; 98	'b'
	.db #0x64	; 100	'd'
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x26	; 38
	.db #0x46	; 70	'F'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x6c	; 108	'l'
	.db #0x38	; 56	'8'
	.db #0x6a	; 106	'j'
	.db #0x64	; 100	'd'
	.db #0x3a	; 58
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x18	; 24
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x7e	; 126
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x6e	; 110	'n'
	.db #0x76	; 118	'v'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x38	; 56	'8'
	.db #0x58	; 88	'X'
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x46	; 70	'F'
	.db #0x1c	; 28
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x46	; 70	'F'
	.db #0x1c	; 28
	.db #0x06	; 6
	.db #0x46	; 70	'F'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x06	; 6
	.db #0x46	; 70	'F'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x60	; 96
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x3e	; 62
	.db #0x06	; 6
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x0e	; 14
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x06	; 6
	.db #0x36	; 54	'6'
	.db #0x56	; 86	'V'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x60	; 96
	.db #0x7c	; 124
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x60	; 96
	.db #0x7c	; 124
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x60	; 96
	.db #0x6e	; 110	'n'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x58	; 88	'X'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x6c	; 108	'l'
	.db #0x78	; 120	'x'
	.db #0x78	; 120	'x'
	.db #0x6c	; 108	'l'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x42	; 66	'B'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x66	; 102	'f'
	.db #0x76	; 118	'v'
	.db #0x6e	; 110	'n'
	.db #0x66	; 102	'f'
	.db #0x62	; 98	'b'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x68	; 104	'h'
	.db #0x36	; 54	'6'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x60	; 96
	.db #0x3c	; 60
	.db #0x06	; 6
	.db #0x46	; 70	'F'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x42	; 66	'B'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x76	; 118	'v'
	.db #0x1c	; 28
	.db #0x38	; 56	'8'
	.db #0x6e	; 110	'n'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x06	; 6
	.db #0x1c	; 28
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x00	; 0
_g_PatBrick:
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0x00	; 0
_g_PatFull:
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
_g_PatWell:
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_PatBox:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_BrickCol:
	.db #0x0f	; 15
	.db #0x07	; 7
	.db #0x05	; 5
	.db #0x0f	; 15
	.db #0x0b	; 11
	.db #0x0a	; 10
	.db #0x0f	; 15
	.db #0x0d	; 13
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x02	; 2
	.db #0x0c	; 12
	.db #0x09	; 9
	.db #0x08	; 8
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0x05	; 5
	.db #0x04	; 4
	.db #0x0b	; 11
	.db #0x0a	; 10
	.db #0x06	; 6
	.db #0x0f	; 15
	.db #0x0e	; 14
	.db #0x01	; 1
_g_FontCol:
	.db #0x0f	; 15
	.db #0x0e	; 14
	.db #0x07	; 7
	.db #0x05	; 5
	.db #0x0b	; 11
	.db #0x0a	; 10
_g_Fly:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x09	; 9
	.db #0x0b	; 11
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x13	; 19
	.db #0x0d	; 13
	.db #0x03	; 3
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x01	; 1
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0c	; 12
	.db #0x0a	; 10
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x08	; 8
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x12	; 18
	.db #0x09	; 9
	.db #0x01	; 1
	.db #0x05	; 5
	.db #0x01	; 1
	.db #0x05	; 5
	.db #0x08	; 8
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x0e	; 14
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x0a	; 10
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x0b	; 11
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x12	; 18
	.db #0x09	; 9
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0e	; 14
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0b	; 11
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x01	; 1
	.db #0x11	; 17
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x0d	; 13
	.db #0x0d	; 13
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x11	; 17
	.db #0x04	; 4
	.db #0x01	; 1
	.db #0x0c	; 12
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x14	; 20
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x14	; 20
	.db #0x0b	; 11
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x15	; 21
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x11	; 17
	.db #0x0d	; 13
	.db #0x01	; 1
	.db #0x05	; 5
	.db #0x02	; 2
	.db #0x05	; 5
	.db #0x15	; 21
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x10	; 16
	.db #0x0a	; 10
	.db #0x02	; 2
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x05	; 5
	.db #0x19	; 25
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0e	; 14
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x02	; 2
	.db #0x05	; 5
	.db #0x19	; 25
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x12	; 18
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x19	; 25
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x0b	; 11
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0b	; 11
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x09	; 9
	.db #0x00	; 0
_g_Ease:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x0a	; 10
	.db #0x0c	; 12
	.db #0x0d	; 13
	.db #0x0f	; 15
	.db #0x10	; 16
	.db #0x11	; 17
	.db #0x13	; 19
	.db #0x14	; 20
	.db #0x16	; 22
	.db #0x17	; 23
	.db #0x19	; 25
	.db #0x1a	; 26
	.db #0x1b	; 27
	.db #0x1c	; 28
	.db #0x1d	; 29
	.db #0x1e	; 30
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
_g_Shape:
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
_g_Grav60:
	.db #0x30	; 48	'0'
	.db #0x2b	; 43
	.db #0x26	; 38
	.db #0x21	; 33
	.db #0x1c	; 28
	.db #0x17	; 23
	.db #0x12	; 18
	.db #0x0d	; 13
	.db #0x08	; 8
	.db #0x06	; 6
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
_g_Pts:
	.dw #0x0000
	.dw #0x0028
	.dw #0x0064
	.dw #0x012c
	.dw #0x04b0
_g_Pow10:
	.byte #0x80, #0x96, #0x98, #0x00	; 10000000
	.byte #0x40, #0x42, #0x0f, #0x00	; 1000000
	.byte #0xa0, #0x86, #0x01, #0x00	; 100000
	.byte #0x10, #0x27, #0x00, #0x00	; 10000
	.byte #0xe8, #0x03, #0x00, #0x00	; 1000
	.byte #0x64, #0x00, #0x00, #0x00	; 100
	.byte #0x0a, #0x00, #0x00, #0x00	; 10
	.byte #0x01, #0x00, #0x00, #0x00	; 1
;./tetris1.c:581: static void Put(u8 x, u8 y, u8 tile)
;	---------------------------------
; Function Put
; ---------------------------------
_Put:
;./tetris1.c:583: VDP_Poke_16K(tile, NameAddr(x, y));
	call	_NameAddr
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	call	_VDP_Poke_16K
;./tetris1.c:584: }
	pop	hl
	inc	sp
	jp	(hl)
;./tetris1.c:587: static void Fill(u8 x, u8 y, u8 w, u8 h, u8 tile)
;	---------------------------------
; Function Fill
; ---------------------------------
_Fill:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
	ld	-1 (ix), a
	ld	b, l
;./tetris1.c:589: while (h--)
	ld	c, 5 (ix)
00101$:
	ld	a, c
	dec	c
	or	a, a
	jr	z, 00104$
;./tetris1.c:591: VDP_FillVRAM_16K(tile, NameAddr(x, y), w);
	ld	e, 4 (ix)
	ld	d, #0x00
	push	bc
	push	de
	ld	l, b
	ld	a, -1 (ix)
	call	_NameAddr
	ex	de, hl
	pop	de
	ex	de, hl
	push	hl
	ld	a, 6 (ix)
	call	_VDP_FillVRAM_16K
	pop	bc
;./tetris1.c:592: y++;
	inc	b
	jp	00101$
00104$:
;./tetris1.c:594: }
	inc	sp
	pop	ix
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;./tetris1.c:597: static void Cls(void)
;	---------------------------------
; Function Cls
; ---------------------------------
_Cls:
;./tetris1.c:599: VDP_FillVRAM_16K(T_BLANK, VRAM_NT, 32 * 24);
	ld	hl, #0x0300
	push	hl
	ld	de, #0x1800
	ld	a, #0x20
	call	_VDP_FillVRAM_16K
;./tetris1.c:600: }
	ret
;./tetris1.c:603: static u8 Len(const c8* s)
;	---------------------------------
; Function Len
; ---------------------------------
_Len:
	ex	de, hl
;./tetris1.c:607: while (s[n])
	ld	c, #0x00
00101$:
	ld	l, c
	ld	h, #0x00
	add	hl, de
	ld	a, (hl)
	or	a, a
	jr	z, 00103$
;./tetris1.c:608: n++;
	inc	c
	jp	00101$
00103$:
;./tetris1.c:609: return n;
	ld	a, c
;./tetris1.c:610: }
	ret
;./tetris1.c:614: static void Text(u8 x, u8 y, const c8* s, u8 font)
;	---------------------------------
; Function Text
; ---------------------------------
_Text:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	ld	c, a
	ld	-2 (ix), l
;./tetris1.c:618: while (*s)
	ld	e, 4 (ix)
	ld	d, 5 (ix)
	ld	-1 (ix), #0x00
00101$:
	ld	a, (de)
	ld	b, a
	or	a, a
	jr	z, 00103$
;./tetris1.c:620: u8 c = (u8)*s++;
	inc	de
;./tetris1.c:621: g_Buf[n++] = (c > ' ') ? (u8)(c + font) : T_BLANK;
	ld	a, #<(_g_Buf)
	add	a, -1 (ix)
	ld	l, a
	ld	a, #>(_g_Buf)
	adc	a, #0x00
	ld	h, a
	inc	-1 (ix)
	ld	a, #0x20
	sub	a, b
	jr	nc, 00108$
	ld	a, b
	add	a, 6 (ix)
	ld	b, a
	jp	00109$
00108$:
	ld	b, #0x20
00109$:
	ld	(hl), b
	jp	00101$
00103$:
;./tetris1.c:623: if (n)
	ld	a, -1 (ix)
	or	a, a
	jr	z, 00106$
;./tetris1.c:624: VDP_WriteVRAM_16K(g_Buf, NameAddr(x, y), n);
	ld	e, -1 (ix)
	ld	d, #0x00
	push	de
	ld	l, -2 (ix)
	ld	a, c
	call	_NameAddr
	ex	de, hl
	pop	de
	ex	de, hl
	push	hl
	ld	hl, #_g_Buf
	call	_VDP_WriteVRAM_16K
00106$:
;./tetris1.c:625: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;./tetris1.c:628: static void TextC(u8 x0, u8 w, u8 y, const c8* s, u8 font)
;	---------------------------------
; Function TextC
; ---------------------------------
_TextC:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	c, a
;./tetris1.c:630: Text((u8)(x0 + (w - Len(s)) / 2), y, s, font);
	ld	h, #0x00
	push	hl
	push	bc
	ld	l, 5 (ix)
	ld	h, 6 (ix)
	call	_Len
	pop	bc
	pop	hl
	ld	e, a
	ld	d, #0x00
	cp	a, a
	sbc	hl, de
	ld	e, l
	ld	d, h
	bit	7, h
	jr	z, 00103$
	ex	de, hl
	inc	de
00103$:
	ld	a, e
	sra	d
	rr	a
	add	a, c
	ld	h, 7 (ix)
	push	hl
	inc	sp
	ld	l, 5 (ix)
	ld	h, 6 (ix)
	push	hl
	ld	l, 4 (ix)
	call	_Text
;./tetris1.c:631: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	jp	(hl)
;./tetris1.c:634: static void Num(u8 x, u8 y, u32 v, u8 cols)
;	---------------------------------
; Function Num
; ---------------------------------
_Num:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	iy, #-12
	add	iy, sp
	ld	sp, iy
	ld	-3 (ix), a
	ld	-4 (ix), l
;./tetris1.c:636: u8 i, n = 0, lead = TRUE;
	ld	-8 (ix), #0x01
;./tetris1.c:638: for (i = 0; i < 8; i++)
	ld	-2 (ix), #0x00
	ld	-1 (ix), #0x00
;./tetris1.c:642: while (v >= g_Pow10[i])
00124$:
	ld	-6 (ix), #0x00
00101$:
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	ld	de, #_g_Pow10
	add	hl, de
	ex	de, hl
	ld	hl, #0
	add	hl, sp
	ex	de, hl
	ld	bc, #0x0004
	ldir
	ld	a, 4 (ix)
	sub	a, -12 (ix)
	ld	a, 5 (ix)
	sbc	a, -11 (ix)
	ld	a, 6 (ix)
	sbc	a, -10 (ix)
	ld	a, 7 (ix)
	sbc	a, -9 (ix)
	jr	c, 00130$
;./tetris1.c:644: v -= g_Pow10[i];
	ld	a, 4 (ix)
	sub	a, -12 (ix)
	ld	4 (ix), a
	ld	a, 5 (ix)
	sbc	a, -11 (ix)
	ld	5 (ix), a
	ld	a, 6 (ix)
	sbc	a, -10 (ix)
	ld	6 (ix), a
	ld	a, 7 (ix)
	sbc	a, -9 (ix)
	ld	7 (ix), a
;./tetris1.c:645: d++;
	inc	-6 (ix)
	jp	00101$
00130$:
;./tetris1.c:647: if (d || !lead || (i == 7))
	ld	a, -6 (ix)
	ld	-5 (ix), a
	or	a, a
	jr	nz, 00104$
	ld	a, -8 (ix)
	or	a, a
	jr	z, 00104$
	ld	a, -1 (ix)
	sub	a, #0x07
	jr	nz, 00113$
00104$:
;./tetris1.c:649: lead = FALSE;
	ld	-8 (ix), #0x00
;./tetris1.c:650: g_Buf[n++] = (u8)('0' + d);
	ld	a, #<(_g_Buf)
	add	a, -2 (ix)
	ld	-7 (ix), a
	ld	a, #>(_g_Buf)
	adc	a, #0x00
	ld	-6 (ix), a
	inc	-2 (ix)
	ld	a, -5 (ix)
	add	a, #0x30
	ld	-5 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), a
00113$:
;./tetris1.c:638: for (i = 0; i < 8; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x08
	jp	c, 00124$
;./tetris1.c:653: while (n < cols)
	ld	a, -2 (ix)
	ld	-1 (ix), a
00109$:
	ld	a, -1 (ix)
	sub	a, 8 (ix)
	jr	nc, 00111$
;./tetris1.c:654: g_Buf[n++] = T_BLANK;
	ld	a, #<(_g_Buf)
	add	a, -1 (ix)
	ld	-6 (ix), a
	ld	a, #>(_g_Buf)
	adc	a, #0x00
	ld	-5 (ix), a
	inc	-1 (ix)
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), #0x20
	jp	00109$
00111$:
;./tetris1.c:655: VDP_WriteVRAM_16K(g_Buf, NameAddr(x, y), n);
	ld	c, -1 (ix)
	ld	b, #0x00
	push	bc
	ld	l, -4 (ix)
	ld	a, -3 (ix)
	call	_NameAddr
	ld	hl, #_g_Buf
	call	_VDP_WriteVRAM_16K
;./tetris1.c:656: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	af
	pop	af
	inc	sp
	jp	(hl)
;./tetris1.c:664: static void Tile_Load(u8 idx, const u8* pat, const u8* col)
;	---------------------------------
; Function Tile_Load
; ---------------------------------
_Tile_Load:
	ld	b, a
;./tetris1.c:666: VDP_LoadPattern_GM2(pat, 1, idx);
	push	bc
	ld	c, #0x01
	push	bc
	ex	de, hl
	call	_VDP_LoadPattern_GM2
	pop	bc
;./tetris1.c:667: VDP_LoadColor_GM2(col, 1, idx);
	ld	c, #0x01
	push	bc
	ld	hl, #4
	add	hl, sp
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
	call	_VDP_LoadColor_GM2
;./tetris1.c:668: }
	pop	hl
	pop	af
	jp	(hl)
;./tetris1.c:672: static void Tile_Color(u8 idx, u8 c)
;	---------------------------------
; Function Tile_Color
; ---------------------------------
_Tile_Color:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	iy, #-8
	add	iy, sp
	ld	sp, iy
	ld	b, a
;./tetris1.c:677: for (j = 0; j < 8; j++)
	ld	a, l
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, #0x01
	ld	c, a
	ld	e, #0x00
00102$:
;./tetris1.c:678: col[j] = (u8)((c << 4) | C_PAGE);
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	(hl), c
;./tetris1.c:677: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00102$
;./tetris1.c:679: VDP_LoadColor_GM2(col, 1, idx);
	ld	c, #0x01
	push	bc
	ld	hl, #2
	add	hl, sp
	call	_VDP_LoadColor_GM2
;./tetris1.c:680: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:684: static void Icon_Make(u8 k)
;	---------------------------------
; Function Icon_Make
; ---------------------------------
_Icon_Make:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-48
	add	hl, sp
	ld	sp, hl
	ld	-3 (ix), a
;./tetris1.c:687: const u8* s = g_Shape[k][0];
	ld	bc, #_g_Shape+0
	ld	l, -3 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	-16 (ix), l
	ld	-15 (ix), h
;./tetris1.c:688: const u8* c = g_BrickCol[k];
	ld	c, -3 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	a, #<(_g_BrickCol)
	add	a, -5 (ix)
	ld	-2 (ix), a
	ld	a, #>(_g_BrickCol)
	adc	a, -4 (ix)
	ld	-1 (ix), a
	ld	a, -2 (ix)
	ld	-14 (ix), a
	ld	a, -1 (ix)
	ld	-13 (ix), a
;./tetris1.c:689: u8 i, minx = 3, maxx = 0, miny = 3, maxy = 0, x0, y0;
	ld	-12 (ix), #0x03
	ld	-9 (ix), #0x00
	ld	-11 (ix), #0x03
	ld	-2 (ix), #0x00
;./tetris1.c:691: for (i = 0; i < 16; i++)
	ld	a, -14 (ix)
	ld	-8 (ix), a
	ld	a, -13 (ix)
	ld	-7 (ix), a
	ld	-1 (ix), #0x00
00113$:
;./tetris1.c:693: pat[i] = 0;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	(hl), #0x00
;./tetris1.c:694: col[i] = (u8)((c[1] << 4) | C_PAGE);
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #16
	add	hl, sp
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	-4 (ix), a
	set	0, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
;./tetris1.c:691: for (i = 0; i < 16; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x10
	jr	c, 00113$
;./tetris1.c:696: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00115$:
;./tetris1.c:698: u8 x = s[i * 2], y = s[i * 2 + 1];
	ld	a, -1 (ix)
	ld	-5 (ix), a
	ld	-4 (ix), #0x00
	sla	-5 (ix)
	rl	-4 (ix)
	ld	e, -5 (ix)
	ld	d, #0x00
	ld	l, -16 (ix)
	ld	h, -15 (ix)
	add	hl, de
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	a, (hl)
	ld	-8 (ix), a
	ld	l, -5 (ix)
	ld	h, #0x00
	inc	hl
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	e, -16 (ix)
	ld	d, -15 (ix)
	ld	l, -7 (ix)
	ld	h, #0x00
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	c, (hl)
;./tetris1.c:700: if (x < minx) minx = x;
	ld	a, -8 (ix)
	sub	a, -12 (ix)
	jr	nc, 00103$
	ld	a, -8 (ix)
	ld	-12 (ix), a
00103$:
;./tetris1.c:701: if (x > maxx) maxx = x;
	ld	a, -9 (ix)
	sub	a, -8 (ix)
	jr	nc, 00105$
	ld	a, -8 (ix)
	ld	-9 (ix), a
00105$:
;./tetris1.c:702: if (y < miny) miny = y;
	ld	a, c
	sub	a, -11 (ix)
	jr	nc, 00107$
	ld	-11 (ix), c
00107$:
;./tetris1.c:703: if (y > maxy) maxy = y;
	ld	a, -2 (ix)
	sub	a, c
	jr	nc, 00116$
	ld	-2 (ix), c
00116$:
;./tetris1.c:696: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jp	c, 00115$
;./tetris1.c:705: x0 = (u8)((16 - (maxx - minx + 1) * 4) / 2);
	ld	l, -9 (ix)
	ld	h, #0x00
	ld	c, -12 (ix)
	ld	b, #0x00
	cp	a, a
	sbc	hl, bc
	inc	hl
	add	hl, hl
	add	hl, hl
	ld	a, #0x10
	sub	a, l
	ld	l, a
	sbc	a, a
	sub	a, h
	ld	h, a
	ld	e, l
	ld	d, h
	bit	7, h
	jr	z, 00123$
	ex	de, hl
	inc	de
00123$:
	sra	d
	rr	e
	ld	-10 (ix), e
;./tetris1.c:706: y0 = (u8)((8 - (maxy - miny + 1) * 4) / 2);
	ld	l, -2 (ix)
	ld	h, #0x00
	ld	c, -11 (ix)
	ld	b, #0x00
	cp	a, a
	sbc	hl, bc
	inc	hl
	add	hl, hl
	add	hl, hl
	ld	a, #0x08
	sub	a, l
	ld	l, a
	sbc	a, a
	sub	a, h
	ld	h, a
	ld	e, l
	ld	d, h
	bit	7, h
	jr	z, 00124$
	ex	de, hl
	inc	de
00124$:
	sra	d
	rr	e
	ld	-9 (ix), e
;./tetris1.c:707: for (i = 0; i < 4; i++)
	ld	-2 (ix), #0x00
00119$:
;./tetris1.c:709: u8 px = (u8)(x0 + (s[i * 2] - minx) * 4);
	ld	a, -2 (ix)
	ld	-5 (ix), a
	ld	-4 (ix), #0x00
	sla	-5 (ix)
	rl	-4 (ix)
	ld	e, -5 (ix)
	ld	d, #0x00
	ld	l, -16 (ix)
	ld	h, -15 (ix)
	add	hl, de
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	a, (hl)
	sub	a, -12 (ix)
	add	a, a
	add	a, a
	ld	-6 (ix), a
	ld	a, -10 (ix)
	ld	-1 (ix), a
	add	a, -6 (ix)
	ld	-1 (ix), a
;./tetris1.c:710: u8 py = (u8)(y0 + (s[i * 2 + 1] - miny) * 4);
	ld	l, -5 (ix)
	ld	h, #0x00
	inc	hl
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	e, -7 (ix)
	ld	d, #0x00
	ld	l, -16 (ix)
	ld	h, -15 (ix)
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	a, (hl)
	ld	-4 (ix), a
	sub	a, -11 (ix)
	ld	-4 (ix), a
	add	a, a
	add	a, a
	ld	-6 (ix), a
	ld	a, -9 (ix)
	ld	-4 (ix), a
	add	a, -6 (ix)
	ld	-4 (ix), a
	ld	-8 (ix), a
;./tetris1.c:713: u16 bits = (u16)(0xE000 >> px);
	ld	b, -1 (ix)
	ld	-5 (ix), #0x00
	ld	-4 (ix), #0xe0
	inc	b
	jp	00244$
00243$:
	srl	-4 (ix)
	rr	-5 (ix)
00244$:
	djnz	00243$
	ld	a, -5 (ix)
	ld	-7 (ix), a
	ld	a, -4 (ix)
;./tetris1.c:716: for (r = 0; r < 3; r++)
	ld	-6 (ix), a
	ld	-5 (ix), a
	ld	-1 (ix), #0x00
00117$:
;./tetris1.c:718: pat[py + r] |= (u8)(bits >> 8);
	ld	a, -8 (ix)
	add	a, -1 (ix)
	ld	e, a
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	a, (hl)
	or	a, -5 (ix)
	ld	(hl), a
;./tetris1.c:719: pat[8 + py + r] |= (u8)bits;
	ld	a, -8 (ix)
	add	a, #0x08
	ld	-4 (ix), a
	ld	a, -1 (ix)
	add	a, -4 (ix)
	ld	c, a
	rlca
	sbc	a, a
	ld	b, a
	ld	hl, #0
	add	hl, sp
	add	hl, bc
	ld	a, (hl)
	ld	c, -7 (ix)
	or	a, c
	ld	(hl), a
;./tetris1.c:716: for (r = 0; r < 3; r++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x03
	jr	c, 00117$
;./tetris1.c:721: col[py] = (u8)((c[0] << 4) | C_PAGE);
	ld	e, -8 (ix)
	ld	d, #0x00
	ld	hl, #16
	add	hl, sp
	add	hl, de
	ex	de, hl
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	a, (hl)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, #0x01
	ld	c, a
	ld	(de), a
;./tetris1.c:722: col[8 + py] = col[py];
	ld	a, -4 (ix)
	ld	e, a
	rlca
	sbc	a, a
	ld	d, a
	ld	hl, #16
	add	hl, sp
	add	hl, de
	ld	(hl), c
;./tetris1.c:707: for (i = 0; i < 4; i++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x04
	jp	c, 00119$
;./tetris1.c:724: Tile_Load((u8)(T_ICON + k * 2), pat, col);
	ld	a, -3 (ix)
	add	a, a
	ld	c, a
	add	a, #0xe0
	push	bc
	ld	hl, #18
	add	hl, sp
	push	hl
	ld	hl, #4
	add	hl, sp
	ex	de, hl
	call	_Tile_Load
	pop	bc
;./tetris1.c:725: Tile_Load((u8)(T_ICON + k * 2 + 1), pat + 8, col + 8);
	ld	hl, #8
	add	hl, sp
	ex	de, hl
	ld	a, c
	add	a, #0xe1
	ld	hl, #24
	add	hl, sp
	push	hl
	call	_Tile_Load
;./tetris1.c:726: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:729: static void Brick_Load(u8 idx, u8 light, u8 base, u8 dark)
;	---------------------------------
; Function Brick_Load
; ---------------------------------
_Brick_Load:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	iy, #-8
	add	iy, sp
	ld	sp, iy
	ld	c, a
;./tetris1.c:734: col[0] = (u8)((light << 4) | dark);
	ld	a, l
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, 5 (ix)
	ld	-8 (ix), a
;./tetris1.c:735: for (j = 1; j < 7; j++)
	ld	a, 4 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, 5 (ix)
	ld	d, a
	ld	e, #0x01
00102$:
;./tetris1.c:736: col[j] = (u8)((base << 4) | dark);
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	(hl), d
;./tetris1.c:735: for (j = 1; j < 7; j++)
	inc	e
	ld	a, e
	sub	a, #0x07
	jr	c, 00102$
;./tetris1.c:737: col[7] = (u8)((dark << 4) | dark);
	ld	a, 5 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, 5 (ix)
	ld	-1 (ix), a
;./tetris1.c:738: Tile_Load(idx, g_PatBrick, col);
	ld	hl, #0
	add	hl, sp
	push	hl
	ld	de, #_g_PatBrick
	ld	a, c
	call	_Tile_Load
;./tetris1.c:739: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	af
	jp	(hl)
;./tetris1.c:742: static void Gfx_Init(void)
;	---------------------------------
; Function Gfx_Init
; ---------------------------------
_Gfx_Init:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-18
	add	hl, sp
	ld	sp, hl
;./tetris1.c:748: for (i = 0; i < 8; i++)
	ld	-1 (ix), #0x00
00118$:
;./tetris1.c:750: const u8* c = g_BrickCol[i];
	ld	c, -1 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	de, #_g_BrickCol
	add	hl, de
	ex	de, hl
;./tetris1.c:752: col[0] = (u8)((c[0] << 4) | c[2]);
	ld	hl, #0
	add	hl, sp
	ld	c, l
	ld	b, h
	ld	a, (de)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	-2 (ix), a
	ld	l, e
	ld	h, d
	inc	hl
	inc	hl
	ld	a, (hl)
	or	a, -2 (ix)
	ld	(bc), a
;./tetris1.c:753: for (j = 1; j < 7; j++)
	ld	-7 (ix), e
	ld	-6 (ix), d
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	e, #0x01
00116$:
;./tetris1.c:754: col[j] = (u8)((c[1] << 4) | c[2]);
	ld	a, c
	add	a, e
	ld	-3 (ix), a
	ld	a, b
	adc	a, #0x00
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	inc	hl
	ld	a, (hl)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	or	a, (hl)
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), a
;./tetris1.c:753: for (j = 1; j < 7; j++)
	inc	e
	ld	a, e
	sub	a, #0x07
	jr	c, 00116$
;./tetris1.c:755: col[7] = (u8)((c[2] << 4) | c[2]);
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	e, (hl)
	ld	a, e
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, e
	ld	-11 (ix), a
;./tetris1.c:756: Tile_Load((u8)(i + 1), g_PatBrick, col);
	ld	l, c
	ld	h, b
	ld	de, #_g_PatBrick
	ld	a, -1 (ix)
	inc	a
	push	bc
	push	hl
	call	_Tile_Load
	pop	bc
;./tetris1.c:748: for (i = 0; i < 8; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x08
	jp	c, 00118$
;./tetris1.c:760: Brick_Load(C1_NAVY + 1, C_LBLUE, C_DBLUE, C_BLACK);
	push	bc
	ld	hl, #0x104
	push	hl
	ld	l, #0x05
	ld	a, #0x11
	call	_Brick_Load
;./tetris1.c:761: Brick_Load(C1_LIGHT + 1, C_WHITE, C_WHITE, C_GRAY);
	ld	hl, #0xe0f
	push	hl
	ld	l, #0x0f
	ld	a, #0x12
	call	_Brick_Load
	pop	bc
;./tetris1.c:764: for (j = 0; j < 8; j++)
	ld	e, #0x00
00120$:
;./tetris1.c:765: col[j] = (u8)((C_DRED << 4) | C_PAGE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x61
;./tetris1.c:764: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00120$
;./tetris1.c:766: Tile_Load(T_EYE, g_PatBrick, col);
	ld	e, c
	ld	d, b
	push	bc
	push	de
	ld	de, #_g_PatBrick
	ld	a, #0x13
	call	_Tile_Load
	pop	bc
;./tetris1.c:770: for (j = 0; j < 8; j++)
	ld	e, #0x00
00122$:
;./tetris1.c:771: col[j] = (j == 7) ? (u8)((C_GRAY << 4) | C_GRAY) : (u8)((C_WHITE << 4) | C_WHITE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	a, e
	sub	a, #0x07
	ld	a, #0xee
	jr	z, 00149$
	ld	a, #0xff
00149$:
	ld	(hl), a
;./tetris1.c:770: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00122$
;./tetris1.c:772: Tile_Load(T_FLASH, g_PatFull, col);
	ld	e, c
	ld	d, b
	push	bc
	push	de
	ld	de, #_g_PatFull
	ld	a, #0x09
	call	_Tile_Load
	pop	bc
;./tetris1.c:775: for (j = 0; j < 8; j++)
	ld	e, #0x00
00124$:
;./tetris1.c:776: col[j] = (u8)((C_LBLUE << 4) | C_PAGE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x51
;./tetris1.c:775: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00124$
;./tetris1.c:777: for (i = 0; i < 6; i++)
	ld	l, #0x00
00126$:
;./tetris1.c:778: Tile_Load((u8)(T_BOX_TL + i), g_PatBox[i], col);
	push	bc
	pop	iy
	ld	e, l
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	ld	a, #<(_g_PatBox)
	add	a, e
	ld	e, a
	ld	a, #>(_g_PatBox)
	adc	a, d
	ld	d, a
	ld	a, l
	add	a, #0x0a
	push	hl
	push	bc
	push	iy
	call	_Tile_Load
	pop	bc
	pop	hl
;./tetris1.c:777: for (i = 0; i < 6; i++)
	inc	l
	ld	a, l
	sub	a, #0x06
	jr	c, 00126$
;./tetris1.c:781: for (j = 0; j < 8; j++)
	ld	e, #0x00
00128$:
;./tetris1.c:782: col[j] = (u8)((C_DBLUE << 4) | C_BLACK);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x41
;./tetris1.c:781: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00128$
;./tetris1.c:783: Tile_Load(T_WELL, g_PatWell, col);
	ld	e, c
	ld	d, b
	push	bc
	push	de
	ld	de, #_g_PatWell
	ld	a, #0x10
	call	_Tile_Load
	pop	bc
;./tetris1.c:786: for (j = 0; j < 8; j++)
	ld	e, #0x00
00130$:
;./tetris1.c:787: col[j] = (u8)((C_PAGE << 4) | C_PAGE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x11
;./tetris1.c:786: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00130$
;./tetris1.c:788: VDP_LoadColor_GM2(col, 1, T_BLANK);
	ld	l, c
	ld	h, b
	push	bc
	ld	de, #0x2001
	push	de
	call	_VDP_LoadColor_GM2
	pop	bc
;./tetris1.c:791: for (i = 0; i < 3; i++)
	ld	e, #0x00
00136$:
;./tetris1.c:793: u8 base = (u8)(FONT_FIRST + i * 0x40);
	ld	a, e
	rrca
	rrca
	and	a, #0xc0
	add	a, #0x21
	ld	-4 (ix), a
;./tetris1.c:795: VDP_LoadPattern_GM2(g_Font_MGL_Sys1 + 4, FONT_COUNT, base);
	push	bc
	push	de
	ld	h, -4 (ix)
	ld	l, #0x3f
	push	hl
	ld	hl, #(_g_Font_MGL_Sys1 + 4)
	call	_VDP_LoadPattern_GM2
	pop	de
	pop	bc
;./tetris1.c:796: for (j = 0; j < 8; j++)
	ld	-1 (ix), #0x00
00132$:
;./tetris1.c:797: col[j] = (u8)((g_FontCol[i][(j < 5) ? 0 : 1] << 4) | C_PAGE);
	ld	a, -1 (ix)
	add	a, c
	ld	-3 (ix), a
	ld	a, #0x00
	adc	a, b
	ld	-2 (ix), a
	ld	a, e
	ld	d, #0x00
	add	a, a
	rl	d
	add	a, #<(_g_FontCol)
	ld	l, a
	ld	a, d
	adc	a, #>(_g_FontCol)
	ld	h, a
	ld	a, -1 (ix)
	sub	a, #0x05
	jr	nc, 00150$
	xor	a, a
	jp	00151$
00150$:
	ld	a, #0x01
00151$:
	add	a, l
	ld	l, a
	ld	a, #0x00
	adc	a, h
	ld	h, a
	ld	a, (hl)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	set	0, a
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), a
;./tetris1.c:796: for (j = 0; j < 8; j++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x08
	jr	c, 00132$
;./tetris1.c:798: for (j = 0; j < FONT_COUNT; j++)
	ld	d, #0x00
00134$:
;./tetris1.c:799: VDP_LoadColor_GM2(col, 1, (u8)(base + j));
	ld	a, -4 (ix)
	add	a, d
	ld	l, c
	ld	h, b
	push	bc
	push	de
	ld	d, a
	ld	e, #0x01
	push	de
	call	_VDP_LoadColor_GM2
	pop	de
	pop	bc
;./tetris1.c:798: for (j = 0; j < FONT_COUNT; j++)
	inc	d
	ld	a, d
	sub	a, #0x3f
	jr	c, 00134$
;./tetris1.c:791: for (i = 0; i < 3; i++)
	inc	e
	ld	a, e
	sub	a, #0x03
	jp	c, 00136$
;./tetris1.c:803: for (i = 0; i < 7; i++)
	ld	c, #0x00
00138$:
;./tetris1.c:804: Icon_Make(i);
	push	bc
	ld	a, c
	call	_Icon_Make
	pop	bc
;./tetris1.c:803: for (i = 0; i < 7; i++)
	inc	c
	ld	a, c
	sub	a, #0x07
	jr	c, 00138$
;./tetris1.c:809: Mem_Set(0, g_ShapeOff[FLY_DOT], sizeof(g_ShapeOff[FLY_DOT]));
	ld	hl, #(_g_ShapeOff + 112)
	ld	b, #0x08
00418$:
	ld	(hl), #0x00
	inc	hl
	ld	(hl), #0x00
	inc	hl
	djnz	00418$
;./tetris1.c:810: for (i = 0; i < 7; i++)
	ld	c, #0x00
;./tetris1.c:812: for (j = 0; j < 4; j++)
00211$:
	ld	e, #0x00
00142$:
;./tetris1.c:814: const u8* s = g_Shape[i][j];
	ld	-10 (ix), c
	ld	-9 (ix), #0x00
	ld	l, -10 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, #<(_g_Shape)
	add	a, l
	ld	l, a
	ld	a, #>(_g_Shape)
	adc	a, h
	ld	h, a
	ld	a, e
	add	a, a
	add	a, a
	add	a, a
	add	a, l
	ld	b, a
	ld	a, #0x00
	adc	a, h
	ld	-8 (ix), b
	ld	-7 (ix), a
;./tetris1.c:817: for (b = 0; b < 4; b++)
	ld	a, e
	add	a, a
	add	a, a
	ld	-6 (ix), a
	ld	b, #0x00
00140$:
;./tetris1.c:818: g_ShapeOff[i][j][b] = (u8)((s[b * 2 + 1] << 5) + s[b * 2]);
	ld	l, -10 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_g_ShapeOff)
	ld	d, a
	ld	a, h
	adc	a, #>(_g_ShapeOff)
	ld	l, a
	ld	a, d
	add	a, -6 (ix)
	ld	d, a
	jr	nc, 00420$
	inc	l
00420$:
	ld	a, d
	add	a, b
	ld	-5 (ix), a
	ld	a, l
	adc	a, #0x00
	ld	-4 (ix), a
	ld	d, b
	xor	a, a
	sla	d
	adc	a, a
	ld	-3 (ix), d
	ld	-2 (ix), a
	ld	l, -3 (ix)
	ld	h, #0x00
	inc	hl
	ld	a, l
	add	a, -8 (ix)
	ld	l, a
	ld	a, h
	adc	a, -7 (ix)
	ld	h, a
	ld	a, (hl)
	rrca
	rrca
	rrca
	and	a, #0xe0
	ld	-1 (ix), a
	ld	a, -3 (ix)
	add	a, -8 (ix)
	ld	l, a
	ld	a, #0x00
	adc	a, -7 (ix)
	ld	h, a
	ld	a, (hl)
	add	a, -1 (ix)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), a
;./tetris1.c:817: for (b = 0; b < 4; b++)
	inc	b
	ld	a, b
	sub	a, #0x04
	jr	c, 00140$
;./tetris1.c:812: for (j = 0; j < 4; j++)
	inc	e
	ld	a, e
	sub	a, #0x04
	jp	c, 00142$
;./tetris1.c:810: for (i = 0; i < 7; i++)
	inc	c
	ld	a, c
	sub	a, #0x07
	jp	c, 00211$
;./tetris1.c:821: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:827: static void Brick(u8 cx, u8 cy, u8 id)
;	---------------------------------
; Function Brick
; ---------------------------------
_Brick:
	ld	c, a
;./tetris1.c:829: Put((u8)(WELL_X + cx), (u8)(WELL_Y + cy), id ? id : T_WELL);
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	or	a, a
	jr	z, 00103$
	ld	b, 0 (iy)
	jp	00104$
00103$:
	ld	b, #0x10
00104$:
	inc	l
	inc	l
	ld	a, c
	add	a, #0x0b
	push	bc
	inc	sp
	call	_Put
;./tetris1.c:830: }
	pop	hl
	inc	sp
	jp	(hl)
;./tetris1.c:833: static void EraseCell(u8 cx, u8 cy)
;	---------------------------------
; Function EraseCell
; ---------------------------------
_EraseCell:
	ld	c, a
	ld	b, l
;./tetris1.c:835: Brick(cx, cy, g_Field[(u8)(cy * 10 + cx)]);
	ld	a, b
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	add	a, c
	ld	l, a
	ld	h, #0x00
	ld	de, #_g_Field
	add	hl, de
	ld	a, (hl)
	push	af
	inc	sp
	ld	l, b
	ld	a, c
	call	_Brick
;./tetris1.c:836: }
	ret
;./tetris1.c:839: static void Frame(void)
;	---------------------------------
; Function Frame
; ---------------------------------
_Frame:
;./tetris1.c:841: Fill(WELL_X - 1, WELL_Y - 1, 12, 1, T_FRAME);
	ld	hl, #0x801
	push	hl
	ld	a, #0x0c
	push	af
	inc	sp
	ld	l, #0x01
	ld	a, #0x0a
	call	_Fill
;./tetris1.c:842: Fill(WELL_X - 1, WELL_Y + 20, 12, 1, T_FRAME);
	ld	hl, #0x801
	push	hl
	ld	a, #0x0c
	push	af
	inc	sp
	ld	l, #0x16
	ld	a, #0x0a
	call	_Fill
;./tetris1.c:843: Fill(WELL_X - 1, WELL_Y, 1, 20, T_FRAME);
	ld	hl, #0x814
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x0a
	call	_Fill
;./tetris1.c:844: Fill(WELL_X + 10, WELL_Y, 1, 20, T_FRAME);
	ld	hl, #0x814
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x15
	call	_Fill
;./tetris1.c:845: Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
	ld	hl, #0x1014
	push	hl
	ld	a, #0x0a
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x0b
	call	_Fill
;./tetris1.c:846: }
	ret
;./tetris1.c:849: static void Field_Paint(void)
;	---------------------------------
; Function Field_Paint
; ---------------------------------
_Field_Paint:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;./tetris1.c:852: const u8* f = g_Field;
	ld	bc, #_g_Field+0
;./tetris1.c:854: for (y = 0; y < 20; y++)
	ld	-1 (ix), #0x00
;./tetris1.c:856: for (x = 0; x < 10; x++)
00116$:
	ld	e, #0x00
00103$:
;./tetris1.c:858: u8 id = *f++;
	ld	a, (bc)
	ld	d, a
	inc	bc
;./tetris1.c:859: g_Buf[x] = id ? id : T_WELL;
	ld	a, #<(_g_Buf)
	add	a, e
	ld	l, a
	ld	a, #>(_g_Buf)
	adc	a, #0x00
	inc	d
	dec	d
	jr	nz, 00110$
	ld	d, #0x10
00110$:
	ld	h, a
	ld	(hl), d
;./tetris1.c:856: for (x = 0; x < 10; x++)
	inc	e
	ld	a, e
	sub	a, #0x0a
	jr	c, 00103$
;./tetris1.c:861: VDP_WriteVRAM_16K(g_Buf, NameAddr(WELL_X, (u8)(WELL_Y + y)), 10);
	ld	l, -1 (ix)
	inc	l
	inc	l
	push	bc
	ld	a, #0x0b
	call	_NameAddr
	ld	hl, #0x000a
	push	hl
	ld	hl, #_g_Buf
	call	_VDP_WriteVRAM_16K
	pop	bc
;./tetris1.c:854: for (y = 0; y < 20; y++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x14
	jr	c, 00116$
;./tetris1.c:863: }
	inc	sp
	pop	ix
	ret
;./tetris1.c:866: static void Well_Band(u8 y, u8 h)
;	---------------------------------
; Function Well_Band
; ---------------------------------
_Well_Band:
	ld	b, l
;./tetris1.c:868: Fill(WELL_X, (u8)(WELL_Y + y), 10, h, T_BLANK);
	add	a, #0x02
	ld	h, #0x20
	push	hl
	inc	sp
	push	bc
	inc	sp
	ld	h, #0x0a
	push	hl
	inc	sp
	ld	l, a
	ld	a, #0x0b
	call	_Fill
;./tetris1.c:869: }
	ret
;./tetris1.c:872: static void WellText(u8 y, const c8* s, u8 font)
;	---------------------------------
; Function WellText
; ---------------------------------
_WellText:
;./tetris1.c:874: TextC(WELL_X, 10, (u8)(WELL_Y + y), s, font);
	add	a, #0x02
	ld	iy, #2
	add	iy, sp
	ld	h, 0 (iy)
	push	hl
	inc	sp
	push	de
	push	af
	inc	sp
	ld	l, #0x0a
	ld	a, #0x0b
	call	_TextC
;./tetris1.c:875: }
	pop	hl
	inc	sp
	jp	(hl)
;./tetris1.c:878: static void Header(void)
;	---------------------------------
; Function Header
; ---------------------------------
_Header:
;./tetris1.c:880: Text(WELL_X - 1, 0, "TETRIS", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	hl, #___str_0
	push	hl
	ld	l, #0x00
	ld	a, #0x0a
	call	_Text
;./tetris1.c:881: Text(WELL_X + 6, 0, "WAVE", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	hl, #___str_1
	push	hl
	ld	l, #0x00
	ld	a, #0x11
	call	_Text
;./tetris1.c:882: }
	ret
___str_0:
	.ascii "TETRIS"
	.db 0x00
___str_1:
	.ascii "WAVE"
	.db 0x00
;./tetris1.c:893: static void Mixer(u8 off)
;	---------------------------------
; Function Mixer
; ---------------------------------
_Mixer:
;./tetris1.c:895: PSG_SetRegister(7, (u8)(0x80 | (off & 0x3F)));
	and	a, #0x3f
	or	a, #0x80
	ld	l, a
	ld	a, #0x07
;./tetris1.c:896: }
	jp	_PSG_SetRegister
;./tetris1.c:899: static void Psg_Silence(void)
;	---------------------------------
; Function Psg_Silence
; ---------------------------------
_Psg_Silence:
;./tetris1.c:901: Mixer(0x3F);
	ld	a, #0x3f
	call	_Mixer
;./tetris1.c:902: PSG_SetVolume(0, 0);
	xor	a, a
	ld	l, a
	call	_PSG_SetVolume
;./tetris1.c:903: PSG_SetVolume(1, 0);
	ld	l, #0x00
	ld	a, #0x01
	call	_PSG_SetVolume
;./tetris1.c:904: PSG_SetVolume(2, 0);
	ld	l, #0x00
	ld	a, #0x02
	call	_PSG_SetVolume
;./tetris1.c:905: g_SfxT = 0;
	xor	a, a
	ld	(#_g_SfxT), a
;./tetris1.c:906: }
	ret
;./tetris1.c:909: static void Sfx_Beep(u16 period, u8 time)
;	---------------------------------
; Function Sfx_Beep
; ---------------------------------
_Sfx_Beep:
;./tetris1.c:911: Mixer(0x3E);
	push	hl
	ld	a, #0x3e
	call	_Mixer
	pop	de
;./tetris1.c:912: PSG_SetTone(0, period);
	xor	a, a
	call	_PSG_SetTone
;./tetris1.c:913: PSG_SetVolume(0, 12);
	ld	l, #0x0c
	xor	a, a
	call	_PSG_SetVolume
;./tetris1.c:914: g_SfxT = time;
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	ld	(#_g_SfxT), a
;./tetris1.c:915: }
	pop	hl
	inc	sp
	jp	(hl)
;./tetris1.c:918: static void Sfx_Tick(void)
;	---------------------------------
; Function Sfx_Tick
; ---------------------------------
_Sfx_Tick:
;./tetris1.c:920: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
	or	a, a
;./tetris1.c:921: return;
	ret	z
;./tetris1.c:922: g_SfxT--;
	ld	hl, #_g_SfxT
	dec	(hl)
;./tetris1.c:923: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
;./tetris1.c:925: PSG_SetVolume(0, 0);
	or	a,a
	jr	nz, 00104$
	ld	l, a
	call	_PSG_SetVolume
;./tetris1.c:926: Mixer(0x3F);
	ld	a, #0x3f
	jp	_Mixer
00104$:
;./tetris1.c:929: PSG_SetVolume(0, (g_SfxT > 12) ? 12 : g_SfxT);
	ld	a, #0x0c
	ld	hl, #_g_SfxT
	sub	a, (hl)
	jr	nc, 00108$
	ld	l, #0x0c
	jp	00109$
00108$:
	ld	a, (_g_SfxT)
	ld	l, a
00109$:
	xor	a, a
;./tetris1.c:930: }
	jp	_PSG_SetVolume
;./tetris1.c:933: static void Music_Play(void)
;	---------------------------------
; Function Music_Play
; ---------------------------------
_Music_Play:
;./tetris1.c:935: WaveGame_PlayLoop((u8)(g_Song + 1));
	ld	a, (_g_Song)
	inc	a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:84: inline void WaveGame_PlayLoop(u8 song) { g_PortWaveGame = WAVEGAME_CMD_PLAY_LOOP | (song & 0b00111111); }
	and	a, #0x3f
	or	a, #0x80
	out	(_g_PortWaveGame), a
;./tetris1.c:936: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
;./tetris1.c:937: }
	ret
;./tetris1.c:940: static void Music_Name(void)
;	---------------------------------
; Function Music_Name
; ---------------------------------
_Music_Name:
;./tetris1.c:942: u8 x = (u8)((32 - (7 + Len(g_SongName[g_Song]))) / 2);
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	ld	de, #_g_SongName
	add	hl, de
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
	call	_Len
	ld	b, #0x00
	add	a, #0x07
	ld	c, a
	jr	nc, 00112$
	inc	b
00112$:
	ld	hl, #0x0020
	cp	a, a
	sbc	hl, bc
	ld	e, l
	ld	d, h
	bit	7, h
	jr	z, 00103$
	ex	de, hl
	inc	de
00103$:
	sra	d
	rr	e
;./tetris1.c:944: Fill(0, FOOT_Y, 32, 1, T_BLANK);
	push	de
	ld	hl, #0x2001
	push	hl
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0x17
	xor	a, a
	call	_Fill
	pop	de
;./tetris1.c:945: Text(x, FOOT_Y, "MUSIC", F_CYAN);
	push	de
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_2
	push	hl
	ld	l, #0x17
	ld	a, e
	call	_Text
	pop	de
;./tetris1.c:946: Text((u8)(x + 7), FOOT_Y, g_SongName[g_Song], F_WHITE);
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	ld	bc, #_g_SongName
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	a, e
	add	a, #0x07
	ld	h, #0x00
	push	hl
	inc	sp
	push	bc
	ld	l, #0x17
	call	_Text
;./tetris1.c:947: }
	ret
___str_2:
	.ascii "MUSIC"
	.db 0x00
;./tetris1.c:949: static void SelectSong(u8 n)
;	---------------------------------
; Function SelectSong
; ---------------------------------
_SelectSong:
	ld	(#_g_Song), a
;./tetris1.c:952: Music_Play();
;./tetris1.c:953: }
	jp	_Music_Play
;./tetris1.c:956: static void Song_Keys(void)
;	---------------------------------
; Function Song_Keys
; ---------------------------------
_Song_Keys:
;./tetris1.c:958: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00111$
;./tetris1.c:959: SelectSong(0);
	xor	a, a
	call	_SelectSong
	jp	_Music_Name
00111$:
;./tetris1.c:960: else if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00108$
;./tetris1.c:961: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
	jp	_Music_Name
00108$:
;./tetris1.c:962: else if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00105$
;./tetris1.c:963: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
	jp	_Music_Name
00105$:
;./tetris1.c:964: else if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	ret	z
;./tetris1.c:965: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
;./tetris1.c:967: return;
;./tetris1.c:968: Music_Name();
;./tetris1.c:969: }
	jp	_Music_Name
;./tetris1.c:975: static u8 Grav(u8 level)
;	---------------------------------
; Function Grav
; ---------------------------------
_Grav:
	ld	c, a
;./tetris1.c:977: u8 f = g_Grav60[level];
	ld	hl, #_g_Grav60
	ld	b, #0x00
	add	hl, bc
	ld	e, (hl)
;./tetris1.c:979: if (g_Hz50)
	ld	a, (_g_Hz50+0)
	or	a, a
	jr	z, 00104$
;./tetris1.c:981: f = (u8)(((u16)f * 5) / 6);
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	de, #0x0006
	call	__divuint
;./tetris1.c:982: if (!f)
	ld	a, e
	or	a, a
	jr	nz, 00104$
;./tetris1.c:983: f = 1;
	ld	e, #0x01
00104$:
;./tetris1.c:985: return f;
	ld	a, e
;./tetris1.c:986: }
	ret
;./tetris1.c:990: static u8 Fit(i8 px, i8 py, u8 rot)
;	---------------------------------
; Function Fit
; ---------------------------------
_Fit:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	ld	-1 (ix), a
	ld	-2 (ix), l
;./tetris1.c:993: const u8* s = g_Shape[g_Kind][rot];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Kind)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	a, 4 (ix)
	add	a, a
	add	a, a
	add	a, a
	ld	e, a
	ld	d, #0x00
	add	hl, de
	ex	de, hl
;./tetris1.c:995: for (i = 0; i < 4; i++)
	ld	c, #0x00
00109$:
;./tetris1.c:997: i8 x = (i8)(px + (i8)s[i * 2]);
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	push	hl
	pop	iy
	add	iy, de
	ld	a, (iy)
	add	a, -1 (ix)
;./tetris1.c:998: i8 y = (i8)(py + (i8)s[i * 2 + 1]);
	inc	hl
	ld	b, a
	add	hl, de
	ld	a, (hl)
	add	a, -2 (ix)
	ld	l, a
;./tetris1.c:1000: if ((x < 0) || (x >= 10) || (y >= 20))
	bit	7, b
	jr	nz, 00101$
	ld	a, b
	xor	a, #0x80
	sub	a, #0x8a
	jr	nc, 00101$
	ld	a, l
	xor	a, #0x80
	sub	a, #0x94
	jr	c, 00102$
00101$:
;./tetris1.c:1001: return FALSE;
	xor	a, a
	jp	00111$
00102$:
;./tetris1.c:1002: if ((y >= 0) && g_Field[(u8)y * 10 + (u8)x])
	bit	7, l
	jr	nz, 00110$
	push	de
	ld	a, l
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	pop	de
	add	a, b
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (hl)
	or	a, a
	jr	z, 00110$
;./tetris1.c:1003: return FALSE;
	xor	a, a
	jp	00111$
00110$:
;./tetris1.c:995: for (i = 0; i < 4; i++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00109$
;./tetris1.c:1005: return TRUE;
	ld	a, #0x01
00111$:
;./tetris1.c:1006: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;./tetris1.c:1011: static void DrawActive(u8 show)
;	---------------------------------
; Function DrawActive
; ---------------------------------
_DrawActive:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	dec	sp
	ld	-2 (ix), a
;./tetris1.c:1014: const u8* s = g_Shape[g_Kind][g_Rot];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Kind)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	a, (_g_Rot+0)
	add	a, a
	add	a, a
	add	a, a
	ld	e, a
	ld	d, #0x00
	add	hl, de
	ex	de, hl
;./tetris1.c:1016: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00111$:
;./tetris1.c:1018: i8 x = (i8)(g_PX + (i8)s[i * 2]);
	ld	c, -1 (ix)
	ld	b, #0x00
	sla	c
	rl	b
	ld	l, e
	ld	h, d
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PX
	add	a, (hl)
	ld	-3 (ix), a
;./tetris1.c:1019: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	inc	bc
	ld	h, b
	ld	l, c
	add	hl, de
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	l, a
;./tetris1.c:1021: if ((x < 0) || (x >= 10) || (y < 0) || (y >= 20))
	bit	7, -3 (ix)
	jr	nz, 00109$
	ld	a, -3 (ix)
	xor	a, #0x80
	sub	a, #0x8a
	jr	nc, 00109$
	bit	7, l
	jr	nz, 00109$
	ld	a, l
	xor	a, #0x80
	sub	a, #0x94
	jr	nc, 00109$
;./tetris1.c:1024: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
	ld	c, -3 (ix)
;./tetris1.c:1023: if (show)
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00107$
;./tetris1.c:1024: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
	ld	a, (_g_Kind+0)
	inc	a
	push	de
	push	af
	inc	sp
	ld	a, c
	call	_Brick
	pop	de
	jp	00109$
00107$:
;./tetris1.c:1026: EraseCell((u8)x, (u8)y);
	push	de
	ld	a, c
	call	_EraseCell
	pop	de
00109$:
;./tetris1.c:1016: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00111$
;./tetris1.c:1028: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1031: static void Preview(void)
;	---------------------------------
; Function Preview
; ---------------------------------
_Preview:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;./tetris1.c:1034: const u8* s = g_Shape[g_Next][0];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Next)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
;./tetris1.c:1036: Fill(PREV_X, PREV_Y, 4, 3, T_WELL);
	push	hl
	ld	hl, #0x1003
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	l, #0x04
	ld	a, #0x18
	call	_Fill
	pop	de
;./tetris1.c:1037: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00102$:
;./tetris1.c:1038: Put((u8)(PREV_X + s[i * 2]), (u8)(PREV_Y + s[i * 2 + 1]), (u8)(g_Next + 1));
	ld	a, (_g_Next)
	inc	a
	ld	c, a
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	push	hl
	pop	iy
	inc	iy
	add	iy, de
	ld	a, (iy)
	add	a, #0x04
	ld	b, a
	add	hl, de
	ld	a, (hl)
	add	a, #0x18
	push	de
	ld	h, c
	push	hl
	inc	sp
	ld	l, b
	call	_Put
	pop	de
;./tetris1.c:1037: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00102$
;./tetris1.c:1039: }
	inc	sp
	pop	ix
	ret
;./tetris1.c:1042: static void Preview_Box(void)
;	---------------------------------
; Function Preview_Box
; ---------------------------------
_Preview_Box:
;./tetris1.c:1044: Put(PREV_X - 1, PREV_Y - 1, T_BOX_TL);
	ld	a, #0x0a
	push	af
	inc	sp
	ld	l, #0x03
	ld	a, #0x17
	call	_Put
;./tetris1.c:1045: Fill(PREV_X, PREV_Y - 1, 4, 1, T_BOX_H);
	ld	hl, #0xb01
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	l, #0x03
	ld	a, #0x18
	call	_Fill
;./tetris1.c:1046: Put(PREV_X + 4, PREV_Y - 1, T_BOX_TR);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	l, #0x03
	ld	a, #0x1c
	call	_Put
;./tetris1.c:1047: Fill(PREV_X - 1, PREV_Y, 1, 3, T_BOX_V);
	ld	hl, #0xd03
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x04
	ld	a, #0x17
	call	_Fill
;./tetris1.c:1048: Fill(PREV_X + 4, PREV_Y, 1, 3, T_BOX_V);
	ld	hl, #0xd03
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x04
	ld	a, #0x1c
	call	_Fill
;./tetris1.c:1049: Put(PREV_X - 1, PREV_Y + 3, T_BOX_BL);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	l, #0x07
	ld	a, #0x17
	call	_Put
;./tetris1.c:1050: Fill(PREV_X, PREV_Y + 3, 4, 1, T_BOX_H);
	ld	hl, #0xb01
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	l, #0x07
	ld	a, #0x18
	call	_Fill
;./tetris1.c:1051: Put(PREV_X + 4, PREV_Y + 3, T_BOX_BR);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	l, #0x07
	ld	a, #0x1c
	call	_Put
;./tetris1.c:1052: }
	ret
;./tetris1.c:1055: static void Hud_Figures(void)
;	---------------------------------
; Function Hud_Figures
; ---------------------------------
_Hud_Figures:
;./tetris1.c:1057: Num(LEFT_X, 3, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	l, #0x03
	ld	a, #0x01
	call	_Num
;./tetris1.c:1058: Num(LEFT_X, 9, (u32)g_Level + 1, 3);
	ld	a, (_g_Level)
	ld	c, a
	ld	b, #0x00
	ld	de, #0x0000
	inc	c
	jr	nz, 00103$
	inc	b
00103$:
	ld	a, #0x03
	push	af
	inc	sp
	push	de
	push	bc
	ld	l, #0x09
	ld	a, #0x01
	call	_Num
;./tetris1.c:1059: Num(LEFT_X, 12, g_Lines, 4);
	ld	hl, (_g_Lines)
	ld	bc, #0x0000
	ld	a, #0x04
	push	af
	inc	sp
	push	bc
	push	hl
	ld	l, #0x0c
	ld	a, #0x01
	call	_Num
;./tetris1.c:1060: }
	ret
;./tetris1.c:1063: static void Stat_Num(u8 k)
;	---------------------------------
; Function Stat_Num
; ---------------------------------
_Stat_Num:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
	ld	-1 (ix), a
;./tetris1.c:1065: u16 n = g_Stat[k];
	ld	bc, #_g_Stat+0
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
;./tetris1.c:1067: g_Buf[0] = (u8)('0' + n / 100);
	push	bc
	ld	de, #0x0064
	ld	l, c
	ld	h, b
	call	__divuint
	pop	bc
	ld	a, e
	add	a, #0x30
	ld	(#_g_Buf), a
;./tetris1.c:1068: g_Buf[1] = (u8)('0' + (n / 10) % 10);
	push	bc
	ld	de, #0x000a
	ld	l, c
	ld	h, b
	call	__divuint
	ex	de, hl
	ld	de, #0x000a
	call	__moduint
	pop	bc
	ld	a, e
	add	a, #0x30
	ld	(#(_g_Buf + 1)), a
;./tetris1.c:1069: g_Buf[2] = (u8)('0' + n % 10);
	ld	de, #0x000a
	ld	l, c
	ld	h, b
	call	__moduint
	ld	a, e
	add	a, #0x30
	ld	(#(_g_Buf + 2)), a
;./tetris1.c:1070: VDP_WriteVRAM_16K(g_Buf, NameAddr(RIGHT_X + 3, (u8)(STAT_Y + k)), 3);
	ld	a, -1 (ix)
	add	a, #0x0f
	ld	l, a
	ld	a, #0x1a
	call	_NameAddr
	ld	hl, #0x0003
	push	hl
	ld	hl, #_g_Buf
	call	_VDP_WriteVRAM_16K
;./tetris1.c:1071: }
	inc	sp
	pop	ix
	ret
;./tetris1.c:1074: static void Stat_Draw(void)
;	---------------------------------
; Function Stat_Draw
; ---------------------------------
_Stat_Draw:
;./tetris1.c:1078: for (k = 0; k < 7; k++)
	ld	e, #0x00
00102$:
;./tetris1.c:1080: Put(RIGHT_X, (u8)(STAT_Y + k), (u8)(T_ICON + k * 2));
	ld	a, e
	add	a, a
	ld	h, a
	add	a, #0xe0
	ld	d, a
	ld	a, e
	add	a, #0x0f
	ld	l, a
	push	hl
	push	de
	push	de
	inc	sp
	ld	a, #0x17
	call	_Put
	pop	de
	pop	hl
;./tetris1.c:1081: Put(RIGHT_X + 1, (u8)(STAT_Y + k), (u8)(T_ICON + k * 2 + 1));
	ld	a, h
	add	a, #0xe1
	push	de
	push	af
	inc	sp
	ld	a, #0x18
	call	_Put
	pop	de
;./tetris1.c:1082: Stat_Num(k);
	push	de
	ld	a, e
	call	_Stat_Num
	pop	de
;./tetris1.c:1078: for (k = 0; k < 7; k++)
	inc	e
	ld	a, e
	sub	a, #0x07
	jr	c, 00102$
;./tetris1.c:1084: }
	ret
;./tetris1.c:1087: static void Hud(void)
;	---------------------------------
; Function Hud
; ---------------------------------
_Hud:
;./tetris1.c:1089: Text(LEFT_X, 2, "POINTS", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_3
	push	hl
	ld	l, #0x02
	ld	a, #0x01
	call	_Text
;./tetris1.c:1090: Text(LEFT_X, 5, "RECORD", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_4
	push	hl
	ld	l, #0x05
	ld	a, #0x01
	call	_Text
;./tetris1.c:1091: Num(LEFT_X, 6, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	l, #0x06
	ld	a, #0x01
	call	_Num
;./tetris1.c:1092: Text(LEFT_X, 8, "LEVEL", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_5
	push	hl
	ld	l, #0x08
	ld	a, #0x01
	call	_Text
;./tetris1.c:1093: Text(LEFT_X, 11, "LINES", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_6
	push	hl
	ld	l, #0x0b
	ld	a, #0x01
	call	_Text
;./tetris1.c:1094: Text(RIGHT_X, 2, "NEXT", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_7
	push	hl
	ld	l, #0x02
	ld	a, #0x17
	call	_Text
;./tetris1.c:1095: Preview_Box();
	call	_Preview_Box
;./tetris1.c:1096: Text(RIGHT_X, 9, "F1 PAUSE", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_8
	push	hl
	ld	l, #0x09
	ld	a, #0x17
	call	_Text
;./tetris1.c:1097: Text(RIGHT_X, 10, "M MUSIC", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_9
	push	hl
	ld	l, #0x0a
	ld	a, #0x17
	call	_Text
;./tetris1.c:1098: Text(RIGHT_X, 11, "ESC QUIT", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_10
	push	hl
	ld	l, #0x0b
	ld	a, #0x17
	call	_Text
;./tetris1.c:1099: Stat_Draw();
	call	_Stat_Draw
;./tetris1.c:1100: Hud_Figures();
	call	_Hud_Figures
;./tetris1.c:1101: Preview();
	call	_Preview
;./tetris1.c:1102: Music_Name();
;./tetris1.c:1103: }
	jp	_Music_Name
___str_3:
	.ascii "POINTS"
	.db 0x00
___str_4:
	.ascii "RECORD"
	.db 0x00
___str_5:
	.ascii "LEVEL"
	.db 0x00
___str_6:
	.ascii "LINES"
	.db 0x00
___str_7:
	.ascii "NEXT"
	.db 0x00
___str_8:
	.ascii "F1 PAUSE"
	.db 0x00
___str_9:
	.ascii "M MUSIC"
	.db 0x00
___str_10:
	.ascii "ESC QUIT"
	.db 0x00
;./tetris1.c:1107: static u8 NextRand(void)
;	---------------------------------
; Function NextRand
; ---------------------------------
_NextRand:
;./tetris1.c:1109: u8 p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
;./tetris1.c:1111: if (p == g_Last)
	ld	a, (_g_Last)
	sub	a, e
	jr	nz, 00102$
;./tetris1.c:1112: p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
00102$:
;./tetris1.c:1113: g_Last = p;
	ld	hl, #_g_Last
;./tetris1.c:1114: return p;
	ld	a,e
	ld	(hl),a
;./tetris1.c:1115: }
	ret
;./tetris1.c:1122: static void Spawn(void)
;	---------------------------------
; Function Spawn
; ---------------------------------
_Spawn:
;./tetris1.c:1124: g_Kind = g_Next;
	ld	a, (_g_Next+0)
	ld	(#_g_Kind), a
;./tetris1.c:1125: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;./tetris1.c:1126: if (g_Stat[g_Kind] < 999)
	ld	bc, #_g_Stat+0
	ld	a, (_g_Kind)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	hl
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xe7
	ld	a, d
	sbc	a, #0x03
	jr	nc, 00102$
;./tetris1.c:1127: g_Stat[g_Kind]++;
	inc	bc
	ld	(hl), c
	inc	hl
	ld	(hl), b
00102$:
;./tetris1.c:1128: Stat_Num(g_Kind);
	ld	a, (_g_Kind)
	call	_Stat_Num
;./tetris1.c:1129: g_Rot = 0;
	xor	a, a
	ld	(#_g_Rot), a
;./tetris1.c:1130: g_PX = 3;
	ld	hl, #_g_PX
	ld	(hl), #0x03
;./tetris1.c:1131: g_PY = 0;
	xor	a, a
	ld	(#_g_PY), a
;./tetris1.c:1132: g_Fall = g_Period;
	ld	a, (_g_Period+0)
	ld	(#_g_Fall), a
;./tetris1.c:1133: Preview();
	call	_Preview
;./tetris1.c:1134: if (!Fit(g_PX, g_PY, 0))
	xor	a, a
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, (_g_PX)
	call	_Fit
	or	a, a
	jr	nz, 00104$
;./tetris1.c:1136: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris1.c:1137: GoOver();
;./tetris1.c:1138: return;
	jp	_GoOver
00104$:
;./tetris1.c:1140: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;./tetris1.c:1141: DrawActive(TRUE);
	ld	a, #0x01
;./tetris1.c:1142: }
	jp	_DrawActive
;./tetris1.c:1145: static u8 FindLines(void)
;	---------------------------------
; Function FindLines
; ---------------------------------
_FindLines:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;./tetris1.c:1149: for (y = 0; y < 20; y++)
	ld	-3 (ix), #0x00
	ld	-2 (ix), #0x00
00109$:
;./tetris1.c:1151: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;./tetris1.c:1153: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00107$:
;./tetris1.c:1155: if (!g_Field[y * 10 + x])
	ld	a, -2 (ix)
	ld	c, a
	add	a, a
	add	a, a
	add	a, c
	add	a, a
	ld	c, -1 (ix)
	add	a, c
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (hl)
	or	a, a
	jr	nz, 00108$
;./tetris1.c:1157: full = FALSE;
	ld	-4 (ix), #0x00
;./tetris1.c:1158: break;
	jp	00103$
00108$:
;./tetris1.c:1153: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00107$
00103$:
;./tetris1.c:1161: if (full)
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00110$
;./tetris1.c:1162: g_ClearY[n++] = y;
	ld	a, #<(_g_ClearY)
	add	a, -3 (ix)
	ld	l, a
	ld	a, #>(_g_ClearY)
	adc	a, #0x00
	ld	h, a
	inc	-3 (ix)
	ld	a, -2 (ix)
	ld	(hl), a
00110$:
;./tetris1.c:1149: for (y = 0; y < 20; y++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x14
	jr	c, 00109$
;./tetris1.c:1164: g_ClearN = n;
	ld	a, -3 (ix)
	ld	(#_g_ClearN), a
;./tetris1.c:1165: return n;
	ld	a, -3 (ix)
;./tetris1.c:1166: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1169: static void FlashLines(void)
;	---------------------------------
; Function FlashLines
; ---------------------------------
_FlashLines:
;./tetris1.c:1173: for (i = 0; i < g_ClearN; i++)
	ld	c, #0x00
00103$:
	ld	a, c
	ld	hl, #_g_ClearN
	sub	a, (hl)
	ret	nc
;./tetris1.c:1174: Fill(WELL_X, (u8)(WELL_Y + g_ClearY[i]), 10, 1, T_FLASH);
	ld	hl, #_g_ClearY
	ld	b, #0x00
	add	hl, bc
	ld	l, (hl)
	inc	l
	inc	l
	push	bc
	ld	de, #0x901
	push	de
	ld	a, #0x0a
	push	af
	inc	sp
	ld	a, #0x0b
	call	_Fill
	pop	bc
;./tetris1.c:1173: for (i = 0; i < g_ClearN; i++)
	inc	c
;./tetris1.c:1175: }
	jp	00103$
;./tetris1.c:1179: static void Collapse(void)
;	---------------------------------
; Function Collapse
; ---------------------------------
_Collapse:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-8
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1183: while (y >= 0)
	ld	-2 (ix), #0x13
00110$:
	bit	7, -2 (ix)
	jp	nz, 00122$
;./tetris1.c:1185: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;./tetris1.c:1187: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00113$:
;./tetris1.c:1189: if (!g_Field[(u8)y * 10 + x])
	ld	a, -2 (ix)
	ld	-3 (ix), a
	ld	c, a
	add	a, a
	add	a, a
	add	a, c
	add	a, a
	ld	-3 (ix), a
	ld	-5 (ix), a
	ld	a, -1 (ix)
	ld	-3 (ix), a
	add	a, -5 (ix)
	ld	-3 (ix), a
	ld	a, #<(_g_Field)
	add	a, -3 (ix)
	ld	-6 (ix), a
	ld	a, #>(_g_Field)
	adc	a, #0x00
	ld	-5 (ix), a
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	a, (hl)
	or	a, a
	jr	nz, 00114$
;./tetris1.c:1191: full = FALSE;
	ld	-4 (ix), #0x00
;./tetris1.c:1192: break;
	jp	00103$
00114$:
;./tetris1.c:1187: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00113$
00103$:
;./tetris1.c:1195: if (full)
	ld	a, -4 (ix)
	or	a, a
	jp	z, 00108$
;./tetris1.c:1199: for (yy = y; yy > 0; yy--)
	ld	a, -2 (ix)
	ld	-8 (ix), a
00118$:
	xor	a, a
	sub	a, -8 (ix)
	jr	nc, 00143$
;./tetris1.c:1201: for (x = 0; x < 10; x++)
	ld	a, -8 (ix)
	dec	a
	ld	-7 (ix), a
	ld	-1 (ix), #0x00
00115$:
;./tetris1.c:1202: g_Field[(u8)yy * 10 + x] = g_Field[(u8)(yy - 1) * 10 + x];
	ld	a, -8 (ix)
	ld	c, a
	add	a, a
	add	a, a
	add	a, c
	add	a, a
	ld	c, -1 (ix)
	add	a, c
	add	a, #<(_g_Field)
	ld	-6 (ix), a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	-5 (ix), a
	ld	a, -7 (ix)
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	add	a, c
	add	a, #<(_g_Field)
	ld	-4 (ix), a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	-3 (ix), a
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	ld	a, (hl)
	ld	-3 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
;./tetris1.c:1201: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00115$
;./tetris1.c:1199: for (yy = y; yy > 0; yy--)
	ld	a, -7 (ix)
	ld	-8 (ix), a
	jp	00118$
;./tetris1.c:1204: for (x = 0; x < 10; x++)
00143$:
	ld	c, #0x00
00120$:
;./tetris1.c:1205: g_Field[x] = 0;
	ld	l, c
	ld	h, #0x00
	ld	de, #_g_Field
	add	hl, de
	ld	(hl), #0x00
;./tetris1.c:1204: for (x = 0; x < 10; x++)
	inc	c
	ld	a, c
	sub	a, #0x0a
	jr	c, 00120$
	jp	00110$
00108$:
;./tetris1.c:1208: y--;
	dec	-2 (ix)
	jp	00110$
00122$:
;./tetris1.c:1210: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1214: static void AddScore(void)
;	---------------------------------
; Function AddScore
; ---------------------------------
_AddScore:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;./tetris1.c:1216: g_Score += (u32)g_Pts[g_ClearN] * (u32)(g_Level + 1);
	ld	bc, #_g_Pts+0
	ld	a, (_g_ClearN+0)
	ld	-2 (ix), a
	ld	-1 (ix), #0x00
	pop	hl
	push	hl
	add	hl, hl
	add	hl, bc
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	hl, #0x0000
	ld	a, (_g_Level+0)
	ld	c, a
	ld	b, #0x00
	inc	bc
	ld	a, b
	rlca
	sbc	a, a
	push	iy
	ld	-4 (ix), a
	ld	-3 (ix), a
	push	bc
	call	__mullong
	pop	af
	pop	af
	ld	c, l
	ld	b, h
	ld	a, e
	ld	hl, #_g_Score
	add	a, (hl)
	ld	(hl), a
	inc	hl
	ld	a, d
	adc	a, (hl)
	ld	(hl), a
	inc	hl
	ld	a, c
	adc	a, (hl)
	ld	(hl), a
	inc	hl
	ld	a, b
	adc	a, (hl)
	ld	(hl), a
;./tetris1.c:1217: g_Lines = (u16)(g_Lines + g_ClearN);
	ld	hl, (_g_Lines)
	pop	bc
	push	bc
	add	hl, bc
	ld	(_g_Lines), hl
;./tetris1.c:1218: while ((g_Level < 20) && (g_Lines >= (u16)(g_Level + 1) * 10))
00102$:
	ld	a, (_g_Level+0)
	sub	a, #0x14
	jr	nc, 00104$
	ld	a, (_g_Level)
	ld	b, #0x00
	ld	c, a
	inc	bc
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ex	de, hl
	ld	hl, (_g_Lines)
	xor	a, a
	sbc	hl, de
	jr	c, 00104$
;./tetris1.c:1220: g_Level++;
	ld	hl, #_g_Level
	inc	(hl)
;./tetris1.c:1221: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
	jp	00102$
00104$:
;./tetris1.c:1223: Hud_Figures();
	call	_Hud_Figures
;./tetris1.c:1224: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1228: static void Piece_Lock(void)
;	---------------------------------
; Function Piece_Lock
; ---------------------------------
_Piece_Lock:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	dec	sp
;./tetris1.c:1231: const u8* s = g_Shape[g_Kind][g_Rot];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Kind)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	a, (_g_Rot+0)
	add	a, a
	add	a, a
	add	a, a
	add	a, l
	ld	c, a
	ld	a, #0x00
	adc	a, h
	ld	b, a
;./tetris1.c:1233: for (i = 0; i < 4; i++)
	ld	e, #0x00
00109$:
;./tetris1.c:1235: i8 x = (i8)(g_PX + (i8)s[i * 2]);
	ld	l, e
	ld	h, #0x00
	add	hl, hl
	ex	(sp), hl
	pop	hl
	push	hl
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PX
	add	a, (hl)
	ld	-1 (ix), a
;./tetris1.c:1236: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	pop	hl
	push	hl
	inc	hl
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	d, a
;./tetris1.c:1238: if ((x >= 0) && (x < 10) && (y >= 0) && (y < 20))
	bit	7, -1 (ix)
	jr	nz, 00110$
	ld	a, -1 (ix)
	xor	a, #0x80
	sub	a, #0x8a
	jr	nc, 00110$
	bit	7, d
	jr	nz, 00110$
	ld	a, d
	xor	a, #0x80
	sub	a, #0x94
	jr	nc, 00110$
;./tetris1.c:1239: g_Field[(u8)y * 10 + (u8)x] = (u8)(g_Kind + 1);
	ld	a, d
	push	de
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	pop	de
	ld	d, -1 (ix)
	add	a, d
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (_g_Kind+0)
	inc	a
	ld	(hl), a
00110$:
;./tetris1.c:1233: for (i = 0; i < 4; i++)
	inc	e
	ld	a, e
	sub	a, #0x04
	jr	c, 00109$
;./tetris1.c:1241: Sfx_Beep(0x220, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, #0x0220
	call	_Sfx_Beep
;./tetris1.c:1242: if (FindLines())
	call	_FindLines
	or	a, a
	jr	z, 00108$
;./tetris1.c:1244: FlashLines();
	call	_FlashLines
;./tetris1.c:1245: g_ClearT = g_Hz50 ? 15 : 18;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0f
	jr	nz, 00114$
	ld	a, #0x12
00114$:
	ld	(#_g_ClearT), a
;./tetris1.c:1246: g_State = ST_CLEAR;
	ld	hl, #_g_State
	ld	(hl), #0x03
;./tetris1.c:1247: return;
	jp	00111$
00108$:
;./tetris1.c:1249: Spawn();
	call	_Spawn
00111$:
;./tetris1.c:1250: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1253: static void MoveX(i8 d)
;	---------------------------------
; Function MoveX
; ---------------------------------
_MoveX:
	ld	c, a
;./tetris1.c:1255: if (!Fit((i8)(g_PX + d), g_PY, g_Rot))
	ld	a, (_g_PX+0)
	add	a, c
	ld	b, a
	push	bc
	ld	a, (_g_Rot)
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, b
	call	_Fit
	pop	bc
	or	a, a
;./tetris1.c:1256: return;
	ret	z
;./tetris1.c:1257: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;./tetris1.c:1258: g_PX = (i8)(g_PX + d);
	ld	hl, #_g_PX
	ld	a, c
	add	a, (hl)
	ld	(hl), a
;./tetris1.c:1259: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris1.c:1260: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
;./tetris1.c:1261: }
	ret
;./tetris1.c:1266: static void Rotate(u8 step)
;	---------------------------------
; Function Rotate
; ---------------------------------
_Rotate:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;./tetris1.c:1268: u8 nrot = (u8)((g_Rot + step) & 3);
	ld	hl, #_g_Rot
	add	a, (hl)
	and	a, #0x03
	ld	-1 (ix), a
;./tetris1.c:1272: test[0] = g_PX;
	ld	a, (_g_PX+0)
	ld	-4 (ix), a
;./tetris1.c:1273: test[1] = (i8)(g_PX - 1);
	ld	a, (_g_PX+0)
	dec	a
	ld	-3 (ix), a
;./tetris1.c:1274: test[2] = (i8)(g_PX + 1);
	ld	a, (_g_PX+0)
	inc	a
	ld	-2 (ix), a
;./tetris1.c:1275: for (i = 0; i < 3; i++)
	ld	e, #0x00
00104$:
;./tetris1.c:1277: if (Fit(test[i], g_PY, nrot))
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ld	d, a
	push	bc
	push	de
	ld	a, -1 (ix)
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, d
	call	_Fit
	pop	de
	pop	bc
	or	a, a
	jr	z, 00105$
;./tetris1.c:1279: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;./tetris1.c:1280: g_PX = test[i];
	ld	a, (bc)
	ld	(#_g_PX), a
;./tetris1.c:1281: g_Rot = nrot;
	ld	a, -1 (ix)
	ld	(#_g_Rot), a
;./tetris1.c:1282: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris1.c:1283: Sfx_Beep(0x0C0, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x00c0
	call	_Sfx_Beep
;./tetris1.c:1284: return;
	jp	00106$
00105$:
;./tetris1.c:1275: for (i = 0; i < 3; i++)
	inc	e
	ld	a, e
	sub	a, #0x03
	jr	c, 00104$
00106$:
;./tetris1.c:1287: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1291: static void Shift(void)
;	---------------------------------
; Function Shift
; ---------------------------------
_Shift:
;./tetris1.c:1293: if (g_HoldLeft && !g_HoldRight)
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	z, 00118$
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	nz, 00118$
;./tetris1.c:1295: if (g_EdgeLeft)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00105$
;./tetris1.c:1297: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;./tetris1.c:1298: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00105$:
;./tetris1.c:1300: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00102$
;./tetris1.c:1301: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00102$:
;./tetris1.c:1304: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;./tetris1.c:1305: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00118$:
;./tetris1.c:1308: else if (g_HoldRight && !g_HoldLeft)
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	z, 00114$
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	nz, 00114$
;./tetris1.c:1310: if (g_EdgeRight)
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00111$
;./tetris1.c:1312: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;./tetris1.c:1313: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00111$:
;./tetris1.c:1315: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00108$
;./tetris1.c:1316: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00108$:
;./tetris1.c:1319: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;./tetris1.c:1320: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00114$:
;./tetris1.c:1324: g_Das = 0;
	xor	a, a
	ld	(#_g_Das), a
;./tetris1.c:1325: }
	ret
;./tetris1.c:1330: static void Fall(void)
;	---------------------------------
; Function Fall
; ---------------------------------
_Fall:
;./tetris1.c:1332: u8 fast = g_Period;
	ld	a, (_g_Period)
	ld	c, a
	ld	b, c
;./tetris1.c:1334: if (fast > 2)
	ld	a, #0x02
	sub	a, c
	jr	nc, 00102$
;./tetris1.c:1335: fast = 2;
	ld	b, #0x02
00102$:
;./tetris1.c:1338: if (g_EdgeDown)
	ld	a, (_g_EdgeDown+0)
	or	a, a
	jr	z, 00107$
;./tetris1.c:1339: g_Fall = 0;
	xor	a, a
	ld	(#_g_Fall), a
	jp	00108$
00107$:
;./tetris1.c:1340: else if (g_HoldDown && (g_Fall > fast))
	ld	a, (_g_HoldDown+0)
	or	a, a
	jr	z, 00108$
	ld	a, b
	ld	hl, #_g_Fall
	sub	a, (hl)
	jr	nc, 00108$
;./tetris1.c:1341: g_Fall = fast;
	ld	hl, #_g_Fall
	ld	(hl), b
00108$:
;./tetris1.c:1342: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
	jr	z, 00110$
;./tetris1.c:1343: g_Fall--;
	ld	hl, #_g_Fall
	dec	(hl)
00110$:
;./tetris1.c:1344: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
;./tetris1.c:1345: return;
	ret	nz
;./tetris1.c:1346: g_Fall = g_Period;
	ld	hl, #_g_Fall
	ld	(hl), c
;./tetris1.c:1347: if (Fit(g_PX, (i8)(g_PY + 1), g_Rot))
	ld	a, (_g_PY+0)
	inc	a
	ld	iy, #_g_Rot
	ld	h, 0 (iy)
	push	hl
	inc	sp
	ld	l, a
	ld	a, (_g_PX)
	call	_Fit
	or	a, a
	jp	z, _Piece_Lock
;./tetris1.c:1349: DrawActive(FALSE);
	xor	a, a
	call	_DrawActive
;./tetris1.c:1350: g_PY++;
	ld	hl, #_g_PY
	inc	(hl)
;./tetris1.c:1351: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris1.c:1352: if (g_HoldDown)
	ld	a, (_g_HoldDown+0)
	or	a, a
	ret	z
;./tetris1.c:1354: g_Score++;
	ld	iy, #_g_Score
	inc	0 (iy)
	jr	nz, 00184$
	inc	1 (iy)
	jr	nz, 00184$
	inc	2 (iy)
	jr	nz, 00184$
	inc	3 (iy)
00184$:
;./tetris1.c:1355: Num(LEFT_X, 3, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	l, #0x03
	ld	a, #0x01
	call	_Num
;./tetris1.c:1359: Piece_Lock();
;./tetris1.c:1360: }
	ret
;./tetris1.c:1367: static void Logo(void)
;	---------------------------------
; Function Logo
; ---------------------------------
_Logo:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-11
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1370: const Fly* f = g_Fly;
	ld	-3 (ix), #<(_g_Fly)
	ld	-2 (ix), #>(_g_Fly)
;./tetris1.c:1372: for (i = 0; i < FLY_N; i++, f++)
	ld	-1 (ix), #0x00
00108$:
;./tetris1.c:1374: const u8* o = g_ShapeOff[f->k0][f->sr];
	ld	a, -3 (ix)
	ld	-11 (ix), a
	ld	a, -2 (ix)
	ld	-10 (ix), a
	pop	hl
	push	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	-5 (ix), a
	ld	-4 (ix), #0x00
	ld	b, #0x04
00137$:
	sla	-5 (ix)
	rl	-4 (ix)
	djnz	00137$
	ld	a, #<(_g_ShapeOff)
	add	a, -5 (ix)
	ld	-7 (ix), a
	ld	a, #>(_g_ShapeOff)
	adc	a, -4 (ix)
	ld	-6 (ix), a
	ld	a, -3 (ix)
	ld	-5 (ix), a
	ld	a, -2 (ix)
	ld	-4 (ix), a
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	de, #0x0005
	add	hl, de
	ld	a, (hl)
	ld	-4 (ix), a
	sla	-4 (ix)
	sla	-4 (ix)
	ld	e, -7 (ix)
	ld	d, -6 (ix)
	ld	l, -4 (ix)
	ld	h, #0x00
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	a, -5 (ix)
	ld	-9 (ix), a
	ld	a, -4 (ix)
	ld	-8 (ix), a
;./tetris1.c:1376: if (f->sy >= FLY_ROWS)	// sobe de baixo: nao faz parte do logotipo
	ld	de, #0x0004
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	a, (hl)
	sub	a, #0x14
	jr	nc, 00104$
;./tetris1.c:1379: for (j = 0; j < 4; j++)
	ld	a, -5 (ix)
	ld	-7 (ix), a
	ld	a, -4 (ix)
	ld	-6 (ix), a
	ld	a, -3 (ix)
	ld	-5 (ix), a
	ld	a, -2 (ix)
	ld	-4 (ix), a
	ld	c, #0x00
00106$:
;./tetris1.c:1380: Put((u8)(f->sx + (o[j] & 31)), (u8)(f->sy + (o[j] >> 5)), (u8)(f->k0 + 1));
	pop	hl
	push	hl
	ld	d, (hl)
	inc	d
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	e, (hl)
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	b, #0x00
	add	hl, bc
	ld	b, (hl)
	ld	a, b
	rlca
	rlca
	rlca
	and	a, #0x07
	add	a, e
	ld	e, a
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	inc	hl
	inc	hl
	inc	hl
	ld	l, (hl)
	ld	a, b
	and	a, #0x1f
	add	a, l
	push	bc
	push	de
	inc	sp
	ld	l, e
	call	_Put
	pop	bc
;./tetris1.c:1379: for (j = 0; j < 4; j++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00106$
00104$:
;./tetris1.c:1372: for (i = 0; i < FLY_N; i++, f++)
	inc	-1 (ix)
	ld	de, #0x0009
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	a, -1 (ix)
	sub	a, #0x12
	jp	c, 00108$
;./tetris1.c:1382: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1386: static void Fly_Put(u8 k, u8 c, u8 r, u8 x, u8 y)
;	---------------------------------
; Function Fly_Put
; ---------------------------------
_Fly_Put:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	b, a
	ld	c, l
;./tetris1.c:1388: u8* p = g_Scr + ((u16)y << 5) + x;
	ld	de, #_g_Scr+0
	ld	l, 6 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	ex	de, hl
	ld	l, 5 (ix)
	ld	h, #0x00
	add	hl, de
	ex	de, hl
;./tetris1.c:1389: const u8* o = g_ShapeOff[k][r];
	ld	l, b
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_g_ShapeOff)
	ld	l, a
	ld	a, h
	adc	a, #>(_g_ShapeOff)
	ld	h, a
	ld	a, 4 (ix)
	add	a, a
	add	a, a
	add	a, l
	ld	l, a
	ld	a, #0x00
	adc	a, h
	ld	h, a
	push	hl
	pop	iy
;./tetris1.c:1390: u8 id = (u8)(c + 1);
	inc	c
;./tetris1.c:1392: p[o[0]] = id;
	ld	l, (iy)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;./tetris1.c:1393: p[o[1]] = id;
	push	iy
	pop	hl
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;./tetris1.c:1394: p[o[2]] = id;
	push	iy
	pop	hl
	inc	hl
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;./tetris1.c:1395: p[o[3]] = id;
	ld	l, 3 (iy)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;./tetris1.c:1396: }
	pop	ix
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;./tetris1.c:1411: static void Fly_Init(void)
;	---------------------------------
; Function Fly_Init
; ---------------------------------
_Fly_Init:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-7
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1414: const Fly* f = g_Fly;
	ld	bc, #_g_Fly+0
;./tetris1.c:1415: FlyPos* p = g_FlyP;
	ld	de, #_g_FlyP+0
;./tetris1.c:1417: for (i = 0; i < FLY_N; i++, f++, p++)
	ld	-1 (ix), #0x00
00102$:
;./tetris1.c:1419: p->x = (u16)f->sx << 5;
	ld	-5 (ix), e
	ld	-4 (ix), d
	push	bc
	pop	iy
	inc	iy
	inc	iy
	inc	iy
	ld	l, (iy)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
;./tetris1.c:1420: p->y = (u16)f->sy << 5;
	ld	hl, #0x0002
	add	hl, de
	ex	(sp), hl
	ld	hl, #0x0004
	add	hl, bc
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	-3 (ix), l
	ld	-2 (ix), h
	pop	hl
	push	hl
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
;./tetris1.c:1421: p->dx = (i8)(f->tx - f->sx);
	ld	hl, #0x0004
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	l, c
	ld	h, b
	push	bc
	ld	bc, #0x0006
	add	hl, bc
	pop	bc
	ld	a, (hl)
	ld	l, (iy)
	sub	a, l
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), a
;./tetris1.c:1422: p->dy = (i8)(f->ty - f->sy);
	ld	hl, #0x0005
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	push	bc
	pop	iy
	ld	a, 7 (iy)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	sub	a, (hl)
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), a
;./tetris1.c:1423: p->r = 0;
	ld	hl, #0x0006
	add	hl, de
	ld	(hl), #0x00
;./tetris1.c:1424: p->turns = (u8)(((f->tr - f->sr) & 3) + 4);
	ld	hl, #0x0007
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	push	bc
	pop	iy
	ld	a, 8 (iy)
	ld	l, c
	ld	h, b
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	sub	a, (hl)
	and	a, #0x03
	add	a, #0x04
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), a
;./tetris1.c:1417: for (i = 0; i < FLY_N; i++, f++, p++)
	inc	-1 (ix)
	ld	hl, #0x0009
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	hl, #0x0008
	add	hl, de
	ex	de, hl
	ld	a, -1 (ix)
	sub	a, #0x12
	jp	c, 00102$
;./tetris1.c:1426: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1434: static void Fly_Draw(void)
;	---------------------------------
; Function Fly_Draw
; ---------------------------------
_Fly_Draw:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-34
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1437: u8 start = 0;
	ld	-10 (ix), #0x00
;./tetris1.c:1439: const Fly* f = g_Fly;
	ld	-5 (ix), #<(_g_Fly)
	ld	-4 (ix), #>(_g_Fly)
;./tetris1.c:1441: for (i = 0; i < FLY_N; i++, f++, start += FLY_GAP)
	ld	-1 (ix), #0x00
	ld	-3 (ix), #0x00
00119$:
;./tetris1.c:1444: t = (u8)(g_FlyT - start);
	ld	a, (_g_FlyT+0)
	sub	a, -10 (ix)
	ld	c, a
;./tetris1.c:1445: if (g_FlyT <= start)
	ld	a, -10 (ix)
	ld	hl, #_g_FlyT
	sub	a, (hl)
	jr	c, 00110$
;./tetris1.c:1446: Fly_Put(f->k0, f->k0, f->sr, f->sx, f->sy);
	ld	c, -5 (ix)
	ld	b, -4 (ix)
	ld	hl, #4
	add	hl, bc
	ld	d, (hl)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	c, -5 (ix)
	ld	b, -4 (ix)
	ld	hl, #5
	add	hl, bc
	ld	b, (hl)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	l, (hl)
	push	de
	inc	sp
	push	af
	inc	sp
	push	bc
	inc	sp
	ld	a, l
	call	_Fly_Put
	jp	00120$
00110$:
;./tetris1.c:1447: else if (t >= FLY_LEN)
	ld	a, c
	sub	a, #0x20
	jr	c, 00107$
;./tetris1.c:1449: Fly_Put(f->k1, f->c1, f->tr, f->tx, f->ty);
	ld	e, -5 (ix)
	ld	d, -4 (ix)
	ld	hl, #7
	add	hl, de
	ld	b, (hl)
	ld	e, -5 (ix)
	ld	d, -4 (ix)
	ld	hl, #6
	add	hl, de
	ld	a, (hl)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	de, #0x0008
	add	hl, de
	ld	e, (hl)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	inc	hl
	inc	hl
	ld	d, (hl)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	inc	hl
	ld	h, (hl)
	push	bc
	push	bc
	inc	sp
	push	af
	inc	sp
	ld	a, e
	push	af
	inc	sp
	ld	l, d
	ld	a, h
	call	_Fly_Put
	pop	bc
;./tetris1.c:1450: if (t == FLY_LEN)
	ld	a, c
	sub	a, #0x20
	jp	nz, 00120$
;./tetris1.c:1451: Sfx_Beep(0x220, 6);
	ld	a, #0x06
	push	af
	inc	sp
	ld	hl, #0x0220
	call	_Sfx_Beep
	jp	00120$
00107$:
;./tetris1.c:1455: FlyPos* p = &g_FlyP[i];
	ld	l, -3 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_FlyP
	add	hl, de
	ex	de, hl
;./tetris1.c:1456: u8 de = (u8)(g_Ease[t] - g_Ease[t - 1]);
	ld	hl, #_g_Ease
	ld	b, #0x00
	add	hl, bc
	ld	l, (hl)
	dec	c
	ld	a, c
	rlca
	sbc	a, a
	ld	b, a
	ld	iy, #_g_Ease
	add	iy, bc
	ld	c, (iy)
	ld	a, l
	sub	a, c
	ld	-2 (ix), a
;./tetris1.c:1458: while (de--)
	push	de
	pop	iy
	ld	-30 (ix), e
	ld	-29 (ix), d
	ld	-9 (ix), e
	ld	-8 (ix), d
00103$:
	ld	a, -2 (ix)
	dec	-2 (ix)
	or	a, a
	jr	z, 00105$
;./tetris1.c:1460: p->x += (i16)p->dx;
	ld	c, e
	ld	b, d
	ld	a, (bc)
	ld	-7 (ix), a
	inc	bc
	ld	a, (bc)
	ld	-6 (ix), a
	dec	bc
	ld	a, 4 (iy)
	ld	l, a
	rlca
	sbc	a, a
	ld	h, a
	ld	a, l
	add	a, -7 (ix)
	ld	l, a
	ld	a, h
	adc	a, -6 (ix)
	ld	h, a
	ld	a, l
	ld	(bc), a
	inc	bc
	ld	a, h
	ld	(bc), a
;./tetris1.c:1461: p->y += (i16)p->dy;
	ld	c, e
	ld	b, d
	inc	bc
	inc	bc
	ld	a, (bc)
	ld	-7 (ix), a
	inc	bc
	ld	a, (bc)
	ld	-6 (ix), a
	dec	bc
	ld	l, -30 (ix)
	ld	h, -29 (ix)
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	l, a
	rlca
	sbc	a, a
	ld	h, a
	ld	a, l
	add	a, -7 (ix)
	ld	l, a
	ld	a, h
	adc	a, -6 (ix)
	ld	h, a
	ld	a, l
	ld	(bc), a
	inc	bc
	ld	a, h
	ld	(bc), a
;./tetris1.c:1462: p->r += p->turns;
	ld	hl, #0x0006
	add	hl, de
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	push	bc
	ld	bc, #0x0007
	add	hl, bc
	pop	bc
	add	a, (hl)
	ld	(bc), a
	jp	00103$
00105$:
;./tetris1.c:1464: fly[n++] = i;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #6
	add	hl, sp
	add	hl, de
	inc	-1 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
00120$:
;./tetris1.c:1441: for (i = 0; i < FLY_N; i++, f++, start += FLY_GAP)
	inc	-3 (ix)
	ld	de, #0x0009
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	a, -10 (ix)
	add	a, #0x03
	ld	-10 (ix), a
	ld	a, -3 (ix)
	sub	a, #0x12
	jp	c, 00119$
;./tetris1.c:1467: while (n--)
00116$:
	ld	a, -1 (ix)
	ld	-2 (ix), a
	dec	-1 (ix)
	ld	a, -2 (ix)
	or	a, a
	jp	z, 00121$
;./tetris1.c:1472: i = fly[n];
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #6
	add	hl, sp
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	a, (hl)
;./tetris1.c:1473: f = &g_Fly[i];
	ld	-4 (ix), a
	ld	c, a
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	a, #<(_g_Fly)
	add	a, -6 (ix)
	ld	-3 (ix), a
	ld	a, #>(_g_Fly)
	adc	a, -5 (ix)
	ld	-2 (ix), a
	ld	a, -3 (ix)
	ld	-10 (ix), a
	ld	a, -2 (ix)
	ld	-9 (ix), a
;./tetris1.c:1474: p = &g_FlyP[i];
	ld	a, -4 (ix)
	ld	-3 (ix), a
	ld	-2 (ix), #0x00
	ld	a, -3 (ix)
	ld	-6 (ix), a
	ld	-5 (ix), #0x00
	ld	b, #0x03
00206$:
	sla	-6 (ix)
	rl	-5 (ix)
	djnz	00206$
	ld	a, #<(_g_FlyP)
	add	a, -6 (ix)
	ld	-3 (ix), a
	ld	a, #>(_g_FlyP)
	adc	a, -5 (ix)
	ld	-2 (ix), a
;./tetris1.c:1475: e = g_Ease[(u8)(g_FlyT - i * FLY_GAP)];
	ld	a, -4 (ix)
	ld	c, a
	add	a, a
	add	a, c
	ld	-6 (ix), a
	ld	a, (_g_FlyT+0)
	ld	-4 (ix), a
	sub	a, -6 (ix)
	ld	-4 (ix), a
	ld	de, #_g_Ease
	ld	l, -4 (ix)
	ld	h, #0x00
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	a, (hl)
	ld	-8 (ix), a
;./tetris1.c:1478: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	a, -3 (ix)
	ld	-34 (ix), a
	ld	a, -2 (ix)
	ld	-33 (ix), a
	ld	a, -3 (ix)
	ld	-6 (ix), a
	ld	a, -2 (ix)
	ld	-5 (ix), a
;./tetris1.c:1477: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -10 (ix)
	ld	-32 (ix), a
	ld	a, -9 (ix)
	ld	-31 (ix), a
	ld	a, -3 (ix)
	ld	-30 (ix), a
	ld	a, -2 (ix)
	ld	-29 (ix), a
;./tetris1.c:1478: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	pop	hl
	push	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-3 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, (hl)
	ld	-6 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-5 (ix), a
;./tetris1.c:1477: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	de, #0x0005
	add	hl, de
	ld	a, (hl)
	ld	-7 (ix), a
	ld	l, -30 (ix)
	ld	h, -29 (ix)
	ld	de, #0x0006
	add	hl, de
	ld	a, (hl)
	ld	-2 (ix), a
;./tetris1.c:1478: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	a, -6 (ix)
	ld	-30 (ix), a
	ld	a, -5 (ix)
	ld	-29 (ix), a
;./tetris1.c:1477: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -2 (ix)
	rlca
	rlca
	rlca
	and	a, #0x07
	ld	-2 (ix), a
;./tetris1.c:1478: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	de, #0x0010
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	de, #0x0010
	ld	l, -30 (ix)
	ld	h, -29 (ix)
	add	hl, de
	ld	-4 (ix), l
	ld	-3 (ix), h
;./tetris1.c:1477: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -7 (ix)
	add	a, -2 (ix)
	ld	-2 (ix), a
;./tetris1.c:1478: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	srl	-5 (ix)
	rr	-6 (ix)
	srl	-5 (ix)
	rr	-6 (ix)
	srl	-5 (ix)
	rr	-6 (ix)
	srl	-5 (ix)
	rr	-6 (ix)
	srl	-5 (ix)
	rr	-6 (ix)
	srl	-3 (ix)
	rr	-4 (ix)
	srl	-3 (ix)
	rr	-4 (ix)
	srl	-3 (ix)
	rr	-4 (ix)
	srl	-3 (ix)
	rr	-4 (ix)
	srl	-3 (ix)
	rr	-4 (ix)
;./tetris1.c:1477: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -2 (ix)
	and	a, #0x03
	ld	-2 (ix), a
;./tetris1.c:1478: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	a, -6 (ix)
	ld	-5 (ix), a
	ld	a, -4 (ix)
	ld	-3 (ix), a
;./tetris1.c:1476: if (e < FLY_LEN / 2)
	ld	a, -8 (ix)
	sub	a, #0x10
	jr	nc, 00114$
;./tetris1.c:1477: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	a, (hl)
	ld	-4 (ix), a
	ld	h, -5 (ix)
	ld	l, -3 (ix)
	push	hl
	ld	a, -2 (ix)
	push	af
	inc	sp
	ld	l, -4 (ix)
	ld	a, -4 (ix)
	call	_Fly_Put
	jp	00116$
00114$:
;./tetris1.c:1480: Fly_Put(f->k1, f->c1, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	inc	hl
	inc	hl
	ld	c, (hl)
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	inc	hl
	ld	a, (hl)
	ld	h, -5 (ix)
	push	hl
	inc	sp
	ld	h, -3 (ix)
	push	hl
	inc	sp
	ld	h, -2 (ix)
	push	hl
	inc	sp
	ld	l, c
	call	_Fly_Put
	jp	00116$
00121$:
;./tetris1.c:1483: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1486: static void Level_Draw(void)
;	---------------------------------
; Function Level_Draw
; ---------------------------------
_Level_Draw:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-8
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1489: u8 n = (u8)(g_StartLevel + 1);
	ld	a, (_g_StartLevel)
	inc	a
	ld	d, a
;./tetris1.c:1492: b[i++] = '<';
	ld	-8 (ix), #0x3c
;./tetris1.c:1493: b[i++] = ' ';
	ld	c, #0x02
	ld	-7 (ix), #0x20
;./tetris1.c:1494: if (n >= 10)
	ld	a, d
	sub	a, #0x0a
	jr	c, 00102$
;./tetris1.c:1496: b[i++] = '1';
	ld	c, #0x03
	ld	-6 (ix), #0x31
;./tetris1.c:1497: n -= 10;
	ld	a, d
	add	a, #0xf6
	ld	d, a
00102$:
;./tetris1.c:1499: b[i++] = (c8)('0' + n);
	ld	e, c
	inc	c
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	a, d
	add	a, #0x30
	ld	(hl), a
;./tetris1.c:1500: b[i++] = ' ';
	ld	e, c
	inc	c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x20
;./tetris1.c:1501: b[i++] = '>';
	ld	e, c
	inc	c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x3e
;./tetris1.c:1502: b[i] = 0;
	ld	e, c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x00
;./tetris1.c:1503: Fill(17, 14, 8, 1, T_BLANK);
	ld	hl, #0x2001
	push	hl
	ld	a, #0x08
	push	af
	inc	sp
	ld	l, #0x0e
	ld	a, #0x11
	call	_Fill
;./tetris1.c:1504: Text(17, 14, b, F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	hl, #1
	add	hl, sp
	push	hl
	ld	l, #0x0e
	ld	a, #0x11
	call	_Text
;./tetris1.c:1505: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1508: static void GoTitle(void)
;	---------------------------------
; Function GoTitle
; ---------------------------------
_GoTitle:
;./tetris1.c:1510: Cls();
	call	_Cls
;./tetris1.c:1511: Logo();
	call	_Logo
;./tetris1.c:1512: TextC(0, 32, 8, "W A V E", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	hl, #___str_11
	push	hl
	ld	a, #0x08
	push	af
	inc	sp
	ld	l, #0x20
	xor	a, a
	call	_TextC
;./tetris1.c:1513: Text(8, 10, "RECORD", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_12
	push	hl
	ld	l, #0x0a
	ld	a, #0x08
	call	_Text
;./tetris1.c:1514: Num(17, 10, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	l, #0x0a
	ld	a, #0x11
	call	_Num
;./tetris1.c:1515: Text(8, 12, "LAST", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_13
	push	hl
	ld	l, #0x0c
	ld	a, #0x08
	call	_Text
;./tetris1.c:1516: Num(17, 12, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	l, #0x0c
	ld	a, #0x11
	call	_Num
;./tetris1.c:1517: Text(8, 14, "LEVEL", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_14
	push	hl
	ld	l, #0x0e
	ld	a, #0x08
	call	_Text
;./tetris1.c:1518: Level_Draw();
	call	_Level_Draw
;./tetris1.c:1519: Text(9, 17, "PRESS", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_15
	push	hl
	ld	l, #0x11
	ld	a, #0x09
	call	_Text
;./tetris1.c:1520: Text(16, 17, "SPACE", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	hl, #___str_16
	push	hl
	ld	l, #0x11
	ld	a, #0x10
	call	_Text
;./tetris1.c:1521: TextC(0, 32, 20, "F1 PAUSE   M MUSIC", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_17
	push	hl
	ld	a, #0x14
	push	af
	inc	sp
	ld	l, #0x20
	xor	a, a
	call	_TextC
;./tetris1.c:1522: Music_Name();
	call	_Music_Name
;./tetris1.c:1523: g_Tick = 0;
;./tetris1.c:1524: g_Paused = 0;
	xor	a, a
	ld	(#_g_Tick), a
	ld	(#_g_Paused), a
;./tetris1.c:1525: g_State = ST_TITLE;
	xor	a, a
	ld	(#_g_State), a
;./tetris1.c:1526: Music_Play();
;./tetris1.c:1527: }
	jp	_Music_Play
___str_11:
	.ascii "W A V E"
	.db 0x00
___str_12:
	.ascii "RECORD"
	.db 0x00
___str_13:
	.ascii "LAST"
	.db 0x00
___str_14:
	.ascii "LEVEL"
	.db 0x00
___str_15:
	.ascii "PRESS"
	.db 0x00
___str_16:
	.ascii "SPACE"
	.db 0x00
___str_17:
	.ascii "F1 PAUSE   M MUSIC"
	.db 0x00
;./tetris1.c:1532: static void GoFly(void)
;	---------------------------------
; Function GoFly
; ---------------------------------
_GoFly:
;./tetris1.c:1534: Fill(0, FLY_ROWS, 32, FOOT_Y - FLY_ROWS, T_BLANK);
	ld	hl, #0x2003
	push	hl
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0x14
	xor	a, a
	call	_Fill
;./tetris1.c:1537: g_EyeLast = C_DRED;
	ld	hl, #_g_EyeLast
	ld	(hl), #0x06
;./tetris1.c:1538: Tile_Color(T_EYE, C_DRED);
	ld	l, #0x06
	ld	a, #0x13
	call	_Tile_Color
;./tetris1.c:1540: Fly_Init();
	call	_Fly_Init
;./tetris1.c:1541: g_FlyT = 0;
	xor	a, a
	ld	(#_g_FlyT), a
;./tetris1.c:1542: g_State = ST_FLY;
	ld	hl, #_g_State
	ld	(hl), #0x01
;./tetris1.c:1543: }
	ret
;./tetris1.c:1546: static void GoPlay(void)
;	---------------------------------
; Function GoPlay
; ---------------------------------
_GoPlay:
;./tetris1.c:1550: for (i = 0; i < 200; i++)
	ld	bc, #0x0000
00105$:
;./tetris1.c:1551: g_Field[i] = 0;
	ld	hl, #_g_Field
	add	hl, bc
	ld	(hl), #0x00
;./tetris1.c:1550: for (i = 0; i < 200; i++)
	inc	bc
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xc8
	ld	a, d
	sbc	a, #0x00
	jr	c, 00105$
;./tetris1.c:1552: g_Level = g_StartLevel;
	ld	a, (_g_StartLevel+0)
	ld	(#_g_Level), a
;./tetris1.c:1553: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;./tetris1.c:1554: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;./tetris1.c:1555: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
;./tetris1.c:1556: for (i = 0; i < 7; i++)
	ld	bc, #_g_Stat+0
	ld	de, #0x0000
00107$:
;./tetris1.c:1557: g_Stat[i] = 0;
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
;./tetris1.c:1556: for (i = 0; i < 7; i++)
	inc	de
	ld	l, e
	ld	h, d
	ld	a, l
	sub	a, #0x07
	ld	a, h
	sbc	a, #0x00
	jr	c, 00107$
;./tetris1.c:1558: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;./tetris1.c:1559: g_Paused = 0;
	xor	a, a
	ld	(#_g_Paused), a
;./tetris1.c:1560: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;./tetris1.c:1561: Cls();
	call	_Cls
;./tetris1.c:1562: Header();
	call	_Header
;./tetris1.c:1563: Frame();
	call	_Frame
;./tetris1.c:1564: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;./tetris1.c:1565: Spawn();
	call	_Spawn
;./tetris1.c:1566: if (g_State != ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
	jp	z, _Hud
;./tetris1.c:1567: return;
;./tetris1.c:1568: Hud();
;./tetris1.c:1569: }
	ret
;./tetris1.c:1572: static void GoOver(void)
;	---------------------------------
; Function GoOver
; ---------------------------------
_GoOver:
;./tetris1.c:1574: u8 record = (g_Score > g_Hi);
	ld	hl, #_g_Hi
	ld	a, (hl)
	ld	iy, #_g_Score
	sub	a, 0 (iy)
	inc	hl
	ld	a, (hl)
	sbc	a, 1 (iy)
	inc	hl
	ld	a, (hl)
	sbc	a, 2 (iy)
	inc	hl
	ld	a, (hl)
	sbc	a, 3 (iy)
	ld	a, #0x00
	rla
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:70: inline void WaveGame_Fade(u8 sec) { g_PortWaveGame = WAVEGAME_CMD_FADE | (sec & 0b00001111); }
	ld	a, #0x02
	out	(_g_PortWaveGame), a
;./tetris1.c:1577: g_WaveHold = 0;
;./tetris1.c:1578: g_Paused = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
	ld	(#_g_Paused), a
;./tetris1.c:1579: if (record)
	ld	a, c
	or	a, a
	jr	z, 00102$
;./tetris1.c:1581: g_Hi = g_Score;
	push	bc
	ld	de, #_g_Hi
	ld	hl, #_g_Score
	ld	bc, #4
	ldir
;./tetris1.c:1582: Num(LEFT_X, 6, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	l, #0x06
	ld	a, #0x01
	call	_Num
	pop	bc
00102$:
;./tetris1.c:1584: Well_Band(7, record ? 7 : 4);
	ld	a, c
	or	a, a
	ld	l, #0x07
	jr	nz, 00109$
	ld	l, #0x04
00109$:
	push	bc
	ld	a, #0x07
	call	_Well_Band
;./tetris1.c:1585: WellText(8, "END OF", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	de, #___str_18
	ld	a, #0x08
	call	_WellText
;./tetris1.c:1586: WellText(9, "GAME", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	de, #___str_19
	ld	a, #0x09
	call	_WellText
	pop	bc
;./tetris1.c:1587: if (record)
	ld	a, c
	or	a, a
	jr	z, 00104$
;./tetris1.c:1589: WellText(11, "NEW", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #___str_20
	ld	a, #0x0b
	call	_WellText
;./tetris1.c:1590: WellText(12, "RECORD", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #___str_21
	ld	a, #0x0c
	call	_WellText
00104$:
;./tetris1.c:1592: Fill(0, FOOT_Y, 32, 1, T_BLANK);
	ld	hl, #0x2001
	push	hl
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0x17
	xor	a, a
	call	_Fill
;./tetris1.c:1593: TextC(0, 32, FOOT_Y, "SPACE CONTINUES", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	hl, #___str_22
	push	hl
	ld	a, #0x17
	push	af
	inc	sp
	ld	l, #0x20
	xor	a, a
	call	_TextC
;./tetris1.c:1594: g_State = ST_OVER;
	ld	hl, #_g_State
	ld	(hl), #0x04
;./tetris1.c:1595: }
	ret
___str_18:
	.ascii "END OF"
	.db 0x00
___str_19:
	.ascii "GAME"
	.db 0x00
___str_20:
	.ascii "NEW"
	.db 0x00
___str_21:
	.ascii "RECORD"
	.db 0x00
___str_22:
	.ascii "SPACE CONTINUES"
	.db 0x00
;./tetris1.c:1603: static void Input_Read(void)
;	---------------------------------
; Function Input_Read
; ---------------------------------
_Input_Read:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-11
	add	hl, sp
	ld	sp, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/joystick.h:157: u8 in = ~Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
	cpl
;./tetris1.c:1606: u8 dir = Joystick_GetDirection(JOY_PORT_1);
	and	a, #0x0f
	ld	c, a
	ld	b, c
;./tetris1.c:1607: u8 left = Keyboard_IsKeyPressed(KEY_LEFT) || (dir & JOY_INPUT_DIR_LEFT);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x10
	jr	z, 00120$
	ld	a, c
	rrca
	rrca
	and	a,#0x01
	jr	z, 00121$
00120$:
	ld	a, #0x01
00121$:
	ld	-11 (ix), a
;./tetris1.c:1608: u8 right = Keyboard_IsKeyPressed(KEY_RIGHT) || (dir & JOY_INPUT_DIR_RIGHT);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	jr	z, 00123$
	ld	a, b
	rrca
	rrca
	rrca
	and	a, #0x01
	jr	nz, 00123$
	ld	e, a
	jp	00124$
00123$:
	ld	e, #0x01
00124$:
;./tetris1.c:1609: u8 down = Keyboard_IsKeyPressed(KEY_DOWN) || (dir & JOY_INPUT_DIR_DOWN);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x40
	jr	z, 00126$
	ld	a, b
	rrca
	and	a, #0x01
	jr	nz, 00126$
	ld	c, a
	jp	00127$
00126$:
	ld	c, #0x01
00127$:
;./tetris1.c:1610: u8 up = Keyboard_IsKeyPressed(KEY_UP) || (dir & JOY_INPUT_DIR_UP);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	jr	z, 00129$
	ld	a, b
	and	a,#0x01
	jr	z, 00130$
00129$:
	ld	a, #0x01
00130$:
	ld	-10 (ix), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;./tetris1.c:1611: u8 joy = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_A);
	and	a, #0x10
	ld	a, #0x01
	jr	z, 00396$
	xor	a, a
00396$:
	ld	-9 (ix), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;./tetris1.c:1612: u8 joy2 = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_B);
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00398$
	xor	a, a
00398$:
	ld	-8 (ix), a
;./tetris1.c:1613: u8 graph = Keyboard_IsKeyPressed(KEY_GRAPH);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00400$
	xor	a, a
00400$:
	ld	-7 (ix), a
;./tetris1.c:1614: u8 space = Keyboard_IsKeyPressed(KEY_SPACE);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x01
	ld	a, #0x01
	jr	z, 00402$
	xor	a, a
00402$:
	ld	-6 (ix), a
;./tetris1.c:1615: u8 f1 = Keyboard_IsKeyPressed(KEY_F1);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00404$
	xor	a, a
00404$:
	ld	-5 (ix), a
;./tetris1.c:1616: u8 esc = Keyboard_IsKeyPressed(KEY_ESC);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00406$
	xor	a, a
00406$:
	ld	-4 (ix), a
;./tetris1.c:1617: u8 m = Keyboard_IsKeyPressed(KEY_M);
	ld	l, #0x04
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00408$
	xor	a, a
00408$:
	ld	-3 (ix), a
;./tetris1.c:1618: u8 ret = Keyboard_IsKeyPressed(KEY_RETURN);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	ld	a, #0x01
	jr	z, 00410$
	xor	a, a
00410$:
	ld	-2 (ix), a
;./tetris1.c:1619: u8 k1 = Keyboard_IsKeyPressed(KEY_1);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x02
	ld	a, #0x01
	jr	z, 00412$
	xor	a, a
00412$:
	ld	-1 (ix), a
;./tetris1.c:1620: u8 k2 = Keyboard_IsKeyPressed(KEY_2);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00414$
	xor	a, a
00414$:
	ld	d, a
;./tetris1.c:1621: u8 k3 = Keyboard_IsKeyPressed(KEY_3);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x08
	ld	a, #0x01
	jr	z, 00416$
	xor	a, a
00416$:
	ld	b, a
;./tetris1.c:1623: g_HoldLeft = left;
	ld	a, -11 (ix)
	ld	(#_g_HoldLeft), a
;./tetris1.c:1624: g_HoldRight = right;
	ld	hl, #_g_HoldRight
	ld	(hl), e
;./tetris1.c:1625: g_HoldDown = down;
	ld	hl, #_g_HoldDown
	ld	(hl), c
;./tetris1.c:1626: g_EdgeLeft = left && !pLeft;
	ld	a, -11 (ix)
	or	a, a
	jr	z, 00131$
	ld	a, (_Input_Read_pLeft_10000_1078+0)
	or	a, a
	jr	z, 00132$
00131$:
	xor	a, a
	jp	00133$
00132$:
	ld	a, #0x01
00133$:
	ld	(#_g_EdgeLeft), a
;./tetris1.c:1627: g_EdgeRight = right && !pRight;
	ld	a, e
	or	a, a
	jr	z, 00134$
	ld	a, (_Input_Read_pRight_10000_1078+0)
	or	a, a
	jr	z, 00135$
00134$:
	xor	a, a
	jp	00136$
00135$:
	ld	a, #0x01
00136$:
	ld	(#_g_EdgeRight), a
;./tetris1.c:1628: g_EdgeDown = down && !pDown;
	ld	a, c
	or	a, a
	jr	z, 00137$
	ld	a, (_Input_Read_pDown_10000_1078+0)
	or	a, a
	jr	z, 00138$
00137$:
	xor	a, a
	jp	00139$
00138$:
	ld	a, #0x01
00139$:
	ld	(#_g_EdgeDown), a
;./tetris1.c:1629: g_EdgeRot = (up && !pUp) || (space && !pSpace) || (joy && !pJoy);
	ld	a, -10 (ix)
	or	a, a
	jr	z, 00148$
	ld	a, (_Input_Read_pUp_10000_1078+0)
	or	a, a
	jr	z, 00141$
00148$:
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00145$
	ld	a, (_Input_Read_pSpace_10000_1078+0)
	or	a, a
	jr	z, 00141$
00145$:
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00140$
	ld	a, (_Input_Read_pJoy_10000_1078+0)
	or	a, a
	jr	z, 00141$
00140$:
	xor	a, a
	jp	00142$
00141$:
	ld	a, #0x01
00142$:
	ld	(#_g_EdgeRot), a
;./tetris1.c:1630: g_EdgeRotL = (graph && !pGraph) || (joy2 && !pJoy2);
	ld	a, -7 (ix)
	or	a, a
	jr	z, 00160$
	ld	a, (_Input_Read_pGraph_10000_1078+0)
	or	a, a
	jr	z, 00156$
00160$:
	ld	a, -8 (ix)
	or	a, a
	jr	z, 00155$
	ld	a, (_Input_Read_pJoy2_10000_1078+0)
	or	a, a
	jr	z, 00156$
00155$:
	xor	a, a
	jp	00157$
00156$:
	ld	a, #0x01
00157$:
	ld	(#_g_EdgeRotL), a
;./tetris1.c:1631: g_EdgeSpace = space && !pSpace;
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00164$
	ld	a, (_Input_Read_pSpace_10000_1078+0)
	or	a, a
	jr	z, 00165$
00164$:
	xor	a, a
	jp	00166$
00165$:
	ld	a, #0x01
00166$:
	ld	(#_g_EdgeSpace), a
;./tetris1.c:1632: g_EdgeJoy = joy && !pJoy;
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00167$
	ld	a, (_Input_Read_pJoy_10000_1078+0)
	or	a, a
	jr	z, 00168$
00167$:
	xor	a, a
	jp	00169$
00168$:
	ld	a, #0x01
00169$:
	ld	(#_g_EdgeJoy), a
;./tetris1.c:1633: g_EdgeF1 = f1 && !pF1;
	ld	a, -5 (ix)
	or	a, a
	jr	z, 00170$
	ld	a, (_Input_Read_pF1_10000_1078+0)
	or	a, a
	jr	z, 00171$
00170$:
	xor	a, a
	jp	00172$
00171$:
	ld	a, #0x01
00172$:
	ld	(#_g_EdgeF1), a
;./tetris1.c:1634: g_EdgeEsc = esc && !pEsc;
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00173$
	ld	a, (_Input_Read_pEsc_10000_1078+0)
	or	a, a
	jr	z, 00174$
00173$:
	xor	a, a
	jp	00175$
00174$:
	ld	a, #0x01
00175$:
	ld	(#_g_EdgeEsc), a
;./tetris1.c:1635: g_EdgeM = m && !pM;
	ld	a, -3 (ix)
	or	a, a
	jr	z, 00176$
	ld	a, (_Input_Read_pM_10000_1078+0)
	or	a, a
	jr	z, 00177$
00176$:
	xor	a, a
	jp	00178$
00177$:
	ld	a, #0x01
00178$:
	ld	(#_g_EdgeM), a
;./tetris1.c:1636: g_EdgeRet = ret && !pRet;
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00179$
	ld	a, (_Input_Read_pRet_10000_1078+0)
	or	a, a
	jr	z, 00180$
00179$:
	xor	a, a
	jp	00181$
00180$:
	ld	a, #0x01
00181$:
	ld	(#_g_EdgeRet), a
;./tetris1.c:1637: g_Edge1 = k1 && !p1;
	ld	a, -1 (ix)
	or	a, a
	jr	z, 00182$
	ld	a, (_Input_Read_p1_10000_1078+0)
	or	a, a
	jr	z, 00183$
00182$:
	xor	a, a
	jp	00184$
00183$:
	ld	a, #0x01
00184$:
	ld	(#_g_Edge1), a
;./tetris1.c:1638: g_Edge2 = k2 && !p2;
	ld	a, d
	or	a, a
	jr	z, 00185$
	ld	a, (_Input_Read_p2_10000_1078+0)
	or	a, a
	jr	z, 00186$
00185$:
	xor	a, a
	jp	00187$
00186$:
	ld	a, #0x01
00187$:
	ld	(#_g_Edge2), a
;./tetris1.c:1639: g_Edge3 = k3 && !p3;
	ld	a, b
	or	a, a
	jr	z, 00188$
	ld	a, (_Input_Read_p3_10000_1078+0)
	or	a, a
	jr	z, 00189$
00188$:
	xor	a, a
	jp	00190$
00189$:
	ld	a, #0x01
00190$:
	ld	(#_g_Edge3), a
;./tetris1.c:1640: pLeft = left;
	ld	a, -11 (ix)
	ld	(#_Input_Read_pLeft_10000_1078), a
;./tetris1.c:1641: pRight = right;
	ld	hl, #_Input_Read_pRight_10000_1078
	ld	(hl), e
;./tetris1.c:1642: pDown = down;
	ld	hl, #_Input_Read_pDown_10000_1078
	ld	(hl), c
;./tetris1.c:1643: pUp = up;
	ld	a, -10 (ix)
	ld	(#_Input_Read_pUp_10000_1078), a
;./tetris1.c:1644: pJoy = joy;
	ld	a, -9 (ix)
	ld	(#_Input_Read_pJoy_10000_1078), a
;./tetris1.c:1645: pJoy2 = joy2;
	ld	a, -8 (ix)
	ld	(#_Input_Read_pJoy2_10000_1078), a
;./tetris1.c:1646: pGraph = graph;
	ld	a, -7 (ix)
	ld	(#_Input_Read_pGraph_10000_1078), a
;./tetris1.c:1647: pSpace = space;
	ld	a, -6 (ix)
	ld	(#_Input_Read_pSpace_10000_1078), a
;./tetris1.c:1648: pF1 = f1;
	ld	a, -5 (ix)
	ld	(#_Input_Read_pF1_10000_1078), a
;./tetris1.c:1649: pEsc = esc;
	ld	a, -4 (ix)
	ld	(#_Input_Read_pEsc_10000_1078), a
;./tetris1.c:1650: pM = m;
	ld	a, -3 (ix)
	ld	(#_Input_Read_pM_10000_1078), a
;./tetris1.c:1651: pRet = ret;
	ld	a, -2 (ix)
	ld	(#_Input_Read_pRet_10000_1078), a
;./tetris1.c:1652: p1 = k1;
	ld	a, -1 (ix)
	ld	(#_Input_Read_p1_10000_1078), a
;./tetris1.c:1653: p2 = k2;
	ld	hl, #_Input_Read_p2_10000_1078
	ld	(hl), d
;./tetris1.c:1654: p3 = k3;
	ld	hl, #_Input_Read_p3_10000_1078
	ld	(hl), b
;./tetris1.c:1655: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1658: static void Pause_Toggle(void)
;	---------------------------------
; Function Pause_Toggle
; ---------------------------------
_Pause_Toggle:
;./tetris1.c:1660: g_Paused = !g_Paused;
	ld	a, (_g_Paused+0)
	sub	a, #0x01
	ld	a, #0x00
	rla
	ld	(#_g_Paused), a
;./tetris1.c:1661: if (g_Paused)
	ld	a, (_g_Paused+0)
	or	a, a
	jr	z, 00109$
;./tetris1.c:1663: if (!g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { g_PortWaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_g_PortWaveGame), a
;./tetris1.c:1666: g_WaveHold = 1;
	ld	hl, #_g_WaveHold
	ld	(hl), #0x01
00102$:
;./tetris1.c:1669: Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
	ld	hl, #0x1014
	push	hl
	ld	a, #0x0a
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x0b
	call	_Fill
;./tetris1.c:1670: Well_Band(8, 3);
	ld	l, #0x03
	ld	a, #0x08
	call	_Well_Band
;./tetris1.c:1671: WellText(9, "PAUSE", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #___str_23
	ld	a, #0x09
	call	_WellText
	ret
00109$:
;./tetris1.c:1675: if (g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	z, 00104$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { g_PortWaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_g_PortWaveGame), a
;./tetris1.c:1678: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
00104$:
;./tetris1.c:1680: Field_Paint();
	call	_Field_Paint
;./tetris1.c:1681: if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jp	z, _FlashLines
;./tetris1.c:1682: FlashLines();
;./tetris1.c:1684: DrawActive(TRUE);
	ld	a, #0x01
;./tetris1.c:1686: }
	jp	_DrawActive
___str_23:
	.ascii "PAUSE"
	.db 0x00
;./tetris1.c:1689: static void Play_Keys(void)
;	---------------------------------
; Function Play_Keys
; ---------------------------------
_Play_Keys:
;./tetris1.c:1691: if (g_EdgeEsc)
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;./tetris1.c:1693: GoTitle();
;./tetris1.c:1694: return;
	jp	nz, _GoTitle
;./tetris1.c:1696: if (g_EdgeF1)
	ld	a, (_g_EdgeF1+0)
	or	a, a
	jp	z, _Song_Keys
;./tetris1.c:1697: Pause_Toggle();
	call	_Pause_Toggle
;./tetris1.c:1698: Song_Keys();
;./tetris1.c:1699: }
	jp	_Song_Keys
;./tetris1.c:1702: static void Title_Frame(void)
;	---------------------------------
; Function Title_Frame
; ---------------------------------
_Title_Frame:
;./tetris1.c:1704: Song_Keys();
	call	_Song_Keys
;./tetris1.c:1705: if (g_EdgeLeft && g_StartLevel)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00105$
	ld	a, (_g_StartLevel+0)
	or	a, a
	jr	z, 00105$
;./tetris1.c:1707: g_StartLevel--;
	ld	hl, #_g_StartLevel
	dec	(hl)
;./tetris1.c:1708: Level_Draw();
	call	_Level_Draw
;./tetris1.c:1709: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
	jp	00106$
00105$:
;./tetris1.c:1711: else if (g_EdgeRight && (g_StartLevel < 9))
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00106$
	ld	a, (_g_StartLevel+0)
	sub	a, #0x09
	jr	nc, 00106$
;./tetris1.c:1713: g_StartLevel++;
	ld	hl, #_g_StartLevel
	inc	(hl)
;./tetris1.c:1714: Level_Draw();
	call	_Level_Draw
;./tetris1.c:1715: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
00106$:
;./tetris1.c:1718: g_Tick++;
	ld	hl, #_g_Tick
	inc	(hl)
;./tetris1.c:1719: if (!(g_Tick & 31))
	ld	a, (_g_Tick)
	ld	c, a
	and	a, #0x1f
	jr	nz, 00112$
;./tetris1.c:1721: if (g_Tick & 32)
	bit	5, c
	jr	z, 00109$
;./tetris1.c:1722: Fill(16, 17, 6, 1, T_BLANK);
	ld	hl, #0x2001
	push	hl
	ld	a, #0x06
	push	af
	inc	sp
	ld	l, #0x11
	ld	a, #0x10
	call	_Fill
	jp	00112$
00109$:
;./tetris1.c:1724: Text(16, 17, "SPACE", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	hl, #___str_24
	push	hl
	ld	l, #0x11
	ld	a, #0x10
	call	_Text
00112$:
;./tetris1.c:1726: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jp	nz, _GoFly
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jp	nz, _GoFly
	ld	a, (_g_EdgeRet+0)
	or	a, a
;./tetris1.c:1727: GoFly();
	jp	nz, _GoFly
;./tetris1.c:1728: }
	ret
___str_24:
	.ascii "SPACE"
	.db 0x00
;./tetris1.c:1774: static void Fly_Lights(u8 s)
;	---------------------------------
; Function Fly_Lights
; ---------------------------------
_Fly_Lights:
	dec	sp
	ld	iy, #0
	add	iy, sp
;./tetris1.c:1778: if (s < FLY_EYE_HOLD)
	ld	0 (iy), a
	sub	a, #0x50
	jr	nc, 00102$
;./tetris1.c:1779: c = g_EyeCol[g_FlyT & 15];
	ld	bc, #_g_EyeCol+0
	ld	a, (_g_FlyT)
	and	a, #0x0f
	ld	l, a
	ld	h, #0x00
	add	hl, bc
	ld	c, (hl)
	jp	00103$
00102$:
;./tetris1.c:1782: s -= FLY_EYE_HOLD;
	ld	hl, #0
	add	hl, sp
	ld	a, (hl)
	add	a, #0xb0
;./tetris1.c:1783: c = (s < 5) ? C_LRED : (s < 10) ? C_RED : (s < 15) ? C_DRED : C_PAGE;
	cp	a, #0x05
	jr	nc, 00108$
	ld	c, #0x09
	jp	00109$
00108$:
	cp	a, #0x0a
	jr	nc, 00110$
	ld	c, #0x08
	jp	00111$
00110$:
	sub	a, #0x0f
	jr	nc, 00112$
	ld	c, #0x06
	jp	00113$
00112$:
	ld	c, #0x01
00113$:
00111$:
00109$:
00103$:
;./tetris1.c:1786: g_Scr[(FLY_EYE_Y << 5) + FLY_EYE_X] = T_EYE;
	ld	hl, #_g_Scr+398
	ld	(hl), #0x13
;./tetris1.c:1787: if (c != g_EyeLast)
	ld	a, (_g_EyeLast)
	sub	a, c
	jr	z, 00106$
;./tetris1.c:1789: g_EyeLast = c;
	ld	hl, #_g_EyeLast
	ld	(hl), c
;./tetris1.c:1790: Tile_Color(T_EYE, c);
	ld	l, c
	ld	a, #0x13
	inc	sp
	jp	_Tile_Color
00106$:
;./tetris1.c:1792: }
	inc	sp
	ret
_g_EyeCol:
	.db #0x06	; 6
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0x08	; 8
	.db #0x06	; 6
	.db #0x01	; 1
	.db #0x06	; 6
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0x08	; 8
;./tetris1.c:1797: static void Drop_Init(void)
;	---------------------------------
; Function Drop_Init
; ---------------------------------
_Drop_Init:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-29
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1801: const Fly* f = g_Fly;
	ld	-5 (ix), #<(_g_Fly)
	ld	-4 (ix), #>(_g_Fly)
;./tetris1.c:1802: FlyPos* p = g_FlyP;
	ld	-3 (ix), #<(_g_FlyP)
	ld	-2 (ix), #>(_g_FlyP)
;./tetris1.c:1804: for (i = 0; i < FLY_N; i++, f++, p++)
	ld	-1 (ix), #0x00
00115$:
;./tetris1.c:1806: const u8* o = g_ShapeOff[f->k1][f->tr];
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_g_ShapeOff)
	ld	c, a
	ld	a, h
	adc	a, #>(_g_ShapeOff)
	ld	b, a
	ld	e, -5 (ix)
	ld	d, -4 (ix)
	ld	hl, #8
	add	hl, de
	ld	a, (hl)
	add	a, a
	add	a, a
	add	a, c
	ld	c, a
	ld	a, #0x00
	adc	a, b
	ld	-7 (ix), c
	ld	-6 (ix), a
;./tetris1.c:1807: u8 b = 0;
	ld	-9 (ix), #0x00
;./tetris1.c:1809: p->x = f->tx;
	ld	c, -3 (ix)
	ld	b, -2 (ix)
	ld	e, -5 (ix)
	ld	d, -4 (ix)
	ld	hl, #6
	add	hl, de
	ld	a, (hl)
	ld	(bc), a
	inc	bc
	xor	a, a
	ld	(bc), a
;./tetris1.c:1810: p->y = f->ty;
	ld	c, -3 (ix)
	ld	b, -2 (ix)
	inc	bc
	inc	bc
	ld	e, -5 (ix)
	ld	d, -4 (ix)
	ld	hl, #7
	add	hl, de
	ld	a, (hl)
	ld	(bc), a
	inc	bc
	xor	a, a
	ld	(bc), a
;./tetris1.c:1811: p->r = 1;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	de, #0x0006
	add	hl, de
	ld	(hl), #0x01
;./tetris1.c:1812: for (j = 0; j < 4; j++)
	ld	c, #0x00
00113$:
;./tetris1.c:1813: if ((o[j] >> 5) > b)
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	b, #0x00
	add	hl, bc
	ld	a, (hl)
	rlca
	rlca
	rlca
	and	a, #0x07
	ld	b, a
	ld	a, -9 (ix)
	sub	a, b
	jr	nc, 00114$
;./tetris1.c:1814: b = (u8)(o[j] >> 5);
	ld	-9 (ix), b
00114$:
;./tetris1.c:1812: for (j = 0; j < 4; j++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00113$
;./tetris1.c:1815: bot[i] = (u8)(f->ty + b);
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	ld	-8 (ix), l
	ld	-7 (ix), h
	ld	a, -5 (ix)
	ld	-29 (ix), a
	ld	a, -4 (ix)
	ld	-28 (ix), a
	pop	hl
	push	hl
	ld	de, #0x0007
	add	hl, de
	ld	a, (hl)
	ld	-6 (ix), a
	ld	a, -9 (ix)
	add	a, -6 (ix)
	ld	-6 (ix), a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	a, -6 (ix)
	ld	(hl), a
;./tetris1.c:1804: for (i = 0; i < FLY_N; i++, f++, p++)
	inc	-1 (ix)
	ld	de, #0x0009
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	de, #0x0008
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	a, -1 (ix)
	sub	a, #0x12
	jp	c, 00115$
;./tetris1.c:1818: for (j = 0; j < FLY_N; j++)
	ld	-3 (ix), #0x00
	ld	-2 (ix), #0x12
00121$:
;./tetris1.c:1820: u8 best = 0xFF, bi = 0;
	ld	-7 (ix), #0xff
	ld	-6 (ix), #0x00
;./tetris1.c:1822: for (i = 0; i < FLY_N; i++)
	ld	-1 (ix), #0x00
00117$:
;./tetris1.c:1824: if ((bot[i] != 0xFF) && ((best == 0xFF) || (bot[i] > best)))
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	c, (hl)
	ld	a, c
	inc	a
	jr	z, 00118$
	ld	a, -7 (ix)
	inc	a
	jr	z, 00105$
	ld	a, -7 (ix)
	sub	a, c
	jr	nc, 00118$
00105$:
;./tetris1.c:1826: best = bot[i];
	ld	-7 (ix), c
;./tetris1.c:1827: bi = i;
	ld	a, -1 (ix)
	ld	-6 (ix), a
00118$:
;./tetris1.c:1822: for (i = 0; i < FLY_N; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x12
	jr	c, 00117$
;./tetris1.c:1830: bot[bi] = 0xFF;
	ld	e, -6 (ix)
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	(hl), #0xff
;./tetris1.c:1831: if (bi != FLY_TWIN)
	ld	a, -6 (ix)
	sub	a, #0x03
	jr	z, 00111$
;./tetris1.c:1832: g_DropOrd[n++] = bi;
	ld	a, #<(_g_DropOrd)
	add	a, -3 (ix)
	ld	-5 (ix), a
	ld	a, #>(_g_DropOrd)
	adc	a, #0x00
	ld	-4 (ix), a
	inc	-3 (ix)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	a, -6 (ix)
	ld	(hl), a
00111$:
	dec	-2 (ix)
	jr	nz, 00121$
;./tetris1.c:1818: for (j = 0; j < FLY_N; j++)
;./tetris1.c:1834: g_DropT = 0;
;./tetris1.c:1835: g_DropRest = 0;
	xor	a, a
	ld	(#_g_DropT), a
	ld	(#_g_DropRest), a
;./tetris1.c:1836: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1841: static bool Drop_Step(void)
;	---------------------------------
; Function Drop_Step
; ---------------------------------
_Drop_Step:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-11
	add	hl, sp
	ld	sp, hl
;./tetris1.c:1843: u8 i, j, moved = FALSE;
	ld	-9 (ix), #0x00
;./tetris1.c:1847: Mem_Set(T_BLANK, g_Scr, 32 * FLY_FLOOR);
	ld	hl, #_g_Scr
	ld	(hl), #0x20
	ld	e, l
	ld	d, h
	inc	de
	ld	bc, #0x02df
	ldir
;./tetris1.c:1848: for (i = 0; i < FLY_N - 1; i++)
	ld	c, #0x00
00116$:
;./tetris1.c:1850: j = g_DropOrd[i];
	ld	l, c
	ld	h, #0x00
	ld	de, #_g_DropOrd
	add	hl, de
	ld	b, (hl)
;./tetris1.c:1851: f = &g_Fly[j];
	ld	e, b
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	iy, #_g_Fly
	ex	de, hl
	add	iy, de
;./tetris1.c:1852: p = &g_FlyP[j];
	ld	l, b
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_FlyP
	add	hl, de
;./tetris1.c:1853: Fly_Put(f->k1, f->c1, f->tr, (u8)p->x, (u8)p->y);
	ld	e, l
	ld	d, h
	inc	hl
	inc	hl
	ld	b, (hl)
	ld	a, (de)
	push	iy
	pop	de
	ld	hl, #8
	add	hl, de
	ld	d, (hl)
	push	iy
	pop	hl
	inc	hl
	inc	hl
	ld	e, (hl)
	push	iy
	pop	hl
	inc	hl
	ld	h, (hl)
	push	bc
	push	bc
	inc	sp
	push	af
	inc	sp
	push	de
	inc	sp
	ld	l, e
	ld	a, h
	call	_Fly_Put
	pop	bc
;./tetris1.c:1848: for (i = 0; i < FLY_N - 1; i++)
	inc	c
	ld	a, c
	sub	a, #0x11
	jr	c, 00116$
;./tetris1.c:1855: for (i = 0; i < FLY_N - 1; i++)
	ld	-4 (ix), #0x00
00124$:
;./tetris1.c:1859: u8 ok = TRUE;
	ld	c, #0x01
;./tetris1.c:1861: if (g_DropT < i * FLY_DROP_GAP)
	ld	l, -4 (ix)
	ld	h, #0x00
	add	hl, hl
	ld	a, (_g_DropT+0)
	sub	a, l
	jp	c, 00115$
;./tetris1.c:1863: j = g_DropOrd[i];
	ld	l, -4 (ix)
	ld	h, #0x00
	ld	de, #_g_DropOrd
	add	hl, de
	ld	b, (hl)
;./tetris1.c:1864: f = &g_Fly[j];
	ld	e, b
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	de, #_g_Fly
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
;./tetris1.c:1865: p = &g_FlyP[j];
	ld	h, #0x00
	ld	l, b
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_FlyP
	add	hl, de
;./tetris1.c:1866: q = g_Scr + ((u16)p->y << 5) + p->x;
	ld	e,l
	ld	b,h
	inc	hl
	inc	hl
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_g_Scr)
	ld	-2 (ix), a
	ld	a, h
	adc	a, #>(_g_Scr)
	ld	-1 (ix), a
	ld	l, e
	ld	h, b
	ld	a, (hl)
	inc	hl
	ld	l, (hl)
	add	a, -2 (ix)
	ld	d, a
	ld	a, l
	adc	a, -1 (ix)
	ld	-3 (ix), d
	ld	-2 (ix), a
;./tetris1.c:1867: o = g_ShapeOff[f->k1][f->tr];
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_g_ShapeOff)
	ld	-8 (ix), a
	ld	a, h
	adc	a, #>(_g_ShapeOff)
	ld	-7 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	push	bc
	ld	bc, #0x0008
	add	hl, bc
	pop	bc
	ld	a, (hl)
	add	a, a
	add	a, a
	add	a, -8 (ix)
	ld	d, a
	ld	a, #0x00
	adc	a, -7 (ix)
	ld	-8 (ix), d
	ld	-7 (ix), a
;./tetris1.c:1868: for (j = 0; j < 4; j++)
	ld	d, #0x00
00118$:
;./tetris1.c:1869: q[o[j]] = T_BLANK;
	ld	a, d
	add	a, -8 (ix)
	ld	l, a
	ld	a, #0x00
	adc	a, -7 (ix)
	ld	h, a
	ld	a, (hl)
	add	a, -3 (ix)
	ld	l, a
	ld	a, #0x00
	adc	a, -2 (ix)
	ld	h, a
	ld	(hl), #0x20
;./tetris1.c:1868: for (j = 0; j < 4; j++)
	inc	d
	ld	a, d
	sub	a, #0x04
	jr	c, 00118$
;./tetris1.c:1870: for (j = 0; j < 4; j++)
	ld	d, #0x00
00120$:
;./tetris1.c:1872: u8* c = q + o[j] + 32;
	ld	a, -8 (ix)
	add	a, d
	ld	l, a
	ld	a, -7 (ix)
	adc	a, #0x00
	ld	h, a
	ld	a, (hl)
	add	a, -3 (ix)
	ld	h, a
	ld	a, #0x00
	adc	a, -2 (ix)
	ld	l, a
	ld	a, h
	add	a, #0x20
	ld	h, a
	jr	nc, 00237$
	inc	l
00237$:
;./tetris1.c:1874: if ((c >= g_Scr + 32 * FLY_FLOOR) || (*c != T_BLANK))
	ld	a, h
	sub	a, #<((_g_Scr + 736))
	ld	a, l
	sbc	a, #>((_g_Scr + 736))
	jr	nc, 00105$
	ld	a, h
	ld	h, l
	ld	l, a
	ld	a, (hl)
	cp	a, #0x20
	jr	z, 00121$
00105$:
;./tetris1.c:1875: ok = FALSE;
	ld	c, #0x00
00121$:
;./tetris1.c:1870: for (j = 0; j < 4; j++)
	inc	d
	ld	a, d
	sub	a, #0x04
	jr	c, 00120$
;./tetris1.c:1881: p->r = 1;
	ld	a, e
	add	a, #0x06
	ld	-11 (ix), a
	ld	a, b
	adc	a, #0x00
	ld	-10 (ix), a
;./tetris1.c:1877: if (ok)
	ld	a, c
	or	a, a
	jr	z, 00112$
;./tetris1.c:1879: p->y++;
	ld	l, e
	ld	h, b
	inc	hl
	inc	hl
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	hl
	inc	bc
	ld	(hl), c
	inc	hl
	ld	(hl), b
;./tetris1.c:1880: q += 32;
	ld	de, #0x0020
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
;./tetris1.c:1881: p->r = 1;
	pop	hl
	ld	(hl), #0x01
	push	hl
;./tetris1.c:1882: moved = TRUE;
	ld	-9 (ix), #0x01
	jp	00151$
00112$:
;./tetris1.c:1884: else if (p->r)
	pop	hl
	push	hl
	ld	a, (hl)
	or	a, a
	jr	z, 00151$
;./tetris1.c:1886: p->r = 0;
	pop	hl
	ld	(hl), #0x00
	push	hl
;./tetris1.c:1887: Sfx_Beep(0x380, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0380
	call	_Sfx_Beep
;./tetris1.c:1889: for (j = 0; j < 4; j++)
00151$:
	ld	-1 (ix), #0x00
00122$:
;./tetris1.c:1890: q[o[j]] = (u8)(f->c1 + 1);
	ld	a, -8 (ix)
	add	a, -1 (ix)
	ld	l, a
	ld	a, -7 (ix)
	adc	a, #0x00
	ld	h, a
	ld	a, (hl)
	add	a, -3 (ix)
	ld	c, a
	ld	a, #0x00
	adc	a, -2 (ix)
	ld	b, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	inc	hl
	inc	hl
	ld	a, (hl)
	inc	a
	ld	(bc), a
;./tetris1.c:1889: for (j = 0; j < 4; j++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00122$
;./tetris1.c:1855: for (i = 0; i < FLY_N - 1; i++)
	inc	-4 (ix)
	ld	a, -4 (ix)
	sub	a, #0x11
	jp	c, 00124$
00115$:
;./tetris1.c:1892: g_DropT++;
	ld	hl, #_g_DropT
	inc	(hl)
;./tetris1.c:1893: return moved;
	ld	a, -9 (ix)
;./tetris1.c:1894: }
	ld	sp, ix
	pop	ix
	ret
;./tetris1.c:1899: static void Fly_Frame(void)
;	---------------------------------
; Function Fly_Frame
; ---------------------------------
_Fly_Frame:
;./tetris1.c:1902: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jr	nz, 00110$
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jr	nz, 00110$
	ld	a, (_g_EdgeRet+0)
	or	a, a
	jr	nz, 00110$
	ld	a, (_g_EdgeEsc+0)
	or	a, a
	jr	z, 00111$
00110$:
;./tetris1.c:1909: if ((g_FlyT > FLY_READY + FLY_TALK) && (g_FlyT <= FLY_READY + FLY_TALK + FLY_ARM))
	ld	a, #0x5b
	ld	iy, #_g_FlyT
	sub	a, 0 (iy)
	ld	a, #0x00
	rla
	ld	c, a
;./tetris1.c:1907: if (g_WaveNew)
	ld	a, (_g_WaveNew+0)
	or	a, a
	jr	z, 00108$
;./tetris1.c:1909: if ((g_FlyT > FLY_READY + FLY_TALK) && (g_FlyT <= FLY_READY + FLY_TALK + FLY_ARM))
	ld	a, c
	or	a, a
	jp	z, _GoPlay
	ld	a, #0x79
	sub	a, 0 (iy)
	jp	c, _GoPlay
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:104: inline void WaveGame_Continue() { g_PortWaveGame = WAVEGAME_CMD_CONTINUE; }
	ld	a, #0xe0
	out	(_g_PortWaveGame), a
;./tetris1.c:1910: WaveGame_Continue();
	jp	_GoPlay
00108$:
;./tetris1.c:1912: else if ((g_FlyT > FLY_READY + FLY_TALK) && (g_FlyT <= FLY_READY + FLY_EYE_HOLD))
	ld	a, c
	or	a, a
	jp	z, _GoPlay
	ld	a, #0xa3
	ld	hl, #_g_FlyT
	sub	a, (hl)
	jp	c, _GoPlay
;./tetris1.c:1913: Music_Play();
	call	_Music_Play
;./tetris1.c:1915: GoPlay();
;./tetris1.c:1916: return;
	jp	_GoPlay
00111$:
;./tetris1.c:1918: Song_Keys();
	call	_Song_Keys
;./tetris1.c:1919: g_Tick++;
	ld	hl, #_g_Tick
	inc	(hl)
;./tetris1.c:1920: if (g_Tick & 1)
	ld	a, (_g_Tick)
	rrca
;./tetris1.c:1921: return;
	ret	c
;./tetris1.c:1923: if (g_FlyT >= FLY_LIGHTS)
	ld	a, (_g_FlyT+0)
	sub	a, #0xb8
	jr	c, 00125$
;./tetris1.c:1926: if (g_FlyT == FLY_LIGHTS)
	ld	a, (_g_FlyT)
	sub	a, #0xb8
	jr	nz, 00118$
;./tetris1.c:1928: Drop_Init();
	call	_Drop_Init
;./tetris1.c:1929: g_FlyT++;
	ld	hl, #_g_FlyT
	inc	(hl)
00118$:
;./tetris1.c:1931: if (!Drop_Step() && (g_DropT > FLY_N * FLY_DROP_GAP))
	call	_Drop_Step
	or	a, a
	jr	nz, 00120$
	ld	a, #0x24
	ld	hl, #_g_DropT
	sub	a, (hl)
	jr	nc, 00120$
;./tetris1.c:1932: g_DropRest++;
	ld	hl, #_g_DropRest
	inc	(hl)
00120$:
;./tetris1.c:1933: VDP_WriteVRAM_16K(g_Scr, VRAM_NT, 32 * FLY_FLOOR);
	ld	hl, #0x02e0
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_Scr
	call	_VDP_WriteVRAM_16K
;./tetris1.c:1934: if (g_DropRest >= FLY_REST)
	ld	a, (_g_DropRest+0)
	sub	a, #0x14
;./tetris1.c:1935: GoPlay();
	jp	nc, _GoPlay
;./tetris1.c:1936: return;
	ret
00125$:
;./tetris1.c:1939: Mem_Set(T_BLANK, g_Scr, 32 * FLY_ROWS);
	ld	hl, #_g_Scr
	ld	(hl), #0x20
	ld	e, l
	ld	d, h
	inc	de
	ld	bc, #0x027f
	ldir
;./tetris1.c:1940: Fly_Draw();
	call	_Fly_Draw
;./tetris1.c:1942: if (g_FlyT >= FLY_READY)
	ld	a, (_g_FlyT+0)
	sub	a, #0x53
	jr	c, 00127$
;./tetris1.c:1943: Fly_Lights((u8)(g_FlyT - FLY_READY));
	ld	a, (_g_FlyT)
	add	a, #0xad
	call	_Fly_Lights
00127$:
;./tetris1.c:1944: if (g_FlyT == FLY_READY + FLY_TALK)
	ld	a, (_g_FlyT)
	sub	a, #0x5b
	jr	nz, 00136$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:77: inline void WaveGame_PlayOnce(u8 song) { g_PortWaveGame = WAVEGAME_CMD_PLAY_ONCE | (song & 0b00111111); }
	ld	a, #0x44
	out	(_g_PortWaveGame), a
;./tetris1.c:1945: WaveGame_PlayOnce(VOICE_WAV);
	jp	00137$
00136$:
;./tetris1.c:1946: else if (g_WaveNew && (g_FlyT == FLY_READY + FLY_TALK + FLY_ARM))
	ld	a, (_g_WaveNew+0)
	or	a, a
	jr	z, 00132$
	ld	a, (_g_FlyT)
	sub	a, #0x79
	jr	nz, 00132$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:108: inline void WaveGame_StoreNext() { g_PortWaveGame = WAVEGAME_CMD_STORE_NEXT; }
	ld	a, #0xd0
	out	(_g_PortWaveGame), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:104: inline void WaveGame_Continue() { g_PortWaveGame = WAVEGAME_CMD_CONTINUE; }
	ld	a, #0xe0
	out	(_g_PortWaveGame), a
;./tetris1.c:1951: WaveGame_Continue();
	jp	00137$
00132$:
;./tetris1.c:1953: else if (!g_WaveNew && (g_FlyT == FLY_READY + FLY_EYE_HOLD))
	ld	a, (_g_WaveNew+0)
	or	a, a
	jr	nz, 00137$
	ld	a, (_g_FlyT)
	sub	a, #0xa3
	jr	nz, 00137$
;./tetris1.c:1958: Music_Play();
	call	_Music_Play
00137$:
;./tetris1.c:1961: VDP_WriteVRAM_16K(g_Scr, VRAM_NT, 32 * FLY_ROWS);
	ld	hl, #0x0280
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_Scr
	call	_VDP_WriteVRAM_16K
;./tetris1.c:1962: g_FlyT++;
	ld	hl, #_g_FlyT
	inc	(hl)
;./tetris1.c:1967: }
	ret
;./tetris1.c:1970: static void Play_Frame(void)
;	---------------------------------
; Function Play_Frame
; ---------------------------------
_Play_Frame:
;./tetris1.c:1972: Play_Keys();
	call	_Play_Keys
;./tetris1.c:1973: if ((g_State != ST_PLAY) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x02
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;./tetris1.c:1974: return;
	ret	nz
;./tetris1.c:1975: if (g_EdgeRot)
	ld	a, (_g_EdgeRot+0)
	or	a, a
	jr	z, 00107$
;./tetris1.c:1976: Rotate(1);
	ld	a, #0x01
	call	_Rotate
	jp	00108$
00107$:
;./tetris1.c:1977: else if (g_EdgeRotL)
	ld	a, (_g_EdgeRotL+0)
	or	a, a
	jr	z, 00108$
;./tetris1.c:1978: Rotate(3);
	ld	a, #0x03
	call	_Rotate
00108$:
;./tetris1.c:1979: Shift();
	call	_Shift
;./tetris1.c:1980: Fall();
;./tetris1.c:1981: }
	jp	_Fall
;./tetris1.c:1984: static void Clear_Frame(void)
;	---------------------------------
; Function Clear_Frame
; ---------------------------------
_Clear_Frame:
;./tetris1.c:1986: Play_Keys();
	call	_Play_Keys
;./tetris1.c:1987: if ((g_State != ST_CLEAR) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x03
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;./tetris1.c:1988: return;
	ret	nz
;./tetris1.c:1989: if (g_ClearT)
	ld	a, (_g_ClearT+0)
	or	a, a
	jr	z, 00105$
;./tetris1.c:1991: g_ClearT--;
	ld	hl, #_g_ClearT
	dec	(hl)
;./tetris1.c:1992: return;
	ret
00105$:
;./tetris1.c:1994: Collapse();
	call	_Collapse
;./tetris1.c:1995: AddScore();
	call	_AddScore
;./tetris1.c:1996: Field_Paint();
	call	_Field_Paint
;./tetris1.c:1997: Spawn();
;./tetris1.c:1998: }
	jp	_Spawn
;./tetris1.c:2001: static void Over_Frame(void)
;	---------------------------------
; Function Over_Frame
; ---------------------------------
_Over_Frame:
;./tetris1.c:2003: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jp	nz, _GoTitle
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jp	nz, _GoTitle
	ld	a, (_g_EdgeRet+0)
	or	a, a
	jp	nz, _GoTitle
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;./tetris1.c:2004: GoTitle();
	jp	nz, _GoTitle
;./tetris1.c:2005: }
	ret
;./tetris1.c:2011: void main(void)
;	---------------------------------
; Function main
; ---------------------------------
_main::
;./tetris1.c:2013: VDP_SetMode(VDP_MODE_SCREEN2);
	ld	a, #0x03
	call	_VDP_SetMode
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
	xor	a, a
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:724: inline void VDP_SetColor(u8 color) { VDP_RegWrite(7, color); }
	ld	l, #0x01
	ld	a, #0x07
	call	_VDP_RegWrite
;./tetris1.c:2016: VDP_ClearVRAM();
	call	_VDP_ClearVRAM
;./tetris1.c:2017: VDP_Poke_16K(0xD0, VRAM_SAT);	// sem sprites
	ld	de, #0x1b00
	ld	a, #0xd0
	call	_VDP_Poke_16K
;./tetris1.c:2018: Gfx_Init();
	call	_Gfx_Init
;./tetris1.c:2019: Cls();
	call	_Cls
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
	ld	a, #0x40
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/bios.h:69: inline void BIOS_SetKeyClick(bool enable) { g_CLIKSW = enable; }
	xor	a, a
	ld	(#_g_CLIKSW), a
;./tetris1.c:2022: Psg_Silence();
	call	_Psg_Silence
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:190: inline u8 Sys_GetBIOSInfo() { return g_BASRVN[0]; }
	ld	a, (#_g_BASRVN + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:205: inline u8 Sys_GetFrequency() { return Sys_GetBIOSInfo() & 0x80; }
	and	a, #0x80
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:219: inline bool Sys_Is50Hz() { return Sys_GetFrequency() == SYS_FREQ_50HZ; }
	cp	a, #0x80
	ld	a, #0x01
	jr	z, 00195$
	xor	a, a
00195$:
	ld	(#_g_Hz50), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:119: inline u8 Peek(u16 addr) { return *(u8*)addr; }
	ld	a, (#0xf91e)
;./tetris1.c:2024: g_WaveNew = (WaveGame_GetVersion() != WAVEGAME_VER_1_49);
	sub	a, #0x01
	ld	a, #0x00
	rla
	xor	a, #0x01
	ld	(#_g_WaveNew), a
;./tetris1.c:2025: g_DasDelay = g_Hz50 ? 10 : 12;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0a
	jr	nz, 00133$
	ld	a, #0x0c
00133$:
	ld	(#_g_DasDelay), a
;./tetris1.c:2026: g_DasRate = g_Hz50 ? 2 : 3;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x02
	jr	nz, 00135$
	ld	a, #0x03
00135$:
	ld	(#_g_DasRate), a
;./tetris1.c:2029: g_Hi = 0;
	xor	a, a
	ld	(_g_Hi+0), a
	ld	(_g_Hi+1), a
	ld	(_g_Hi+2), a
	ld	(_g_Hi+3), a
;./tetris1.c:2030: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;./tetris1.c:2031: g_Level = 0;
	xor	a, a
	ld	(#_g_Level), a
;./tetris1.c:2032: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;./tetris1.c:2033: g_Paused = 0;
;./tetris1.c:2034: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_Paused), a
	ld	(#_g_WaveHold), a
;./tetris1.c:2035: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;./tetris1.c:2036: g_Song = 0;
;./tetris1.c:2037: g_StartLevel = 0;
	xor	a, a
	ld	(#_g_Song), a
	ld	(#_g_StartLevel), a
;./tetris1.c:2038: g_Tick = 0;
	xor	a, a
	ld	(#_g_Tick), a
;./tetris1.c:2039: Input_Read();
	call	_Input_Read
;./tetris1.c:2040: GoTitle();
	call	_GoTitle
;./tetris1.c:2042: while (1)
00114$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:145: inline void Halt() { __asm__("halt"); }
	halt
;./tetris1.c:2045: Input_Read();
	call	_Input_Read
;./tetris1.c:2046: Sfx_Tick();
	call	_Sfx_Tick
;./tetris1.c:2047: if (g_State == ST_TITLE)
	ld	a, (_g_State+0)
	or	a, a
	jr	nz, 00111$
;./tetris1.c:2048: Title_Frame();
	call	_Title_Frame
	jp	00114$
00111$:
;./tetris1.c:2049: else if (g_State == ST_FLY)
	ld	a, (_g_State)
	dec	a
	jr	nz, 00108$
;./tetris1.c:2050: Fly_Frame();
	call	_Fly_Frame
	jp	00114$
00108$:
;./tetris1.c:2051: else if (g_State == ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
	jr	nz, 00105$
;./tetris1.c:2052: Play_Frame();
	call	_Play_Frame
	jp	00114$
00105$:
;./tetris1.c:2053: else if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jr	nz, 00102$
;./tetris1.c:2054: Clear_Frame();
	call	_Clear_Frame
	jp	00114$
00102$:
;./tetris1.c:2056: Over_Frame();
	call	_Over_Frame
;./tetris1.c:2058: }
	jp	00114$
	.area _CODE
___str_25:
	.ascii "KALINKA"
	.db 0x00
___str_26:
	.ascii "KATYUSHA"
	.db 0x00
___str_27:
	.ascii "KOROBEINIKI"
	.db 0x00
	.area _INITIALIZER
__xinit__g_SongName:
	.dw ___str_25
	.dw ___str_26
	.dw ___str_27
	.area _CABS (ABS)
