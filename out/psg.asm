;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module psg
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _PSG_Initialize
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
	.globl _PSG_GetTone
	.globl _PSG_GetEnvelope
	.globl _PSG_Mute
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:77: void PSG_Initialize()
;	---------------------------------
; Function PSG_Initialize
; ---------------------------------
_PSG_Initialize::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:86: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:90: void PSG_SetRegister(u8 reg, u8 value) __NAKED __PRESERVES(d, e, iyl, iyh)
;	---------------------------------
; Function PSG_SetRegister
; ---------------------------------
_PSG_SetRegister::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:115: __endasm;
	out (0xA0), a
	ld a, l
	out (0xA1), a
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:141: }
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:145: u8 PSG_GetRegister(u8 reg) __NAKED __PRESERVES(d, e, iyl, iyh)
;	---------------------------------
; Function PSG_GetRegister
; ---------------------------------
_PSG_GetRegister::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:167: __endasm;
	out (0xA0), a
	in a, (0xA2)
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:200: }
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:206: void PSG_SetTone(u8 chan, u16 period)
;	---------------------------------
; Function PSG_SetTone
; ---------------------------------
_PSG_SetTone::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:216: u8 reg = (chan * 2);
	add	a, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:217: PSG_VAR_REG = reg;
	ld	c, a
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:218: PSG_VAR_WRITE = (u8)period;
	ld	a, e
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:219: PSG_VAR_REG = ++reg;
	ld	a, c
	inc	a
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:220: PSG_VAR_WRITE = (u8)(period >> 8);
	ld	a, d
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:223: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:227: void PSG_SetNoise(u8 period)
;	---------------------------------
; Function PSG_SetNoise
; ---------------------------------
_PSG_SetNoise::
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:235: PSG_VAR_REG = PSG_REG_NOISE;
	ld	a, #0x06
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:236: PSG_VAR_WRITE = period;
	ld	a, c
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:239: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:243: void PSG_SetMixer(u8 mix)
;	---------------------------------
; Function PSG_SetMixer
; ---------------------------------
_PSG_SetMixer::
	ld	b, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:251: PSG_VAR_REG = PSG_REG_MIXER;
	ld	a, #0x07
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:252: PSG_VAR_WRITE = (PSG_VAR_READ & 0b11000000) | (~mix & 0b00111111); // Keep I/O port direction bits #6 & #7
	in	a, (_io_PSG_Stat)
	and	a, #0xc0
	ld	c, a
	ld	a, b
	cpl
	and	a, #0x3f
	or	a, c
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:255: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:259: void PSG_SetVolume(u8 chan, u8 vol)
;	---------------------------------
; Function PSG_SetVolume
; ---------------------------------
_PSG_SetVolume::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:267: PSG_VAR_REG = PSG_REG_AMP_A + chan;
	add	a, #0x08
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:268: PSG_VAR_WRITE = vol;
	ld	a, l
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:271: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:275: void PSG_SetEnvelope(u16 period)
;	---------------------------------
; Function PSG_SetEnvelope
; ---------------------------------
_PSG_SetEnvelope::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:285: PSG_VAR_REG = reg;
	ld	a, #0x0b
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:286: PSG_VAR_WRITE = (u8)period;
	ld	a, l
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:287: PSG_VAR_REG = ++reg;
	ld	a, #0x0c
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:288: PSG_VAR_WRITE = (u8)(period >> 8);
	ld	a, h
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:291: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:295: void PSG_SetShape(u8 shape)
;	---------------------------------
; Function PSG_SetShape
; ---------------------------------
_PSG_SetShape::
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:303: PSG_VAR_REG = PSG_REG_SHAPE;
	ld	a, #0x0d
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:304: PSG_VAR_WRITE = shape;
	ld	a, c
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:307: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:311: void PSG_EnableTone(u8 chan, bool val)
;	---------------------------------
; Function PSG_EnableTone
; ---------------------------------
_PSG_EnableTone::
	ld	b, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:316: PSG_VAR_REG = PSG_REG_MIXER;
	ld	a, #0x07
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:317: u8 mix = PSG_VAR_READ;
	in	a, (_io_PSG_Stat)
	ld	e, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:320: u8 bit = 1 << chan;
	ld	c, #0x01
	inc	b
	jp	00114$
