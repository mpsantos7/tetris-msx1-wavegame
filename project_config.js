// Tetris Wave MSX1 — screen 2, ROM plana de 16 KB (pagina 1). Pico+ / PicoVerse: PLA-16.
// Se o codigo passar de 16 KB, voltar para ROM_32K (tag PLA-32).

ProjName = "tetris1";
ProjModules = [ "tetris1" ];
LibModules = [ "system", "bios", "vdp", "input", "memory", "psg", "math" ];

Machine = "1";
Target = "ROM_16K";
// Variaveis em C000h (pagina 3): unica RAM de um MSX1 de 16 KB.
// O padrao do ROM_16K e 8000h, que so existe com 32 KB ou mais.
ForceRamAddr = 0xC000;
CheckVersion = true;
AppSignature = false;
Verbose = true;
CompileSkipOld = true;
DoRun = false;
