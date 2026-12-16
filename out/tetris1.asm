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
_io_PPI_Slot	=	0x00a8
_io_PPI_KBRead	=	0x00a9
_io_PPI_KBAccess	=	0x00aa
_io_PPI_Control	=	0x00ab
_io_VDP_Data	=	0x0098
_io_VDP_Reg	=	0x0099
_io_VDP_Addr	=	0x0099
_io_VDP_Stat	=	0x0099
_io_PSG_Reg	=	0x00a0
_io_PSG_Data	=	0x00a1
_io_PSG_Stat	=	0x00a2
_io_PSG_Ext_Reg	=	0x0010
_io_PSG_Ext_Data	=	0x0011
_io_PSG_Ext_Stat	=	0x0012
_io_Printer_Control	=	0x0090
_io_Printer_Data	=	0x0091
_io_RTC_Reg	=	0x00b4
_io_RTC_Data	=	0x00b5
_io_Timer_Low	=	0x00e6
_io_Timer_High	=	0x00e7
_io_WaveGame	=	0x0092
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
_g_FlyT:
	.ds 1
_g_ShapeOff:
	.ds 112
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
	.ds 128
_Input_Read_pLeft_10000_1082:
	.ds 1
_Input_Read_pRight_10000_1082:
	.ds 1
_Input_Read_pDown_10000_1082:
	.ds 1
_Input_Read_pUp_10000_1082:
	.ds 1
_Input_Read_pJoy_10000_1082:
	.ds 1
_Input_Read_pJoy2_10000_1082:
	.ds 1
_Input_Read_pGraph_10000_1082:
	.ds 1
_Input_Read_pSpace_10000_1082:
	.ds 1
_Input_Read_pF1_10000_1082:
	.ds 1
_Input_Read_pEsc_10000_1082:
	.ds 1
_Input_Read_pM_10000_1082:
	.ds 1
_Input_Read_pRet_10000_1082:
	.ds 1
_Input_Read_p1_10000_1082:
	.ds 1
_Input_Read_p2_10000_1082:
	.ds 1
_Input_Read_p3_10000_1082:
	.ds 1
_Fly_Eye_last_10000_1163:
	.ds 1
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1699: static u8 last = 0xFF;
	ld	hl, #_Fly_Eye_last_10000_1163
	ld	(hl), #0xff
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:548: static u16 NameAddr(u8 x, u8 y)
;	---------------------------------
; Function NameAddr
; ---------------------------------
_NameAddr:
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:550: return (u16)(VRAM_NT + ((u16)y << 5) + x);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:551: }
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
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x0a	; 10
	.db #0x0d	; 13
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0b	; 11
	.db #0x09	; 9
	.db #0x01	; 1
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0d	; 13
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x08	; 8
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x0d	; 13
	.db #0x0d	; 13
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x08	; 8
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x0d	; 13
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0b	; 11
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x09	; 9
	.db #0x0b	; 11
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x11	; 17
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0d	; 13
	.db #0x08	; 8
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x0e	; 14
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x0d	; 13
	.db #0x0a	; 10
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x11	; 17
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x10	; 16
	.db #0x11	; 17
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x12	; 18
	.db #0x0a	; 10
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x11	; 17
	.db #0x11	; 17
	.db #0x04	; 4
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x02	; 2
	.db #0x07	; 7
	.db #0x15	; 21
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x12	; 18
	.db #0x08	; 8
	.db #0x02	; 2
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x07	; 7
	.db #0x15	; 21
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x10	; 16
	.db #0x0a	; 10
	.db #0x01	; 1
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x19	; 25
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0d	; 13
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x19	; 25
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x19	; 25
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x12	; 18
	.db #0x0d	; 13
	.db #0x01	; 1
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:554: static void Put(u8 x, u8 y, u8 tile)
;	---------------------------------
; Function Put
; ---------------------------------
_Put:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:556: VDP_Poke_16K(tile, NameAddr(x, y));
	call	_NameAddr
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	call	_VDP_Poke_16K
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:557: }
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:560: static void Fill(u8 x, u8 y, u8 w, u8 h, u8 tile)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:562: while (h--)
	ld	c, 5 (ix)
00101$:
	ld	a, c
	dec	c
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:564: VDP_FillVRAM_16K(tile, NameAddr(x, y), w);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:565: y++;
	inc	b
	jp	00101$
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:567: }
	inc	sp
	pop	ix
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:570: static void Cls(void)
;	---------------------------------
; Function Cls
; ---------------------------------
_Cls:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:572: VDP_FillVRAM_16K(T_BLANK, VRAM_NT, 32 * 24);
	ld	hl, #0x0300
	push	hl
	ld	de, #0x1800
	ld	a, #0x20
	call	_VDP_FillVRAM_16K
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:573: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:576: static u8 Len(const c8* s)
;	---------------------------------
; Function Len
; ---------------------------------
_Len:
	ex	de, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:580: while (s[n])
	ld	c, #0x00
00101$:
	ld	l, c
	ld	h, #0x00
	add	hl, de
	ld	a, (hl)
	or	a, a
	jr	z, 00103$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:581: n++;
	inc	c
	jp	00101$
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:582: return n;
	ld	a, c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:583: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:587: static void Text(u8 x, u8 y, const c8* s, u8 font)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:591: while (*s)
	ld	e, 4 (ix)
	ld	d, 5 (ix)
	ld	-1 (ix), #0x00
00101$:
	ld	a, (de)
	ld	b, a
	or	a, a
	jr	z, 00103$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:593: u8 c = (u8)*s++;
	inc	de
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:594: g_Buf[n++] = (c > ' ') ? (u8)(c + font) : T_BLANK;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:596: if (n)
	ld	a, -1 (ix)
	or	a, a
	jr	z, 00106$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:597: VDP_WriteVRAM_16K(g_Buf, NameAddr(x, y), n);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:598: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:601: static void TextC(u8 x0, u8 w, u8 y, const c8* s, u8 font)
;	---------------------------------
; Function TextC
; ---------------------------------
_TextC:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:603: Text((u8)(x0 + (w - Len(s)) / 2), y, s, font);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:604: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:607: static void Num(u8 x, u8 y, u32 v, u8 cols)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:609: u8 i, n = 0, lead = TRUE;
	ld	-8 (ix), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:611: for (i = 0; i < 8; i++)
	ld	-2 (ix), #0x00
	ld	-1 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:615: while (v >= g_Pow10[i])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:617: v -= g_Pow10[i];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:618: d++;
	inc	-6 (ix)
	jp	00101$
00130$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:620: if (d || !lead || (i == 7))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:622: lead = FALSE;
	ld	-8 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:623: g_Buf[n++] = (u8)('0' + d);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:611: for (i = 0; i < 8; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x08
	jp	c, 00124$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:626: while (n < cols)
	ld	a, -2 (ix)
	ld	-1 (ix), a
00109$:
	ld	a, -1 (ix)
	sub	a, 8 (ix)
	jr	nc, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:627: g_Buf[n++] = T_BLANK;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:628: VDP_WriteVRAM_16K(g_Buf, NameAddr(x, y), n);
	ld	c, -1 (ix)
	ld	b, #0x00
	push	bc
	ld	l, -4 (ix)
	ld	a, -3 (ix)
	call	_NameAddr
	ld	hl, #_g_Buf
	call	_VDP_WriteVRAM_16K
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:629: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	af
	pop	af
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:637: static void Tile_Load(u8 idx, const u8* pat, const u8* col)
;	---------------------------------
; Function Tile_Load
; ---------------------------------
_Tile_Load:
	ld	b, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:639: VDP_LoadPattern_GM2(pat, 1, idx);
	push	bc
	ld	c, #0x01
	push	bc
	ex	de, hl
	call	_VDP_LoadPattern_GM2
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:640: VDP_LoadColor_GM2(col, 1, idx);
	ld	c, #0x01
	push	bc
	ld	hl, #4
	add	hl, sp
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
	call	_VDP_LoadColor_GM2
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:641: }
	pop	hl
	pop	af
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:645: static void Icon_Make(u8 k)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:648: const u8* s = g_Shape[k][0];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:649: const u8* c = g_BrickCol[k];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:650: u8 i, minx = 3, maxx = 0, miny = 3, maxy = 0, x0, y0;
	ld	-12 (ix), #0x03
	ld	-9 (ix), #0x00
	ld	-11 (ix), #0x03
	ld	-2 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:652: for (i = 0; i < 16; i++)
	ld	a, -14 (ix)
	ld	-8 (ix), a
	ld	a, -13 (ix)
	ld	-7 (ix), a
	ld	-1 (ix), #0x00
