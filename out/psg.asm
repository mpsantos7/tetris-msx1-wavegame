;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module psg
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _PSG_SetRegister
	.globl _PSG_GetRegister
	.globl _PSG_SetTone
	.globl _PSG_SetNoise
	.globl _PSG_SetMixer
	.globl _PSG_SetVolume
	.globl _PSG_SetEnvelope
	.globl _PSG_SetShape
	.globl _PSG_EnableTone
	.globl _PSG_EnableNoise
	.globl _PSG_EnableEnvelope
	.globl _PSG_Mute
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
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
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
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:60: void PSG_SetRegister(u8 reg, u8 value)
;	---------------------------------
; Function PSG_SetRegister
; ---------------------------------
_PSG_SetRegister::
	out	(_g_PSG_RegPort), a
	ld	a, l
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:71: PSG_VAR_WRITE = value;
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:74: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:78: u8 PSG_GetRegister(u8 reg)
;	---------------------------------
; Function PSG_GetRegister
; ---------------------------------
_PSG_GetRegister::
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:89: return PSG_VAR_READ;
	in	a, (_g_PSG_StatPort)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:92: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:98: void PSG_SetTone(u8 chan, u16 period)
;	---------------------------------
; Function PSG_SetTone
; ---------------------------------
_PSG_SetTone::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:109: u8 reg = (chan * 2);
	add	a, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:110: PSG_VAR_REG = reg;
	ld	c, a
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:111: PSG_VAR_WRITE = (u8)period;
	ld	a, e
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:112: PSG_VAR_REG = ++reg;
	ld	a, c
	inc	a
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:113: PSG_VAR_WRITE = (u8)(period >> 8);
	ld	a, d
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:116: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:120: void PSG_SetNoise(u8 period)
;	---------------------------------
; Function PSG_SetNoise
; ---------------------------------
_PSG_SetNoise::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:129: PSG_VAR_REG = PSG_REG_NOISE;
	ld	a, #0x06
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:130: PSG_VAR_WRITE = period;
	ld	a, c
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:133: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:137: void PSG_SetMixer(u8 mix)
;	---------------------------------
; Function PSG_SetMixer
; ---------------------------------
_PSG_SetMixer::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:146: PSG_VAR_REG = PSG_REG_MIXER;
	ld	a, #0x07
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:147: PSG_VAR_WRITE = ~mix;
	ld	a, c
	cpl
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:150: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:154: void PSG_SetVolume(u8 chan, u8 vol)
;	---------------------------------
; Function PSG_SetVolume
; ---------------------------------
_PSG_SetVolume::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:164: PSG_VAR_REG = PSG_REG_AMP_A + chan;
	add	a, #0x08
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:165: PSG_VAR_WRITE = vol;
	ld	a, l
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:168: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:172: void PSG_SetEnvelope(u16 period)
;	---------------------------------
; Function PSG_SetEnvelope
; ---------------------------------
_PSG_SetEnvelope::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:181: PSG_VAR_REG = reg;
	ld	a, #0x0b
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:182: PSG_VAR_WRITE = (u8)period;
	ld	a, l
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:183: PSG_VAR_REG = ++reg;
	ld	a, #0x0c
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:184: PSG_VAR_WRITE = (u8)(period >> 8);
	ld	a, h
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:187: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:191: void PSG_SetShape(u8 shape)
;	---------------------------------
; Function PSG_SetShape
; ---------------------------------
_PSG_SetShape::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:199: PSG_VAR_REG = PSG_REG_SHAPE;
	ld	a, #0x0d
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:200: PSG_VAR_WRITE = shape;
	ld	a, c
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:203: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:207: void PSG_EnableTone(u8 chan, bool val)
;	---------------------------------
; Function PSG_EnableTone
; ---------------------------------
_PSG_EnableTone::
	ld	b, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:212: PSG_VAR_REG = PSG_REG_MIXER;
	ld	a, #0x07
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:213: u8 mix = PSG_VAR_READ;
	in	a, (_g_PSG_StatPort)
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:216: u8 bit = 1 << chan;
	ld	c, #0x01
	inc	b
	jp	00114$
00113$:
	sla	c
00114$:
	djnz	00113$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:217: mix &= ~bit;
	ld	a, c
	cpl
	and	a, e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:219: if (val == 0)
	inc	l
	dec	l
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:220: mix |= bit;
	or	a, c
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:225: PSG_VAR_WRITE = mix;
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:227: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:231: void PSG_EnableNoise(u8 chan, bool val)
;	---------------------------------
; Function PSG_EnableNoise
; ---------------------------------
_PSG_EnableNoise::
	ld	b, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:236: PSG_VAR_REG = PSG_REG_MIXER;
	ld	a, #0x07
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:237: u8 mix = PSG_VAR_READ;
	in	a, (_g_PSG_StatPort)
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:240: u8 bit = 8 << chan;
	ld	c, #0x08
	inc	b
	jp	00114$
00113$:
	sla	c
00114$:
	djnz	00113$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:241: mix &= ~bit;
	ld	a, c
	cpl
	and	a, e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:243: if (val == 0)
	inc	l
	dec	l
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:244: mix |= bit;
	or	a, c
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:249: PSG_VAR_WRITE = mix;
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:251: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:255: void PSG_EnableEnvelope(u8 chan, bool val)
;	---------------------------------
; Function PSG_EnableEnvelope
; ---------------------------------
_PSG_EnableEnvelope::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:260: PSG_VAR_REG = PSG_REG_AMP_A + chan;
	add	a, #0x08
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:261: u8 vol = PSG_VAR_READ;
	in	a, (_g_PSG_StatPort)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:264: vol &= 0x0F;
	and	a, #0x0f
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:266: if (val != 0)
	inc	l
	dec	l
	jr	z, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:267: vol |= PSG_F_ENV;
	set	4, a
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:272: PSG_VAR_WRITE = vol;
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:274: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:280: void PSG_Mute()
;	---------------------------------
; Function PSG_Mute
; ---------------------------------
_PSG_Mute::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:294: loop (i, 3)
	ld	c, #0x00
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:296: PSG_VAR_REG = PSG_REG_AMP_A + i;
	ld	a, c
	cp	a, #0x03
	ret	nc
	add	a, #0x08
	out	(_g_PSG_RegPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:300: PSG_VAR_WRITE = 0;
	xor	a, a
	out	(_g_PSG_DataPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:294: loop (i, 3)
	inc	c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/psg.c:304: }
	jp	00103$
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
