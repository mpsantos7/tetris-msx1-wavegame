;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module memory
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _g_StackAddress
	.globl _Mem_GetStackAddress
	.globl _Mem_Set_16b
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_g_StackAddress::
	.ds 2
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/memory.c:29: u16 Mem_GetStackAddress() __NAKED
;	---------------------------------
; Function Mem_GetStackAddress
; ---------------------------------
_Mem_GetStackAddress::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/memory.c:35: __endasm;
	ld (_g_StackAddress), sp
	ld de, (_g_StackAddress)
	ret
;C:\Users\mpsantos\Desktop\msxgl\engine/src/memory.c:36: }
;C:\Users\mpsantos\Desktop\msxgl\engine/src/memory.c:152: void Mem_Set_16b(u16 val, void* dest, u16 size) __NAKED
;	---------------------------------
; Function Mem_Set_16b
; ---------------------------------
_Mem_Set_16b::
;C:\Users\mpsantos\Desktop\msxgl\engine/src/memory.c:187: __endasm;
	push de
	ex de, hl
	ld (hl), e
	inc hl
	ld (hl), d
	inc hl
	ex de, hl
	pop hl
	pop iy
	pop bc
	dec bc
	dec bc
	ldir
mem_fill16_end:
	jp (iy)
;C:\Users\mpsantos\Desktop\msxgl\engine/src/memory.c:188: }
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
