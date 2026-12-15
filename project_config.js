// Tetris Wave MSX1 — screen 2, ROM plana de 16 KB (pagina 1). Pico+ / PicoVerse: PLA-16.
// Se o codigo passar de 16 KB, voltar para ROM_32K (tag PLA-32).

ProjName = "tetris1";
ProjModules = [ "tetris1" ];
LibModules = [ "system", "bios", "vdp", "input", "memory", "psg", "math" ];

Machine = "1";
Target = "ROM_16K";
CheckVersion = true;
AppSignature = false;
Verbose = true;
CompileSkipOld = true;
DoRun = false;