00113$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:654: pat[i] = 0;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:655: col[i] = (u8)((c[1] << 4) | C_PAGE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:652: for (i = 0; i < 16; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x10
	jr	c, 00113$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:657: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00115$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:659: u8 x = s[i * 2], y = s[i * 2 + 1];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:661: if (x < minx) minx = x;
	ld	a, -8 (ix)
	sub	a, -12 (ix)
	jr	nc, 00103$
	ld	a, -8 (ix)
	ld	-12 (ix), a
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:662: if (x > maxx) maxx = x;
	ld	a, -9 (ix)
	sub	a, -8 (ix)
	jr	nc, 00105$
	ld	a, -8 (ix)
	ld	-9 (ix), a
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:663: if (y < miny) miny = y;
	ld	a, c
	sub	a, -11 (ix)
	jr	nc, 00107$
	ld	-11 (ix), c
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:664: if (y > maxy) maxy = y;
	ld	a, -2 (ix)
	sub	a, c
	jr	nc, 00116$
	ld	-2 (ix), c
00116$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:657: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jp	c, 00115$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:666: x0 = (u8)((16 - (maxx - minx + 1) * 4) / 2);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:667: y0 = (u8)((8 - (maxy - miny + 1) * 4) / 2);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:668: for (i = 0; i < 4; i++)
	ld	-2 (ix), #0x00
00119$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:670: u8 px = (u8)(x0 + (s[i * 2] - minx) * 4);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:671: u8 py = (u8)(y0 + (s[i * 2 + 1] - miny) * 4);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:674: u16 bits = (u16)(0xE000 >> px);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:677: for (r = 0; r < 3; r++)
	ld	-6 (ix), a
	ld	-5 (ix), a
	ld	-1 (ix), #0x00
00117$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:679: pat[py + r] |= (u8)(bits >> 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:680: pat[8 + py + r] |= (u8)bits;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:677: for (r = 0; r < 3; r++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x03
	jr	c, 00117$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:682: col[py] = (u8)((c[0] << 4) | C_PAGE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:683: col[8 + py] = col[py];
	ld	a, -4 (ix)
	ld	e, a
	rlca
	sbc	a, a
	ld	d, a
	ld	hl, #16
	add	hl, sp
	add	hl, de
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:668: for (i = 0; i < 4; i++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x04
	jp	c, 00119$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:685: Tile_Load((u8)(T_ICON + k * 2), pat, col);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:686: Tile_Load((u8)(T_ICON + k * 2 + 1), pat + 8, col + 8);
	ld	hl, #8
	add	hl, sp
	ex	de, hl
	ld	a, c
	add	a, #0xe1
	ld	hl, #24
	add	hl, sp
	push	hl
	call	_Tile_Load
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:687: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:690: static void Brick_Load(u8 idx, u8 light, u8 base, u8 dark)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:695: col[0] = (u8)((light << 4) | dark);
	ld	a, l
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, 5 (ix)
	ld	-8 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:696: for (j = 1; j < 7; j++)
	ld	a, 4 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, 5 (ix)
	ld	d, a
	ld	e, #0x01
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:697: col[j] = (u8)((base << 4) | dark);
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	(hl), d
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:696: for (j = 1; j < 7; j++)
	inc	e
	ld	a, e
	sub	a, #0x07
	jr	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:698: col[7] = (u8)((dark << 4) | dark);
	ld	a, 5 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, 5 (ix)
	ld	-1 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:699: Tile_Load(idx, g_PatBrick, col);
	ld	hl, #0
	add	hl, sp
	push	hl
	ld	de, #_g_PatBrick
	ld	a, c
	call	_Tile_Load
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:700: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	af
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:703: static void Gfx_Init(void)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:709: for (i = 0; i < 8; i++)
	ld	-1 (ix), #0x00
00118$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:711: const u8* c = g_BrickCol[i];
	ld	c, -1 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	de, #_g_BrickCol
	add	hl, de
	ex	de, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:713: col[0] = (u8)((c[0] << 4) | c[2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:714: for (j = 1; j < 7; j++)
	ld	-7 (ix), e
	ld	-6 (ix), d
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	e, #0x01
00116$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:715: col[j] = (u8)((c[1] << 4) | c[2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:714: for (j = 1; j < 7; j++)
	inc	e
	ld	a, e
	sub	a, #0x07
	jr	c, 00116$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:716: col[7] = (u8)((c[2] << 4) | c[2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:717: Tile_Load((u8)(i + 1), g_PatBrick, col);
	ld	l, c
	ld	h, b
	ld	de, #_g_PatBrick
	ld	a, -1 (ix)
	inc	a
	push	bc
	push	hl
	call	_Tile_Load
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:709: for (i = 0; i < 8; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x08
	jp	c, 00118$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:721: Brick_Load(C1_NAVY + 1, C_LBLUE, C_DBLUE, C_BLACK);
	push	bc
	ld	hl, #0x104
	push	hl
	ld	l, #0x05
	ld	a, #0x11
	call	_Brick_Load
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:722: Brick_Load(C1_LIGHT + 1, C_WHITE, C_WHITE, C_GRAY);
	ld	hl, #0xe0f
	push	hl
	ld	l, #0x0f
	ld	a, #0x12
	call	_Brick_Load
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:725: for (j = 0; j < 8; j++)
	ld	e, #0x00
00120$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:726: col[j] = (u8)((C_DRED << 4) | C_PAGE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x61
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:725: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00120$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:727: Tile_Load(T_EYE, g_PatBrick, col);
	ld	e, c
	ld	d, b
	push	bc
	push	de
	ld	de, #_g_PatBrick
	ld	a, #0x13
	call	_Tile_Load
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:730: for (j = 0; j < 8; j++)
	ld	e, #0x00
00122$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:731: col[j] = (j == 7) ? (u8)((C_GRAY << 4) | C_GRAY) : (u8)((C_WHITE << 4) | C_WHITE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:730: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00122$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:732: Tile_Load(T_FLASH, g_PatFull, col);
	ld	e, c
	ld	d, b
	push	bc
	push	de
	ld	de, #_g_PatFull
	ld	a, #0x09
	call	_Tile_Load
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:735: for (j = 0; j < 8; j++)
	ld	e, #0x00
00124$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:736: col[j] = (u8)((C_LBLUE << 4) | C_PAGE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x51
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:735: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00124$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:737: for (i = 0; i < 6; i++)
	ld	l, #0x00
00126$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:738: Tile_Load((u8)(T_BOX_TL + i), g_PatBox[i], col);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:737: for (i = 0; i < 6; i++)
	inc	l
	ld	a, l
	sub	a, #0x06
	jr	c, 00126$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:741: for (j = 0; j < 8; j++)
	ld	e, #0x00
00128$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:742: col[j] = (u8)((C_DBLUE << 4) | C_BLACK);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x41
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:741: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00128$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:743: Tile_Load(T_WELL, g_PatWell, col);
	ld	e, c
	ld	d, b
	push	bc
	push	de
	ld	de, #_g_PatWell
	ld	a, #0x10
	call	_Tile_Load
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:746: for (j = 0; j < 8; j++)
	ld	e, #0x00
00130$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:747: col[j] = (u8)((C_PAGE << 4) | C_PAGE);
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x11
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:746: for (j = 0; j < 8; j++)
	inc	e
	ld	a, e
	sub	a, #0x08
	jr	c, 00130$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:748: VDP_LoadColor_GM2(col, 1, T_BLANK);
	ld	l, c
	ld	h, b
	push	bc
	ld	de, #0x2001
	push	de
	call	_VDP_LoadColor_GM2
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:751: for (i = 0; i < 3; i++)
	ld	e, #0x00
00136$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:753: u8 base = (u8)(FONT_FIRST + i * 0x40);
	ld	a, e
	rrca
	rrca
	and	a, #0xc0
	add	a, #0x21
	ld	-4 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:755: VDP_LoadPattern_GM2(g_Font_MGL_Sys1 + 4, FONT_COUNT, base);
	push	bc
	push	de
	ld	h, -4 (ix)
	ld	l, #0x3f
	push	hl
	ld	hl, #(_g_Font_MGL_Sys1 + 4)
	call	_VDP_LoadPattern_GM2
	pop	de
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:756: for (j = 0; j < 8; j++)
	ld	-1 (ix), #0x00
00132$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:757: col[j] = (u8)((g_FontCol[i][(j < 5) ? 0 : 1] << 4) | C_PAGE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:756: for (j = 0; j < 8; j++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x08
	jr	c, 00132$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:758: for (j = 0; j < FONT_COUNT; j++)
	ld	d, #0x00
00134$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:759: VDP_LoadColor_GM2(col, 1, (u8)(base + j));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:758: for (j = 0; j < FONT_COUNT; j++)
	inc	d
	ld	a, d
	sub	a, #0x3f
	jr	c, 00134$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:751: for (i = 0; i < 3; i++)
	inc	e
	ld	a, e
	sub	a, #0x03
	jp	c, 00136$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:763: for (i = 0; i < 7; i++)
	ld	c, #0x00
00138$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:764: Icon_Make(i);
	push	bc
	ld	a, c
	call	_Icon_Make
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:763: for (i = 0; i < 7; i++)
	inc	c
	ld	a, c
	sub	a, #0x07
	jr	c, 00138$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:767: for (i = 0; i < 7; i++)
	ld	c, #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:769: for (j = 0; j < 4; j++)
00211$:
	ld	e, #0x00
00142$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:771: const u8* s = g_Shape[i][j];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:774: for (b = 0; b < 4; b++)
	ld	a, e
	add	a, a
	add	a, a
	ld	-6 (ix), a
	ld	b, #0x00
00140$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:775: g_ShapeOff[i][j][b] = (u8)((s[b * 2 + 1] << 5) + s[b * 2]);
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
	jr	nc, 00418$
	inc	l
00418$:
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:774: for (b = 0; b < 4; b++)
	inc	b
	ld	a, b
	sub	a, #0x04
	jr	c, 00140$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:769: for (j = 0; j < 4; j++)
	inc	e
	ld	a, e
	sub	a, #0x04
	jp	c, 00142$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:767: for (i = 0; i < 7; i++)
	inc	c
	ld	a, c
	sub	a, #0x07
	jp	c, 00211$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:778: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:784: static void Brick(u8 cx, u8 cy, u8 id)
;	---------------------------------
; Function Brick
; ---------------------------------
_Brick:
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:786: Put((u8)(WELL_X + cx), (u8)(WELL_Y + cy), id ? id : T_WELL);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:787: }
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:790: static void EraseCell(u8 cx, u8 cy)
;	---------------------------------
; Function EraseCell
; ---------------------------------
_EraseCell:
	ld	c, a
	ld	b, l
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:792: Brick(cx, cy, g_Field[(u8)(cy * 10 + cx)]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:793: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:796: static void Frame(void)
;	---------------------------------
; Function Frame
; ---------------------------------
_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:798: Fill(WELL_X - 1, WELL_Y - 1, 12, 1, T_FRAME);
	ld	hl, #0x801
	push	hl
	ld	a, #0x0c
	push	af
	inc	sp
	ld	l, #0x01
	ld	a, #0x0a
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:799: Fill(WELL_X - 1, WELL_Y + 20, 12, 1, T_FRAME);
	ld	hl, #0x801
	push	hl
	ld	a, #0x0c
	push	af
	inc	sp
	ld	l, #0x16
	ld	a, #0x0a
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:800: Fill(WELL_X - 1, WELL_Y, 1, 20, T_FRAME);
	ld	hl, #0x814
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x0a
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:801: Fill(WELL_X + 10, WELL_Y, 1, 20, T_FRAME);
	ld	hl, #0x814
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x15
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:802: Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
	ld	hl, #0x1014
	push	hl
	ld	a, #0x0a
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x0b
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:803: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:806: static void Field_Paint(void)
;	---------------------------------
; Function Field_Paint
; ---------------------------------
_Field_Paint:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:809: const u8* f = g_Field;
	ld	bc, #_g_Field+0
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:811: for (y = 0; y < 20; y++)
	ld	-1 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:813: for (x = 0; x < 10; x++)
00116$:
	ld	e, #0x00
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:815: u8 id = *f++;
	ld	a, (bc)
	ld	d, a
	inc	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:816: g_Buf[x] = id ? id : T_WELL;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:813: for (x = 0; x < 10; x++)
	inc	e
	ld	a, e
	sub	a, #0x0a
	jr	c, 00103$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:818: VDP_WriteVRAM_16K(g_Buf, NameAddr(WELL_X, (u8)(WELL_Y + y)), 10);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:811: for (y = 0; y < 20; y++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x14
	jr	c, 00116$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:820: }
	inc	sp
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:823: static void Well_Band(u8 y, u8 h)
;	---------------------------------
; Function Well_Band
; ---------------------------------
_Well_Band:
	ld	b, l
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:825: Fill(WELL_X, (u8)(WELL_Y + y), 10, h, T_BLANK);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:826: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:829: static void WellText(u8 y, const c8* s, u8 font)
;	---------------------------------
; Function WellText
; ---------------------------------
_WellText:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:831: TextC(WELL_X, 10, (u8)(WELL_Y + y), s, font);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:832: }
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:835: static void Header(void)
;	---------------------------------
; Function Header
; ---------------------------------
_Header:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:837: Text(WELL_X - 1, 0, "TETRIS", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	hl, #___str_0
	push	hl
	ld	l, #0x00
	ld	a, #0x0a
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:838: Text(WELL_X + 6, 0, "WAVE", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	hl, #___str_1
	push	hl
	ld	l, #0x00
	ld	a, #0x11
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:839: }
	ret
___str_0:
	.ascii "TETRIS"
	.db 0x00
___str_1:
	.ascii "WAVE"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:850: static void Mixer(u8 off)
;	---------------------------------
; Function Mixer
; ---------------------------------
_Mixer:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:852: PSG_SetRegister(7, (u8)(0x80 | (off & 0x3F)));
	and	a, #0x3f
	or	a, #0x80
	ld	l, a
	ld	a, #0x07
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:853: }
	jp	_PSG_SetRegister
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:856: static void Psg_Silence(void)
;	---------------------------------
; Function Psg_Silence
; ---------------------------------
_Psg_Silence:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:858: Mixer(0x3F);
	ld	a, #0x3f
	call	_Mixer
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:859: PSG_SetVolume(0, 0);
	xor	a, a
	ld	l, a
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:860: PSG_SetVolume(1, 0);
	ld	l, #0x00
	ld	a, #0x01
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:861: PSG_SetVolume(2, 0);
	ld	l, #0x00
	ld	a, #0x02
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:862: g_SfxT = 0;
	xor	a, a
	ld	(#_g_SfxT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:863: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:866: static void Sfx_Beep(u16 period, u8 time)
;	---------------------------------
; Function Sfx_Beep
; ---------------------------------
_Sfx_Beep:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:868: Mixer(0x3E);
	push	hl
	ld	a, #0x3e
	call	_Mixer
	pop	de
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:869: PSG_SetTone(0, period);
	xor	a, a
	call	_PSG_SetTone
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:870: PSG_SetVolume(0, 12);
	ld	l, #0x0c
	xor	a, a
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:871: g_SfxT = time;
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	ld	(#_g_SfxT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:872: }
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:875: static void Sfx_Tick(void)
;	---------------------------------
; Function Sfx_Tick
; ---------------------------------
_Sfx_Tick:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:877: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:878: return;
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:879: g_SfxT--;
	ld	hl, #_g_SfxT
	dec	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:880: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:882: PSG_SetVolume(0, 0);
	or	a,a
	jr	nz, 00104$
	ld	l, a
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:883: Mixer(0x3F);
	ld	a, #0x3f
	jp	_Mixer
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:886: PSG_SetVolume(0, (g_SfxT > 12) ? 12 : g_SfxT);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:887: }
	jp	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:890: static void Music_Play(void)
;	---------------------------------
; Function Music_Play
; ---------------------------------
_Music_Play:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:892: WaveGame_PlayLoop((u8)(g_Song + 1));
	ld	a, (_g_Song)
	inc	a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:84: inline void WaveGame_PlayLoop(u8 song) { io_WaveGame = WAVEGAME_CMD_PLAY_LOOP | (song & 0b00111111); }
	and	a, #0x3f
	or	a, #0x80
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:893: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:894: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:897: static void Music_Name(void)
;	---------------------------------
; Function Music_Name
; ---------------------------------
_Music_Name:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:899: u8 x = (u8)((32 - (7 + Len(g_SongName[g_Song]))) / 2);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:901: Fill(0, FOOT_Y, 32, 1, T_BLANK);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:902: Text(x, FOOT_Y, "MUSIC", F_CYAN);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:903: Text((u8)(x + 7), FOOT_Y, g_SongName[g_Song], F_WHITE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:904: }
	ret
___str_2:
	.ascii "MUSIC"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:906: static void SelectSong(u8 n)
;	---------------------------------
; Function SelectSong
; ---------------------------------
_SelectSong:
	ld	(#_g_Song), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:909: Music_Play();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:910: }
	jp	_Music_Play
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:913: static void Song_Keys(void)
;	---------------------------------
; Function Song_Keys
; ---------------------------------
_Song_Keys:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:915: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:916: SelectSong(0);
	xor	a, a
	call	_SelectSong
	jp	_Music_Name
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:917: else if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:918: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
	jp	_Music_Name
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:919: else if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:920: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
	jp	_Music_Name
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:921: else if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:922: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:924: return;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:925: Music_Name();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:926: }
	jp	_Music_Name
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:932: static u8 Grav(u8 level)
;	---------------------------------
; Function Grav
; ---------------------------------
_Grav:
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:934: u8 f = g_Grav60[level];
	ld	hl, #_g_Grav60
	ld	b, #0x00
	add	hl, bc
	ld	e, (hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:936: if (g_Hz50)
	ld	a, (_g_Hz50+0)
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:938: f = (u8)(((u16)f * 5) / 6);
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	de, #0x0006
	call	__divuint
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:939: if (!f)
	ld	a, e
	or	a, a
	jr	nz, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:940: f = 1;
	ld	e, #0x01
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:942: return f;
	ld	a, e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:943: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:947: static u8 Fit(i8 px, i8 py, u8 rot)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:950: const u8* s = g_Shape[g_Kind][rot];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:952: for (i = 0; i < 4; i++)
	ld	c, #0x00
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:954: i8 x = (i8)(px + (i8)s[i * 2]);
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	push	hl
	pop	iy
	add	iy, de
	ld	a, (iy)
	add	a, -1 (ix)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:955: i8 y = (i8)(py + (i8)s[i * 2 + 1]);
	inc	hl
	ld	b, a
	add	hl, de
	ld	a, (hl)
	add	a, -2 (ix)
	ld	l, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:957: if ((x < 0) || (x >= 10) || (y >= 20))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:958: return FALSE;
	xor	a, a
	jp	00111$
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:959: if ((y >= 0) && g_Field[(u8)y * 10 + (u8)x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:960: return FALSE;
	xor	a, a
	jp	00111$
00110$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:952: for (i = 0; i < 4; i++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:962: return TRUE;
	ld	a, #0x01
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:963: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:968: static void DrawActive(u8 show)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:971: const u8* s = g_Shape[g_Kind][g_Rot];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:973: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:975: i8 x = (i8)(g_PX + (i8)s[i * 2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:976: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	inc	bc
	ld	h, b
	ld	l, c
	add	hl, de
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	l, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:978: if ((x < 0) || (x >= 10) || (y < 0) || (y >= 20))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:981: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
	ld	c, -3 (ix)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:980: if (show)
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:981: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:983: EraseCell((u8)x, (u8)y);
	push	de
	ld	a, c
	call	_EraseCell
	pop	de
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:973: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:985: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:988: static void Preview(void)
;	---------------------------------
; Function Preview
; ---------------------------------
_Preview:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:991: const u8* s = g_Shape[g_Next][0];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:993: Fill(PREV_X, PREV_Y, 4, 3, T_WELL);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:994: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:995: Put((u8)(PREV_X + s[i * 2]), (u8)(PREV_Y + s[i * 2 + 1]), (u8)(g_Next + 1));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:994: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:996: }
	inc	sp
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:999: static void Preview_Box(void)
;	---------------------------------
; Function Preview_Box
; ---------------------------------
_Preview_Box:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1001: Put(PREV_X - 1, PREV_Y - 1, T_BOX_TL);
	ld	a, #0x0a
	push	af
	inc	sp
	ld	l, #0x03
	ld	a, #0x17
	call	_Put
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1002: Fill(PREV_X, PREV_Y - 1, 4, 1, T_BOX_H);
	ld	hl, #0xb01
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	l, #0x03
	ld	a, #0x18
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1003: Put(PREV_X + 4, PREV_Y - 1, T_BOX_TR);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	l, #0x03
	ld	a, #0x1c
	call	_Put
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1004: Fill(PREV_X - 1, PREV_Y, 1, 3, T_BOX_V);
	ld	hl, #0xd03
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x04
	ld	a, #0x17
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1005: Fill(PREV_X + 4, PREV_Y, 1, 3, T_BOX_V);
	ld	hl, #0xd03
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x04
	ld	a, #0x1c
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1006: Put(PREV_X - 1, PREV_Y + 3, T_BOX_BL);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	l, #0x07
	ld	a, #0x17
	call	_Put
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1007: Fill(PREV_X, PREV_Y + 3, 4, 1, T_BOX_H);
	ld	hl, #0xb01
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	l, #0x07
	ld	a, #0x18
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1008: Put(PREV_X + 4, PREV_Y + 3, T_BOX_BR);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	l, #0x07
	ld	a, #0x1c
	call	_Put
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1009: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1012: static void Hud_Figures(void)
;	---------------------------------
; Function Hud_Figures
; ---------------------------------
_Hud_Figures:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1014: Num(LEFT_X, 3, g_Score, 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1015: Num(LEFT_X, 9, (u32)g_Level + 1, 3);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1016: Num(LEFT_X, 12, g_Lines, 4);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1017: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1020: static void Stat_Num(u8 k)
;	---------------------------------
; Function Stat_Num
; ---------------------------------
_Stat_Num:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
	ld	-1 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1022: u16 n = g_Stat[k];
	ld	bc, #_g_Stat+0
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1024: g_Buf[0] = (u8)('0' + n / 100);
	push	bc
	ld	de, #0x0064
	ld	l, c
	ld	h, b
	call	__divuint
	pop	bc
	ld	a, e
	add	a, #0x30
	ld	(#_g_Buf), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1025: g_Buf[1] = (u8)('0' + (n / 10) % 10);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1026: g_Buf[2] = (u8)('0' + n % 10);
	ld	de, #0x000a
	ld	l, c
	ld	h, b
	call	__moduint
	ld	a, e
	add	a, #0x30
	ld	(#(_g_Buf + 2)), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1027: VDP_WriteVRAM_16K(g_Buf, NameAddr(RIGHT_X + 3, (u8)(STAT_Y + k)), 3);
	ld	a, -1 (ix)
	add	a, #0x0f
	ld	l, a
	ld	a, #0x1a
	call	_NameAddr
	ld	hl, #0x0003
	push	hl
	ld	hl, #_g_Buf
	call	_VDP_WriteVRAM_16K
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1028: }
	inc	sp
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1031: static void Stat_Draw(void)
;	---------------------------------
; Function Stat_Draw
; ---------------------------------
_Stat_Draw:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1035: for (k = 0; k < 7; k++)
	ld	e, #0x00
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1037: Put(RIGHT_X, (u8)(STAT_Y + k), (u8)(T_ICON + k * 2));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1038: Put(RIGHT_X + 1, (u8)(STAT_Y + k), (u8)(T_ICON + k * 2 + 1));
	ld	a, h
	add	a, #0xe1
	push	de
	push	af
	inc	sp
	ld	a, #0x18
	call	_Put
	pop	de
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1039: Stat_Num(k);
	push	de
	ld	a, e
	call	_Stat_Num
	pop	de
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1035: for (k = 0; k < 7; k++)
	inc	e
	ld	a, e
	sub	a, #0x07
	jr	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1041: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1044: static void Hud(void)
;	---------------------------------
; Function Hud
; ---------------------------------
_Hud:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1046: Text(LEFT_X, 2, "POINTS", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_3
	push	hl
	ld	l, #0x02
	ld	a, #0x01
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1047: Text(LEFT_X, 5, "RECORD", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_4
	push	hl
	ld	l, #0x05
	ld	a, #0x01
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1048: Num(LEFT_X, 6, g_Hi, 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1049: Text(LEFT_X, 8, "LEVEL", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_5
	push	hl
	ld	l, #0x08
	ld	a, #0x01
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1050: Text(LEFT_X, 11, "LINES", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_6
	push	hl
	ld	l, #0x0b
	ld	a, #0x01
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1051: Text(RIGHT_X, 2, "NEXT", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_7
	push	hl
	ld	l, #0x02
	ld	a, #0x17
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1052: Preview_Box();
	call	_Preview_Box
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1053: Text(RIGHT_X, 9, "F1 PAUSE", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_8
	push	hl
	ld	l, #0x09
	ld	a, #0x17
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1054: Text(RIGHT_X, 10, "M MUSIC", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_9
	push	hl
	ld	l, #0x0a
	ld	a, #0x17
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1055: Text(RIGHT_X, 11, "ESC QUIT", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_10
	push	hl
	ld	l, #0x0b
	ld	a, #0x17
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1056: Stat_Draw();
	call	_Stat_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1057: Hud_Figures();
	call	_Hud_Figures
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1058: Preview();
	call	_Preview
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1059: Music_Name();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1060: }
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1064: static u8 NextRand(void)
;	---------------------------------
; Function NextRand
; ---------------------------------
_NextRand:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1066: u8 p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1068: if (p == g_Last)
	ld	a, (_g_Last)
	sub	a, e
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1069: p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1070: g_Last = p;
	ld	hl, #_g_Last
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1071: return p;
	ld	a,e
	ld	(hl),a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1072: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1079: static void Spawn(void)
;	---------------------------------
; Function Spawn
; ---------------------------------
_Spawn:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1081: g_Kind = g_Next;
	ld	a, (_g_Next+0)
	ld	(#_g_Kind), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1082: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1083: if (g_Stat[g_Kind] < 999)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1084: g_Stat[g_Kind]++;
	inc	bc
	ld	(hl), c
	inc	hl
	ld	(hl), b
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1085: Stat_Num(g_Kind);
	ld	a, (_g_Kind)
	call	_Stat_Num
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1086: g_Rot = 0;
	xor	a, a
	ld	(#_g_Rot), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1087: g_PX = 3;
	ld	hl, #_g_PX
	ld	(hl), #0x03
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1088: g_PY = 0;
	xor	a, a
	ld	(#_g_PY), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1089: g_Fall = g_Period;
	ld	a, (_g_Period+0)
	ld	(#_g_Fall), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1090: Preview();
	call	_Preview
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1091: if (!Fit(g_PX, g_PY, 0))
	xor	a, a
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, (_g_PX)
	call	_Fit
	or	a, a
	jr	nz, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1093: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1094: GoOver();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1095: return;
	jp	_GoOver
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1097: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1098: DrawActive(TRUE);
	ld	a, #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1099: }
	jp	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1102: static u8 FindLines(void)
;	---------------------------------
; Function FindLines
; ---------------------------------
_FindLines:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1106: for (y = 0; y < 20; y++)
	ld	-3 (ix), #0x00
	ld	-2 (ix), #0x00
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1108: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1110: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1112: if (!g_Field[y * 10 + x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1114: full = FALSE;
	ld	-4 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1115: break;
	jp	00103$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1110: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00107$
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1118: if (full)
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1119: g_ClearY[n++] = y;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1106: for (y = 0; y < 20; y++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x14
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1121: g_ClearN = n;
	ld	a, -3 (ix)
	ld	(#_g_ClearN), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1122: return n;
	ld	a, -3 (ix)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1123: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1126: static void FlashLines(void)
;	---------------------------------
; Function FlashLines
; ---------------------------------
_FlashLines:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1130: for (i = 0; i < g_ClearN; i++)
	ld	c, #0x00
00103$:
	ld	a, c
	ld	hl, #_g_ClearN
	sub	a, (hl)
	ret	nc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1131: Fill(WELL_X, (u8)(WELL_Y + g_ClearY[i]), 10, 1, T_FLASH);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1130: for (i = 0; i < g_ClearN; i++)
	inc	c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1132: }
	jp	00103$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1136: static void Collapse(void)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1140: while (y >= 0)
	ld	-2 (ix), #0x13
00110$:
	bit	7, -2 (ix)
	jp	nz, 00122$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1142: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1144: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00113$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1146: if (!g_Field[(u8)y * 10 + x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1148: full = FALSE;
	ld	-4 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1149: break;
	jp	00103$
00114$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1144: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00113$
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1152: if (full)
	ld	a, -4 (ix)
	or	a, a
	jp	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1156: for (yy = y; yy > 0; yy--)
	ld	a, -2 (ix)
	ld	-8 (ix), a
00118$:
	xor	a, a
	sub	a, -8 (ix)
	jr	nc, 00143$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1158: for (x = 0; x < 10; x++)
	ld	a, -8 (ix)
	dec	a
	ld	-7 (ix), a
	ld	-1 (ix), #0x00
00115$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1159: g_Field[(u8)yy * 10 + x] = g_Field[(u8)(yy - 1) * 10 + x];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1158: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00115$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1156: for (yy = y; yy > 0; yy--)
	ld	a, -7 (ix)
	ld	-8 (ix), a
	jp	00118$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1161: for (x = 0; x < 10; x++)
00143$:
	ld	c, #0x00
00120$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1162: g_Field[x] = 0;
	ld	l, c
	ld	h, #0x00
	ld	de, #_g_Field
	add	hl, de
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1161: for (x = 0; x < 10; x++)
	inc	c
	ld	a, c
	sub	a, #0x0a
	jr	c, 00120$
	jp	00110$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1165: y--;
	dec	-2 (ix)
	jp	00110$
00122$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1167: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1171: static void AddScore(void)
;	---------------------------------
; Function AddScore
; ---------------------------------
_AddScore:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1173: g_Score += (u32)g_Pts[g_ClearN] * (u32)(g_Level + 1);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1174: g_Lines = (u16)(g_Lines + g_ClearN);
	ld	hl, (_g_Lines)
	pop	bc
	push	bc
	add	hl, bc
	ld	(_g_Lines), hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1175: while ((g_Level < 20) && (g_Lines >= (u16)(g_Level + 1) * 10))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1177: g_Level++;
	ld	hl, #_g_Level
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1178: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
	jp	00102$
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1180: Hud_Figures();
	call	_Hud_Figures
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1181: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1185: static void Piece_Lock(void)
;	---------------------------------
; Function Piece_Lock
; ---------------------------------
_Piece_Lock:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1188: const u8* s = g_Shape[g_Kind][g_Rot];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1190: for (i = 0; i < 4; i++)
	ld	e, #0x00
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1192: i8 x = (i8)(g_PX + (i8)s[i * 2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1193: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	pop	hl
	push	hl
	inc	hl
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1195: if ((x >= 0) && (x < 10) && (y >= 0) && (y < 20))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1196: g_Field[(u8)y * 10 + (u8)x] = (u8)(g_Kind + 1);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1190: for (i = 0; i < 4; i++)
	inc	e
	ld	a, e
	sub	a, #0x04
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1198: Sfx_Beep(0x220, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, #0x0220
	call	_Sfx_Beep
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1199: if (FindLines())
	call	_FindLines
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1201: FlashLines();
	call	_FlashLines
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1202: g_ClearT = g_Hz50 ? 15 : 18;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0f
	jr	nz, 00114$
	ld	a, #0x12
00114$:
	ld	(#_g_ClearT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1203: g_State = ST_CLEAR;
	ld	hl, #_g_State
	ld	(hl), #0x03
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1204: return;
	jp	00111$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1206: Spawn();
	call	_Spawn
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1207: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1210: static void MoveX(i8 d)
;	---------------------------------
; Function MoveX
; ---------------------------------
_MoveX:
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1212: if (!Fit((i8)(g_PX + d), g_PY, g_Rot))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1213: return;
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1214: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1215: g_PX = (i8)(g_PX + d);
	ld	hl, #_g_PX
	ld	a, c
	add	a, (hl)
	ld	(hl), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1216: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1217: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1218: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1223: static void Rotate(u8 step)
;	---------------------------------
; Function Rotate
; ---------------------------------
_Rotate:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1225: u8 nrot = (u8)((g_Rot + step) & 3);
	ld	hl, #_g_Rot
	add	a, (hl)
	and	a, #0x03
	ld	-1 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1229: test[0] = g_PX;
	ld	a, (_g_PX+0)
	ld	-4 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1230: test[1] = (i8)(g_PX - 1);
	ld	a, (_g_PX+0)
	dec	a
	ld	-3 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1231: test[2] = (i8)(g_PX + 1);
	ld	a, (_g_PX+0)
	inc	a
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1232: for (i = 0; i < 3; i++)
	ld	e, #0x00
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1234: if (Fit(test[i], g_PY, nrot))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1236: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1237: g_PX = test[i];
	ld	a, (bc)
	ld	(#_g_PX), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1238: g_Rot = nrot;
	ld	a, -1 (ix)
	ld	(#_g_Rot), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1239: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1240: Sfx_Beep(0x0C0, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x00c0
	call	_Sfx_Beep
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1241: return;
	jp	00106$
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1232: for (i = 0; i < 3; i++)
	inc	e
	ld	a, e
	sub	a, #0x03
	jr	c, 00104$
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1244: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1248: static void Shift(void)
;	---------------------------------
; Function Shift
; ---------------------------------
_Shift:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1250: if (g_HoldLeft && !g_HoldRight)
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	z, 00118$
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	nz, 00118$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1252: if (g_EdgeLeft)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1254: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1255: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1257: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1258: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1261: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1262: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00118$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1265: else if (g_HoldRight && !g_HoldLeft)
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	z, 00114$
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	nz, 00114$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1267: if (g_EdgeRight)
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1269: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1270: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1272: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1273: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1276: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1277: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00114$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1281: g_Das = 0;
	xor	a, a
	ld	(#_g_Das), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1282: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1287: static void Fall(void)
;	---------------------------------
; Function Fall
; ---------------------------------
_Fall:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1289: u8 fast = g_Period;
	ld	a, (_g_Period)
	ld	c, a
	ld	b, c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1291: if (fast > 2)
	ld	a, #0x02
	sub	a, c
	jr	nc, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1292: fast = 2;
	ld	b, #0x02
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1295: if (g_EdgeDown)
	ld	a, (_g_EdgeDown+0)
	or	a, a
	jr	z, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1296: g_Fall = 0;
	xor	a, a
	ld	(#_g_Fall), a
	jp	00108$
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1297: else if (g_HoldDown && (g_Fall > fast))
	ld	a, (_g_HoldDown+0)
	or	a, a
	jr	z, 00108$
	ld	a, b
	ld	hl, #_g_Fall
	sub	a, (hl)
	jr	nc, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1298: g_Fall = fast;
	ld	hl, #_g_Fall
	ld	(hl), b
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1299: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
	jr	z, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1300: g_Fall--;
	ld	hl, #_g_Fall
	dec	(hl)
00110$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1301: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1302: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1303: g_Fall = g_Period;
	ld	hl, #_g_Fall
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1304: if (Fit(g_PX, (i8)(g_PY + 1), g_Rot))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1306: DrawActive(FALSE);
	xor	a, a
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1307: g_PY++;
	ld	hl, #_g_PY
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1308: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1309: if (g_HoldDown)
	ld	a, (_g_HoldDown+0)
	or	a, a
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1311: g_Score++;
	ld	iy, #_g_Score
	inc	0 (iy)
	jr	nz, 00184$
	inc	1 (iy)
	jr	nz, 00184$
	inc	2 (iy)
	jr	nz, 00184$
	inc	3 (iy)
00184$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1312: Num(LEFT_X, 3, g_Score, 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1316: Piece_Lock();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1317: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1323: static void Logo(void)
;	---------------------------------
; Function Logo
; ---------------------------------
_Logo:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-20
	add	hl, sp
	ld	sp, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1326: const Fly* f = g_Fly;
	ld	-4 (ix), #<(_g_Fly)
	ld	-3 (ix), #>(_g_Fly)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1328: for (i = 0; i < FLY_N; i++, f++)
	ld	-2 (ix), #0x00
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1330: const u8* s = g_Shape[f->k0][f->sr];
	ld	a, -4 (ix)
	ld	-16 (ix), a
	ld	a, -3 (ix)
	ld	-15 (ix), a
	ld	l, -16 (ix)
	ld	h, -15 (ix)
	ld	a, (hl)
	ld	-1 (ix), a
	ld	-6 (ix), a
	ld	-5 (ix), #0x00
	ld	b, #0x05
00137$:
	sla	-6 (ix)
	rl	-5 (ix)
	djnz	00137$
	ld	a, #<(_g_Shape)
	add	a, -6 (ix)
	ld	-8 (ix), a
	ld	a, #>(_g_Shape)
	adc	a, -5 (ix)
	ld	-7 (ix), a
	ld	a, -4 (ix)
	ld	-6 (ix), a
	ld	a, -3 (ix)
	ld	-5 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	de, #0x0005
	add	hl, de
	ld	a, (hl)
	ld	-1 (ix), a
	add	a, a
	add	a, a
	add	a, a
	ld	-1 (ix), a
	ld	e, -8 (ix)
	ld	d, -7 (ix)
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	a, -6 (ix)
	ld	-14 (ix), a
	ld	a, -5 (ix)
	ld	-13 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1332: if (f->sy >= FLY_ROWS)	// sobe de baixo: nao faz parte do logotipo
	ld	de, #0x0004
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	a, (hl)
	sub	a, #0x14
	jp	nc, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1335: for (j = 0; j < 4; j++)
	ld	a, -6 (ix)
	ld	-12 (ix), a
	ld	a, -5 (ix)
	ld	-11 (ix), a
	ld	a, -4 (ix)
	ld	-10 (ix), a
	ld	a, -3 (ix)
	ld	-9 (ix), a
	ld	-1 (ix), #0x00
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1336: Put((u8)(f->sx + s[j * 2]), (u8)(f->sy + s[j * 2 + 1]), (u8)(f->k0 + 1));
	ld	l, -16 (ix)
	ld	h, -15 (ix)
	ld	a, (hl)
	inc	a
	ld	-8 (ix), a
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	c, (hl)
	ld	b, -1 (ix)
	xor	a, a
	sla	b
	adc	a, a
	ld	-20 (ix), b
	ld	-19 (ix), a
	pop	de
	push	de
	inc	de
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	add	hl, de
	ld	a, (hl)
	add	a, c
	ld	-6 (ix), a
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	-7 (ix), a
	ld	e, -14 (ix)
	ld	d, -13 (ix)
	pop	hl
	push	hl
	add	hl, de
	ld	-18 (ix), l
	ld	-17 (ix), h
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	a, (hl)
	ld	-5 (ix), a
	add	a, -7 (ix)
	ld	-5 (ix), a
	ld	a, -8 (ix)
	push	af
	inc	sp
	ld	l, -6 (ix)
	ld	a, -5 (ix)
	call	_Put
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1335: for (j = 0; j < 4; j++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00106$
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1328: for (i = 0; i < FLY_N; i++, f++)
	inc	-2 (ix)
	ld	de, #0x0009
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	add	hl, de
	ld	-4 (ix), l
	ld	-3 (ix), h
	ld	a, -2 (ix)
	sub	a, #0x10
	jp	c, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1338: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1342: static void Fly_Put(u8 k, u8 c, u8 r, u8 x, u8 y)
;	---------------------------------
; Function Fly_Put
; ---------------------------------
_Fly_Put:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	b, a
	ld	c, l
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1344: u8* p = g_Scr + ((u16)y << 5) + x;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1345: const u8* o = g_ShapeOff[k][r];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1346: u8 id = (u8)(c + 1);
	inc	c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1348: p[o[0]] = id;
	ld	l, (iy)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1349: p[o[1]] = id;
	push	iy
	pop	hl
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1350: p[o[2]] = id;
	push	iy
	pop	hl
	inc	hl
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1351: p[o[3]] = id;
	ld	l, 3 (iy)
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1352: }
	pop	ix
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1367: static void Fly_Init(void)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1370: const Fly* f = g_Fly;
	ld	bc, #_g_Fly+0
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1371: FlyPos* p = g_FlyP;
	ld	de, #_g_FlyP+0
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1373: for (i = 0; i < FLY_N; i++, f++, p++)
	ld	-1 (ix), #0x00
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1375: p->x = (u16)f->sx << 5;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1376: p->y = (u16)f->sy << 5;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1377: p->dx = (i8)(f->tx - f->sx);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1378: p->dy = (i8)(f->ty - f->sy);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1379: p->r = 0;
	ld	hl, #0x0006
	add	hl, de
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1380: p->turns = (u8)(((f->tr - f->sr) & 3) + 4);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1373: for (i = 0; i < FLY_N; i++, f++, p++)
	inc	-1 (ix)
	ld	hl, #0x0009
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	hl, #0x0008
	add	hl, de
	ex	de, hl
	ld	a, -1 (ix)
	sub	a, #0x10
	jp	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1382: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1390: static void Fly_Draw(void)
;	---------------------------------
; Function Fly_Draw
; ---------------------------------
_Fly_Draw:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-32
	add	hl, sp
	ld	sp, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1393: u8 start = 0;
	ld	-10 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1395: const Fly* f = g_Fly;
	ld	-5 (ix), #<(_g_Fly)
	ld	-4 (ix), #>(_g_Fly)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1397: for (i = 0; i < FLY_N; i++, f++, start += FLY_GAP)
	ld	-1 (ix), #0x00
	ld	-3 (ix), #0x00
00119$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1400: t = (u8)(g_FlyT - start);
	ld	a, (_g_FlyT+0)
	sub	a, -10 (ix)
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1401: if (g_FlyT <= start)
	ld	a, -10 (ix)
	ld	hl, #_g_FlyT
	sub	a, (hl)
	jr	c, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1402: Fly_Put(f->k0, f->k0, f->sr, f->sx, f->sy);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1403: else if (t >= FLY_LEN)
	ld	a, c
	sub	a, #0x20
	jr	c, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1405: Fly_Put(f->k1, f->c1, f->tr, f->tx, f->ty);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1406: if (t == FLY_LEN)
	ld	a, c
	sub	a, #0x20
	jp	nz, 00120$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1407: Sfx_Beep(0x220, 6);
	ld	a, #0x06
	push	af
	inc	sp
	ld	hl, #0x0220
	call	_Sfx_Beep
	jp	00120$
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1411: FlyPos* p = &g_FlyP[i];
	ld	l, -3 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_FlyP
	add	hl, de
	ex	de, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1412: u8 de = (u8)(g_Ease[t] - g_Ease[t - 1]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1414: while (de--)
	push	de
	pop	iy
	ld	-28 (ix), e
	ld	-27 (ix), d
	ld	-9 (ix), e
	ld	-8 (ix), d
00103$:
	ld	a, -2 (ix)
	dec	-2 (ix)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1416: p->x += (i16)p->dx;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1417: p->y += (i16)p->dy;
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
	ld	l, -28 (ix)
	ld	h, -27 (ix)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1418: p->r += p->turns;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1420: fly[n++] = i;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #6
	add	hl, sp
	add	hl, de
	inc	-1 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
00120$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1397: for (i = 0; i < FLY_N; i++, f++, start += FLY_GAP)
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
	sub	a, #0x10
	jp	c, 00119$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1423: while (n--)
00116$:
	ld	a, -1 (ix)
	ld	-2 (ix), a
	dec	-1 (ix)
	ld	a, -2 (ix)
	or	a, a
	jp	z, 00121$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1428: i = fly[n];
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #6
	add	hl, sp
	add	hl, de
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	a, (hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1429: f = &g_Fly[i];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1430: p = &g_FlyP[i];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1431: e = g_Ease[(u8)(g_FlyT - i * FLY_GAP)];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1434: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	a, -3 (ix)
	ld	-32 (ix), a
	ld	a, -2 (ix)
	ld	-31 (ix), a
	ld	a, -3 (ix)
	ld	-6 (ix), a
	ld	a, -2 (ix)
	ld	-5 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1433: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -10 (ix)
	ld	-30 (ix), a
	ld	a, -9 (ix)
	ld	-29 (ix), a
	ld	a, -3 (ix)
	ld	-28 (ix), a
	ld	a, -2 (ix)
	ld	-27 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1434: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1433: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	de, #0x0005
	add	hl, de
	ld	a, (hl)
	ld	-7 (ix), a
	ld	l, -28 (ix)
	ld	h, -27 (ix)
	ld	de, #0x0006
	add	hl, de
	ld	a, (hl)
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1434: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	a, -6 (ix)
	ld	-28 (ix), a
	ld	a, -5 (ix)
	ld	-27 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1433: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -2 (ix)
	rlca
	rlca
	rlca
	and	a, #0x07
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1434: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	de, #0x0010
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	de, #0x0010
	ld	l, -28 (ix)
	ld	h, -27 (ix)
	add	hl, de
	ld	-4 (ix), l
	ld	-3 (ix), h
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1433: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -7 (ix)
	add	a, -2 (ix)
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1434: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1433: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
	ld	a, -2 (ix)
	and	a, #0x03
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1434: (u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	ld	a, -6 (ix)
	ld	-5 (ix), a
	ld	a, -4 (ix)
	ld	-3 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1432: if (e < FLY_LEN / 2)
	ld	a, -8 (ix)
	sub	a, #0x10
	jr	nc, 00114$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1433: Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1436: Fly_Put(f->k1, f->c1, (u8)((f->sr + (p->r >> 5)) & 3),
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1439: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1442: static void Level_Draw(void)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1445: u8 n = (u8)(g_StartLevel + 1);
	ld	a, (_g_StartLevel)
	inc	a
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1448: b[i++] = '<';
	ld	-8 (ix), #0x3c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1449: b[i++] = ' ';
	ld	c, #0x02
	ld	-7 (ix), #0x20
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1450: if (n >= 10)
	ld	a, d
	sub	a, #0x0a
	jr	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1452: b[i++] = '1';
	ld	c, #0x03
	ld	-6 (ix), #0x31
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1453: n -= 10;
	ld	a, d
	add	a, #0xf6
	ld	d, a
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1455: b[i++] = (c8)('0' + n);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1456: b[i++] = ' ';
	ld	e, c
	inc	c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x20
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1457: b[i++] = '>';
	ld	e, c
	inc	c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x3e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1458: b[i] = 0;
	ld	e, c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1459: Fill(17, 14, 8, 1, T_BLANK);
	ld	hl, #0x2001
	push	hl
	ld	a, #0x08
	push	af
	inc	sp
	ld	l, #0x0e
	ld	a, #0x11
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1460: Text(17, 14, b, F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	hl, #1
	add	hl, sp
	push	hl
	ld	l, #0x0e
	ld	a, #0x11
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1461: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1464: static void GoTitle(void)
;	---------------------------------
; Function GoTitle
; ---------------------------------
_GoTitle:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1466: Cls();
	call	_Cls
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1467: Logo();
	call	_Logo
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1468: TextC(0, 32, 8, "W A V E", F_WHITE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1469: Text(8, 10, "RECORD", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_12
	push	hl
	ld	l, #0x0a
	ld	a, #0x08
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1470: Num(17, 10, g_Hi, 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1471: Text(8, 12, "LAST", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_13
	push	hl
	ld	l, #0x0c
	ld	a, #0x08
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1472: Num(17, 12, g_Score, 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1473: Text(8, 14, "LEVEL", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_14
	push	hl
	ld	l, #0x0e
	ld	a, #0x08
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1474: Level_Draw();
	call	_Level_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1475: Text(9, 17, "PRESS", F_CYAN);
	ld	a, #0x40
	push	af
	inc	sp
	ld	hl, #___str_15
	push	hl
	ld	l, #0x11
	ld	a, #0x09
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1476: Text(16, 17, "SPACE", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	hl, #___str_16
	push	hl
	ld	l, #0x11
	ld	a, #0x10
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1477: TextC(0, 32, 20, "F1 PAUSE   M MUSIC", F_CYAN);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1478: Music_Name();
	call	_Music_Name
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1479: g_Tick = 0;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1480: g_Paused = 0;
	xor	a, a
	ld	(#_g_Tick), a
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1481: g_State = ST_TITLE;
	xor	a, a
	ld	(#_g_State), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1482: Music_Play();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1483: }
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1488: static void GoFly(void)
;	---------------------------------
; Function GoFly
; ---------------------------------
_GoFly:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1490: Fill(0, FLY_ROWS, 32, FOOT_Y - FLY_ROWS, T_BLANK);
	ld	hl, #0x2003
	push	hl
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0x14
	xor	a, a
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1491: Fly_Init();
	call	_Fly_Init
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1492: g_FlyT = 0;
	xor	a, a
	ld	(#_g_FlyT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1493: g_State = ST_FLY;
	ld	hl, #_g_State
	ld	(hl), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1494: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1497: static void GoPlay(void)
;	---------------------------------
; Function GoPlay
; ---------------------------------
_GoPlay:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1501: for (i = 0; i < 200; i++)
	ld	bc, #0x0000
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1502: g_Field[i] = 0;
	ld	hl, #_g_Field
	add	hl, bc
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1501: for (i = 0; i < 200; i++)
	inc	bc
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xc8
	ld	a, d
	sbc	a, #0x00
	jr	c, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1503: g_Level = g_StartLevel;
	ld	a, (_g_StartLevel+0)
	ld	(#_g_Level), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1504: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1505: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1506: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1507: for (i = 0; i < 7; i++)
	ld	bc, #_g_Stat+0
	ld	de, #0x0000
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1508: g_Stat[i] = 0;
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1507: for (i = 0; i < 7; i++)
	inc	de
	ld	l, e
	ld	h, d
	ld	a, l
	sub	a, #0x07
	ld	a, h
	sbc	a, #0x00
	jr	c, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1509: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1510: g_Paused = 0;
	xor	a, a
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1511: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1512: Cls();
	call	_Cls
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1513: Header();
	call	_Header
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1514: Frame();
	call	_Frame
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1515: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1516: Spawn();
	call	_Spawn
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1517: if (g_State != ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
	jp	z, _Hud
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1518: return;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1519: Hud();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1520: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1523: static void GoOver(void)
;	---------------------------------
; Function GoOver
; ---------------------------------
_GoOver:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1525: u8 record = (g_Score > g_Hi);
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:70: inline void WaveGame_Fade(u8 sec) { io_WaveGame = WAVEGAME_CMD_FADE | (sec & 0b00001111); }
	ld	a, #0x02
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1528: g_WaveHold = 0;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1529: g_Paused = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1530: if (record)
	ld	a, c
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1532: g_Hi = g_Score;
	push	bc
	ld	de, #_g_Hi
	ld	hl, #_g_Score
	ld	bc, #4
	ldir
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1533: Num(LEFT_X, 6, g_Hi, 8);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1535: Well_Band(7, record ? 7 : 4);
	ld	a, c
	or	a, a
	ld	l, #0x07
	jr	nz, 00109$
	ld	l, #0x04
00109$:
	push	bc
	ld	a, #0x07
	call	_Well_Band
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1536: WellText(8, "END OF", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	de, #___str_18
	ld	a, #0x08
	call	_WellText
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1537: WellText(9, "GAME", F_WHITE);
	xor	a, a
	push	af
	inc	sp
	ld	de, #___str_19
	ld	a, #0x09
	call	_WellText
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1538: if (record)
	ld	a, c
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1540: WellText(11, "NEW", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #___str_20
	ld	a, #0x0b
	call	_WellText
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1541: WellText(12, "RECORD", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #___str_21
	ld	a, #0x0c
	call	_WellText
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1543: Fill(0, FOOT_Y, 32, 1, T_BLANK);
	ld	hl, #0x2001
	push	hl
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0x17
	xor	a, a
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1544: TextC(0, 32, FOOT_Y, "SPACE CONTINUES", F_WHITE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1545: g_State = ST_OVER;
	ld	hl, #_g_State
	ld	(hl), #0x04
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1546: }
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1554: static void Input_Read(void)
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/joystick.h:157: u8 in = ~Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
	cpl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1557: u8 dir = Joystick_GetDirection(JOY_PORT_1);
	and	a, #0x0f
	ld	c, a
	ld	b, c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1558: u8 left = Keyboard_IsKeyPressed(KEY_LEFT) || (dir & JOY_INPUT_DIR_LEFT);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1559: u8 right = Keyboard_IsKeyPressed(KEY_RIGHT) || (dir & JOY_INPUT_DIR_RIGHT);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1560: u8 down = Keyboard_IsKeyPressed(KEY_DOWN) || (dir & JOY_INPUT_DIR_DOWN);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1561: u8 up = Keyboard_IsKeyPressed(KEY_UP) || (dir & JOY_INPUT_DIR_UP);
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1562: u8 joy = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_A);
	and	a, #0x10
	ld	a, #0x01
	jr	z, 00396$
	xor	a, a
00396$:
	ld	-9 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1563: u8 joy2 = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_B);
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00398$
	xor	a, a
00398$:
	ld	-8 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1564: u8 graph = Keyboard_IsKeyPressed(KEY_GRAPH);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00400$
	xor	a, a
00400$:
	ld	-7 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1565: u8 space = Keyboard_IsKeyPressed(KEY_SPACE);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x01
	ld	a, #0x01
	jr	z, 00402$
	xor	a, a
00402$:
	ld	-6 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1566: u8 f1 = Keyboard_IsKeyPressed(KEY_F1);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00404$
	xor	a, a
00404$:
	ld	-5 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1567: u8 esc = Keyboard_IsKeyPressed(KEY_ESC);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00406$
	xor	a, a
00406$:
	ld	-4 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1568: u8 m = Keyboard_IsKeyPressed(KEY_M);
	ld	l, #0x04
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00408$
	xor	a, a
00408$:
	ld	-3 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1569: u8 ret = Keyboard_IsKeyPressed(KEY_RETURN);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	ld	a, #0x01
	jr	z, 00410$
	xor	a, a
00410$:
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1570: u8 k1 = Keyboard_IsKeyPressed(KEY_1);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x02
	ld	a, #0x01
	jr	z, 00412$
	xor	a, a
00412$:
	ld	-1 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1571: u8 k2 = Keyboard_IsKeyPressed(KEY_2);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00414$
	xor	a, a
00414$:
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1572: u8 k3 = Keyboard_IsKeyPressed(KEY_3);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x08
	ld	a, #0x01
	jr	z, 00416$
	xor	a, a
00416$:
	ld	b, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1574: g_HoldLeft = left;
	ld	a, -11 (ix)
	ld	(#_g_HoldLeft), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1575: g_HoldRight = right;
	ld	hl, #_g_HoldRight
	ld	(hl), e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1576: g_HoldDown = down;
	ld	hl, #_g_HoldDown
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1577: g_EdgeLeft = left && !pLeft;
	ld	a, -11 (ix)
	or	a, a
	jr	z, 00131$
	ld	a, (_Input_Read_pLeft_10000_1082+0)
	or	a, a
	jr	z, 00132$
00131$:
	xor	a, a
	jp	00133$
00132$:
	ld	a, #0x01
00133$:
	ld	(#_g_EdgeLeft), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1578: g_EdgeRight = right && !pRight;
	ld	a, e
	or	a, a
	jr	z, 00134$
	ld	a, (_Input_Read_pRight_10000_1082+0)
	or	a, a
	jr	z, 00135$
00134$:
	xor	a, a
	jp	00136$
00135$:
	ld	a, #0x01
00136$:
	ld	(#_g_EdgeRight), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1579: g_EdgeDown = down && !pDown;
	ld	a, c
	or	a, a
	jr	z, 00137$
	ld	a, (_Input_Read_pDown_10000_1082+0)
	or	a, a
	jr	z, 00138$
00137$:
	xor	a, a
	jp	00139$
00138$:
	ld	a, #0x01
00139$:
	ld	(#_g_EdgeDown), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1580: g_EdgeRot = (up && !pUp) || (space && !pSpace) || (joy && !pJoy);
	ld	a, -10 (ix)
	or	a, a
	jr	z, 00148$
	ld	a, (_Input_Read_pUp_10000_1082+0)
	or	a, a
	jr	z, 00141$
00148$:
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00145$
	ld	a, (_Input_Read_pSpace_10000_1082+0)
	or	a, a
	jr	z, 00141$
00145$:
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00140$
	ld	a, (_Input_Read_pJoy_10000_1082+0)
	or	a, a
	jr	z, 00141$
00140$:
	xor	a, a
	jp	00142$
00141$:
	ld	a, #0x01
00142$:
	ld	(#_g_EdgeRot), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1581: g_EdgeRotL = (graph && !pGraph) || (joy2 && !pJoy2);
	ld	a, -7 (ix)
	or	a, a
	jr	z, 00160$
	ld	a, (_Input_Read_pGraph_10000_1082+0)
	or	a, a
	jr	z, 00156$
00160$:
	ld	a, -8 (ix)
	or	a, a
	jr	z, 00155$
	ld	a, (_Input_Read_pJoy2_10000_1082+0)
	or	a, a
	jr	z, 00156$
00155$:
	xor	a, a
	jp	00157$
00156$:
	ld	a, #0x01
00157$:
	ld	(#_g_EdgeRotL), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1582: g_EdgeSpace = space && !pSpace;
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00164$
	ld	a, (_Input_Read_pSpace_10000_1082+0)
	or	a, a
	jr	z, 00165$
00164$:
	xor	a, a
	jp	00166$
00165$:
	ld	a, #0x01
00166$:
	ld	(#_g_EdgeSpace), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1583: g_EdgeJoy = joy && !pJoy;
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00167$
	ld	a, (_Input_Read_pJoy_10000_1082+0)
	or	a, a
	jr	z, 00168$
00167$:
	xor	a, a
	jp	00169$
00168$:
	ld	a, #0x01
00169$:
	ld	(#_g_EdgeJoy), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1584: g_EdgeF1 = f1 && !pF1;
	ld	a, -5 (ix)
	or	a, a
	jr	z, 00170$
	ld	a, (_Input_Read_pF1_10000_1082+0)
	or	a, a
	jr	z, 00171$
00170$:
	xor	a, a
	jp	00172$
00171$:
	ld	a, #0x01
00172$:
	ld	(#_g_EdgeF1), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1585: g_EdgeEsc = esc && !pEsc;
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00173$
	ld	a, (_Input_Read_pEsc_10000_1082+0)
	or	a, a
	jr	z, 00174$
00173$:
	xor	a, a
	jp	00175$
00174$:
	ld	a, #0x01
00175$:
	ld	(#_g_EdgeEsc), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1586: g_EdgeM = m && !pM;
	ld	a, -3 (ix)
	or	a, a
	jr	z, 00176$
	ld	a, (_Input_Read_pM_10000_1082+0)
	or	a, a
	jr	z, 00177$
00176$:
	xor	a, a
	jp	00178$
00177$:
	ld	a, #0x01
00178$:
	ld	(#_g_EdgeM), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1587: g_EdgeRet = ret && !pRet;
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00179$
	ld	a, (_Input_Read_pRet_10000_1082+0)
	or	a, a
	jr	z, 00180$
00179$:
	xor	a, a
	jp	00181$
00180$:
	ld	a, #0x01
00181$:
	ld	(#_g_EdgeRet), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1588: g_Edge1 = k1 && !p1;
	ld	a, -1 (ix)
	or	a, a
	jr	z, 00182$
	ld	a, (_Input_Read_p1_10000_1082+0)
	or	a, a
	jr	z, 00183$
00182$:
	xor	a, a
	jp	00184$
00183$:
	ld	a, #0x01
00184$:
	ld	(#_g_Edge1), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1589: g_Edge2 = k2 && !p2;
	ld	a, d
	or	a, a
	jr	z, 00185$
	ld	a, (_Input_Read_p2_10000_1082+0)
	or	a, a
	jr	z, 00186$
00185$:
	xor	a, a
	jp	00187$
00186$:
	ld	a, #0x01
00187$:
	ld	(#_g_Edge2), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1590: g_Edge3 = k3 && !p3;
	ld	a, b
	or	a, a
	jr	z, 00188$
	ld	a, (_Input_Read_p3_10000_1082+0)
	or	a, a
	jr	z, 00189$
00188$:
	xor	a, a
	jp	00190$
00189$:
	ld	a, #0x01
00190$:
	ld	(#_g_Edge3), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1591: pLeft = left;
	ld	a, -11 (ix)
	ld	(#_Input_Read_pLeft_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1592: pRight = right;
	ld	hl, #_Input_Read_pRight_10000_1082
	ld	(hl), e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1593: pDown = down;
	ld	hl, #_Input_Read_pDown_10000_1082
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1594: pUp = up;
	ld	a, -10 (ix)
	ld	(#_Input_Read_pUp_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1595: pJoy = joy;
	ld	a, -9 (ix)
	ld	(#_Input_Read_pJoy_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1596: pJoy2 = joy2;
	ld	a, -8 (ix)
	ld	(#_Input_Read_pJoy2_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1597: pGraph = graph;
	ld	a, -7 (ix)
	ld	(#_Input_Read_pGraph_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1598: pSpace = space;
	ld	a, -6 (ix)
	ld	(#_Input_Read_pSpace_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1599: pF1 = f1;
	ld	a, -5 (ix)
	ld	(#_Input_Read_pF1_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1600: pEsc = esc;
	ld	a, -4 (ix)
	ld	(#_Input_Read_pEsc_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1601: pM = m;
	ld	a, -3 (ix)
	ld	(#_Input_Read_pM_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1602: pRet = ret;
	ld	a, -2 (ix)
	ld	(#_Input_Read_pRet_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1603: p1 = k1;
	ld	a, -1 (ix)
	ld	(#_Input_Read_p1_10000_1082), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1604: p2 = k2;
	ld	hl, #_Input_Read_p2_10000_1082
	ld	(hl), d
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1605: p3 = k3;
	ld	hl, #_Input_Read_p3_10000_1082
	ld	(hl), b
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1606: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1609: static void Pause_Toggle(void)
;	---------------------------------
; Function Pause_Toggle
; ---------------------------------
_Pause_Toggle:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1611: g_Paused = !g_Paused;
	ld	a, (_g_Paused+0)
	sub	a, #0x01
	ld	a, #0x00
	rla
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1612: if (g_Paused)
	ld	a, (_g_Paused+0)
	or	a, a
	jr	z, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1614: if (!g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { io_WaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1617: g_WaveHold = 1;
	ld	hl, #_g_WaveHold
	ld	(hl), #0x01
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1620: Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
	ld	hl, #0x1014
	push	hl
	ld	a, #0x0a
	push	af
	inc	sp
	ld	l, #0x02
	ld	a, #0x0b
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1621: Well_Band(8, 3);
	ld	l, #0x03
	ld	a, #0x08
	call	_Well_Band
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1622: WellText(9, "PAUSE", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #___str_23
	ld	a, #0x09
	call	_WellText
	ret
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1626: if (g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { io_WaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1629: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1631: Field_Paint();
	call	_Field_Paint
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1632: if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jp	z, _FlashLines
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1633: FlashLines();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1635: DrawActive(TRUE);
	ld	a, #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1637: }
	jp	_DrawActive
___str_23:
	.ascii "PAUSE"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1640: static void Play_Keys(void)
;	---------------------------------
; Function Play_Keys
; ---------------------------------
_Play_Keys:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1642: if (g_EdgeEsc)
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1644: GoTitle();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1645: return;
	jp	nz, _GoTitle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1647: if (g_EdgeF1)
	ld	a, (_g_EdgeF1+0)
	or	a, a
	jp	z, _Song_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1648: Pause_Toggle();
	call	_Pause_Toggle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1649: Song_Keys();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1650: }
	jp	_Song_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1653: static void Title_Frame(void)
;	---------------------------------
; Function Title_Frame
; ---------------------------------
_Title_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1655: Song_Keys();
	call	_Song_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1656: if (g_EdgeLeft && g_StartLevel)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00105$
	ld	a, (_g_StartLevel+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1658: g_StartLevel--;
	ld	hl, #_g_StartLevel
	dec	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1659: Level_Draw();
	call	_Level_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1660: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
	jp	00106$
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1662: else if (g_EdgeRight && (g_StartLevel < 9))
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00106$
	ld	a, (_g_StartLevel+0)
	sub	a, #0x09
	jr	nc, 00106$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1664: g_StartLevel++;
	ld	hl, #_g_StartLevel
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1665: Level_Draw();
	call	_Level_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1666: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1669: g_Tick++;
	ld	hl, #_g_Tick
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1670: if (!(g_Tick & 31))
	ld	a, (_g_Tick)
	ld	c, a
	and	a, #0x1f
	jr	nz, 00112$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1672: if (g_Tick & 32)
	bit	5, c
	jr	z, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1673: Fill(16, 17, 6, 1, T_BLANK);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1675: Text(16, 17, "SPACE", F_YELLOW);
	ld	a, #0x80
	push	af
	inc	sp
	ld	hl, #___str_24
	push	hl
	ld	l, #0x11
	ld	a, #0x10
	call	_Text
00112$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1677: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jp	nz, _GoFly
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jp	nz, _GoFly
	ld	a, (_g_EdgeRet+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1678: GoFly();
	jp	nz, _GoFly
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1679: }
	ret
___str_24:
	.ascii "SPACE"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1697: static void Fly_Eye(void)
;	---------------------------------
; Function Fly_Eye
; ---------------------------------
_Fly_Eye:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-8
	add	hl, sp
	ld	sp, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1700: u8 s = (u8)(g_FlyT - ((FLY_N - 1) * FLY_GAP + FLY_LEN));
	ld	a, (_g_FlyT)
	add	a, #0xb3
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1705: if (s < FLY_HOLD)
	ld	c, a
	sub	a, #0x2d
	jr	nc, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1706: c = g_EyeCol[g_FlyT & 15];
	ld	bc, #_g_EyeCol+0
	ld	a, (_g_FlyT)
	and	a, #0x0f
	ld	l, a
	ld	h, #0x00
	add	hl, bc
	ld	c, (hl)
	jp	00103$
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1709: s -= FLY_HOLD;
	ld	a, c
	add	a, #0xd3
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1710: c = (s < 5) ? C_LRED : (s < 10) ? C_RED : (s < 15) ? C_DRED : C_PAGE;
	cp	a, #0x05
	jr	nc, 00111$
	ld	c, #0x09
	jp	00112$
00111$:
	cp	a, #0x0a
	jr	nc, 00113$
	ld	c, #0x08
	jp	00114$
00113$:
	sub	a, #0x0f
	jr	nc, 00115$
	ld	c, #0x06
	jp	00116$
00115$:
	ld	c, #0x01
00116$:
00114$:
00112$:
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1713: g_Scr[(FLY_EYE_Y << 5) + FLY_EYE_X] = T_EYE;
	ld	hl, #_g_Scr+398
	ld	(hl), #0x13
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1714: if (c == last)
	ld	a, (_Fly_Eye_last_10000_1163)
	sub	a, c
	jr	z, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1715: return;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1716: last = c;
	ld	hl, #_Fly_Eye_last_10000_1163
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1717: for (j = 0; j < 8; j++)
	ld	hl, #0
	add	hl, sp
	ex	de, hl
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	or	a, #0x01
	ld	c, a
	ld	b, #0x00
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1718: col[j] = (u8)((c << 4) | C_PAGE);
	ld	l, b
	ld	h, #0x00
	add	hl, de
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1717: for (j = 0; j < 8; j++)
	inc	b
	ld	a, b
	sub	a, #0x08
	jr	c, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1719: VDP_LoadColor_GM2(col, 1, T_EYE);
	ex	de, hl
	ld	de, #0x1301
	push	de
	call	_VDP_LoadColor_GM2
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1720: }
	ld	sp, ix
	pop	ix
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1725: static void Fly_Frame(void)
;	---------------------------------
; Function Fly_Frame
; ---------------------------------
_Fly_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1728: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jp	nz, _GoPlay
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jp	nz, _GoPlay
	ld	a, (_g_EdgeRet+0)
	or	a, a
	jp	nz, _GoPlay
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1730: GoPlay();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1731: return;
	jp	nz, _GoPlay
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1733: Song_Keys();
	call	_Song_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1734: g_Tick++;
	ld	hl, #_g_Tick
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1735: if (g_Tick & 1)
	ld	a, (_g_Tick)
	rrca
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1736: return;
	ret	c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1737: Mem_Set(T_BLANK, g_Scr, 32 * FLY_ROWS);
	ld	hl, #_g_Scr
	ld	(hl), #0x20
	ld	e, l
	ld	d, h
	inc	de
	ld	bc, #0x027f
	ldir
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1738: Fly_Draw();
	call	_Fly_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1740: if (g_FlyT >= (FLY_N - 1) * FLY_GAP + FLY_LEN)
	ld	a, (_g_FlyT+0)
	sub	a, #0x4d
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1741: Fly_Eye();
	call	_Fly_Eye
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1743: VDP_WriteVRAM_16K(g_Scr, VRAM_NT, 32 * FLY_ROWS);
	ld	hl, #0x0280
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_Scr
	call	_VDP_WriteVRAM_16K
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1744: g_FlyT++;
	ld	hl, #_g_FlyT
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1746: if (g_FlyT >= (FLY_N - 1) * FLY_GAP + FLY_LEN + FLY_HOLD + FLY_FADE)
	ld	a, (_g_FlyT+0)
	sub	a, #0x8f
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1750: GoPlay();
	jp	nc, _GoPlay
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1751: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1754: static void Play_Frame(void)
;	---------------------------------
; Function Play_Frame
; ---------------------------------
_Play_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1756: Play_Keys();
	call	_Play_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1757: if ((g_State != ST_PLAY) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x02
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1758: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1759: if (g_EdgeRot)
	ld	a, (_g_EdgeRot+0)
	or	a, a
	jr	z, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1760: Rotate(1);
	ld	a, #0x01
	call	_Rotate
	jp	00108$
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1761: else if (g_EdgeRotL)
	ld	a, (_g_EdgeRotL+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1762: Rotate(3);
	ld	a, #0x03
	call	_Rotate
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1763: Shift();
	call	_Shift
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1764: Fall();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1765: }
	jp	_Fall
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1768: static void Clear_Frame(void)
;	---------------------------------
; Function Clear_Frame
; ---------------------------------
_Clear_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1770: Play_Keys();
	call	_Play_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1771: if ((g_State != ST_CLEAR) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x03
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1772: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1773: if (g_ClearT)
	ld	a, (_g_ClearT+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1775: g_ClearT--;
	ld	hl, #_g_ClearT
	dec	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1776: return;
	ret
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1778: Collapse();
	call	_Collapse
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1779: AddScore();
	call	_AddScore
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1780: Field_Paint();
	call	_Field_Paint
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1781: Spawn();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1782: }
	jp	_Spawn
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1785: static void Over_Frame(void)
;	---------------------------------
; Function Over_Frame
; ---------------------------------
_Over_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1787: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1788: GoTitle();
	jp	nz, _GoTitle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1789: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1795: void main(void)
;	---------------------------------
; Function main
; ---------------------------------
_main::
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1797: VDP_SetMode(VDP_MODE_SCREEN2);
	ld	a, #0x03
	call	_VDP_SetMode
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
	xor	a, a
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp.h:724: inline void VDP_SetColor(u8 color) { VDP_RegWrite(7, color); }
	ld	l, #0x01
	ld	a, #0x07
	call	_VDP_RegWrite
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1800: VDP_ClearVRAM();
	call	_VDP_ClearVRAM
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1801: VDP_Poke_16K(0xD0, VRAM_SAT);	// sem sprites
	ld	de, #0x1b00
	ld	a, #0xd0
	call	_VDP_Poke_16K
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1802: Gfx_Init();
	call	_Gfx_Init
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1803: Cls();
	call	_Cls
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
	ld	a, #0x40
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;C:\Users\mpsantos\Desktop\msxgl\engine/src/bios.h:69: inline void BIOS_SetKeyClick(bool enable) { g_CLIKSW = enable; }
	xor	a, a
	ld	(#_g_CLIKSW), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1806: Psg_Silence();
	call	_Psg_Silence
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:190: inline u8 Sys_GetBIOSInfo() { return g_BASRVN[0]; }
	ld	a, (#_g_BASRVN + 0)
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:205: inline u8 Sys_GetFrequency() { return Sys_GetBIOSInfo() & 0x80; }
	and	a, #0x80
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:219: inline bool Sys_Is50Hz() { return Sys_GetFrequency() == SYS_FREQ_50HZ; }
	cp	a, #0x80
	ld	a, #0x01
	jr	z, 00193$
	xor	a, a
00193$:
	ld	(#_g_Hz50), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1808: g_DasDelay = g_Hz50 ? 10 : 12;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0a
	jr	nz, 00131$
	ld	a, #0x0c
00131$:
	ld	(#_g_DasDelay), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1809: g_DasRate = g_Hz50 ? 2 : 3;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x02
	jr	nz, 00133$
	ld	a, #0x03
00133$:
	ld	(#_g_DasRate), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1812: g_Hi = 0;
	xor	a, a
	ld	(_g_Hi+0), a
	ld	(_g_Hi+1), a
	ld	(_g_Hi+2), a
	ld	(_g_Hi+3), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1813: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1814: g_Level = 0;
	xor	a, a
	ld	(#_g_Level), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1815: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1816: g_Paused = 0;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1817: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_Paused), a
	ld	(#_g_WaveHold), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1818: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1819: g_Song = 0;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1820: g_StartLevel = 0;
	xor	a, a
	ld	(#_g_Song), a
	ld	(#_g_StartLevel), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1821: g_Tick = 0;
	xor	a, a
	ld	(#_g_Tick), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1822: Input_Read();
	call	_Input_Read
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1823: GoTitle();
	call	_GoTitle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1825: while (1)
00114$:
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:145: inline void Halt() { __asm__("halt"); }
	halt
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1828: Input_Read();
	call	_Input_Read
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1829: Sfx_Tick();
	call	_Sfx_Tick
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1830: if (g_State == ST_TITLE)
	ld	a, (_g_State+0)
	or	a, a
	jr	nz, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1831: Title_Frame();
	call	_Title_Frame
	jp	00114$
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1832: else if (g_State == ST_FLY)
	ld	a, (_g_State)
	dec	a
	jr	nz, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1833: Fly_Frame();
	call	_Fly_Frame
	jp	00114$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1834: else if (g_State == ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
	jr	nz, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1835: Play_Frame();
	call	_Play_Frame
	jp	00114$
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1836: else if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1837: Clear_Frame();
	call	_Clear_Frame
	jp	00114$
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1839: Over_Frame();
	call	_Over_Frame
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris MSX1 wavegame/tetris1.c:1841: }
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
