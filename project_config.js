// Tetris Wave MSX1 — screen 2, ROM plana de 32 KB. Pico+ / PicoVerse: PLA-32.
// Se o link estourar, trocar para ROM_ASCII16 (tag ASC-16).

ProjName = "tetris1";
ProjModules = [ "tetris1" ];
LibModules = [ "system", "bios", "vdp", "input", "memory", "psg", "math" ];

Machine = "1";
Target = "ROM_32K";
CheckVersion = true;
AppSignature = false;
Verbose = true;
CompileSkipOld = true;
DoRun = false;