00113$:
	sla	c
00114$:
	djnz	00113$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:321: mix &= ~bit;
	ld	a, c
	cpl
	and	a, e
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:323: if (val == 0)
	inc	l
	dec	l
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:324: mix |= bit;
	or	a, c
00102$:
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:329: PSG_VAR_WRITE = mix;
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:331: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:335: void PSG_EnableNoise(u8 chan, bool val)
;	---------------------------------
; Function PSG_EnableNoise
; ---------------------------------
_PSG_EnableNoise::
	ld	b, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:340: PSG_VAR_REG = PSG_REG_MIXER;
	ld	a, #0x07
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:341: u8 mix = PSG_VAR_READ;
	in	a, (_io_PSG_Stat)
	ld	e, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:344: u8 bit = 8 << chan;
	ld	c, #0x08
	inc	b
	jp	00114$
00113$:
	sla	c
00114$:
	djnz	00113$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:345: mix &= ~bit;
	ld	a, c
	cpl
	and	a, e
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:347: if (val == 0)
	inc	l
	dec	l
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:348: mix |= bit;
	or	a, c
00102$:
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:353: PSG_VAR_WRITE = mix;
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:355: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:359: void PSG_EnableEnvelope(u8 chan, bool val)
;	---------------------------------
; Function PSG_EnableEnvelope
; ---------------------------------
_PSG_EnableEnvelope::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:364: PSG_VAR_REG = PSG_REG_AMP_A + chan;
	add	a, #0x08
	out	(_io_PSG_Reg), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:365: u8 vol = PSG_VAR_READ;
	in	a, (_io_PSG_Stat)
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:368: vol &= 0x0F;
	and	a, #0x0f
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:370: if (val != 0)
	inc	l
	dec	l
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:371: vol |= PSG_F_ENV;
	set	4, a
00102$:
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:376: PSG_VAR_WRITE = vol;
	out	(_io_PSG_Data), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:378: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:382: u16 PSG_GetTone(u8 chan)
;	---------------------------------
; Function PSG_GetTone
; ---------------------------------
_PSG_GetTone::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:384: u8 reg = chan * 2;
	add	a, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:385: u8 low = PSG_GetRegister(reg);
	ld	d, a
	call	_PSG_GetRegister
	ld	e, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:386: return ((u16)PSG_GetRegister(++reg) << 8) | low;
	ld	a, d
	inc	a
	call	_PSG_GetRegister
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:387: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:391: u16 PSG_GetEnvelope()
;	---------------------------------
; Function PSG_GetEnvelope
; ---------------------------------
_PSG_GetEnvelope::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:393: u8 low = PSG_GetRegister(PSG_REG_ENV);
	ld	a, #0x0b
	call	_PSG_GetRegister
	ld	e, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:394: return ((u16)PSG_GetRegister(PSG_REG_ENV + 1) << 8) | low;
	ld	a, #0x0c
	call	_PSG_GetRegister
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:395: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:401: void PSG_Mute()
;	---------------------------------
; Function PSG_Mute
; ---------------------------------
_PSG_Mute::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:403: u8 reg = PSG_REG_AMP_A;
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:404: loop (i, PSG_DEVICE_NUM * 3)
	ld	de, #0x8
00105$:
	ld	a, d
	sub	a, #0x03
	ret	nc
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:409: PSG_SetRegister(reg, 0);
	ld	l, #0x00
	ld	a, e
	call	_PSG_SetRegister
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:410: reg++;
	inc	e
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:411: if ((reg & 0x0F) > PSG_REG_AMP_C) // Next device
	ld	a, e
	and	a, #0x0f
	cp	a, #0x0b
	jr	c, 00106$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:412: reg += 0x10 - 3;
	ld	a, e
	add	a, #0x0d
	ld	e, a
00106$:
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:404: loop (i, PSG_DEVICE_NUM * 3)
	inc	d
;C:\Users\mpsantos\Desktop\msxgl\engine/src/psg.c:414: }
	jp	00105$
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
