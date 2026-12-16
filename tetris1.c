// Tetris Wave MSX1 — screen 2 (Graphic 2), musica pela porta 92h (Pico+ / PicoVerse).
// Mesma jogabilidade da versao MSX2 (projeto Tetris): pecas, gravidade, pontos e
// niveis no modelo classico (NES, niveis 0 a 9 aqui numerados de 1 a 10), poco
// 10x20, trava imediata, sem queda dura e sem reserva. Giro nos dois sentidos
// (GRAPH / gatilho 2 = anti-horario), com chute de uma casa para o lado.
// Nivel inicial escolhido na abertura. Estatistica das pecas no painel direito.
// Tudo e desenhado com tiles: os mesmos padroes e cores nos 3 tercos da tela,
// e cada quadro de jogo so escreve na tabela de nomes.
// Efeitos ficam no PSG. A musica e 01.wav, 02.wav e 03.wav ao lado da ROM.

#include "msxgl.h"
#include "psg.h"
#include "device/wavegame.h"
#include "font/font_mgl_sys1.h"

//-----------------------------------------------------------------------------
// VRAM (screen 2)

#define VRAM_NT		0x1800
#define VRAM_SAT	0x1B00

// Cores da paleta fixa do MSX1
#define C_BLACK		1
#define C_GREEN		2
#define C_LGREEN	3
#define C_DBLUE		4
#define C_LBLUE		5
#define C_DRED		6
#define C_CYAN		7
#define C_RED		8
#define C_LRED		9
#define C_DYELLOW	10
#define C_LYELLOW	11
#define C_DGREEN	12
#define C_MAGENTA	13
#define C_GRAY		14
#define C_WHITE		15

//#define C_PAGE		C_DBLUE
#define C_PAGE		C_BLACK
// Tiles. 1 a 7 sao os blocos das pecas (o mesmo numero guardado no poco).
#define T_FRAME		8
#define T_FLASH		9
#define T_BOX_TL	10
#define T_BOX_H		11
#define T_BOX_TR	12
#define T_BOX_V		13
#define T_BOX_BL	14
#define T_BOX_BR	15
#define T_WELL		16
#define T_BLANK		0x20
#define T_ICON		0xE0	// 14 tiles: miniatura de cada peca em 16x8

// Tres copias da fonte: o tile e o codigo ASCII mais o deslocamento.
#define F_WHITE		0x00
#define F_CYAN		0x40
#define F_YELLOW	0x80

#define FONT_FIRST	0x21
#define FONT_COUNT	63

//-----------------------------------------------------------------------------
// Tela (em tiles de 8x8, 32x24)

// Poco centralizado: moldura nas colunas 10 a 21, linhas 1 a 22.
#define WELL_X		11
#define WELL_Y		2
#define LEFT_X		1
#define RIGHT_X		23
#define PREV_X		24
#define PREV_Y		4
#define STAT_Y		15
#define FOOT_Y		23

#define ST_TITLE	0
#define ST_FLY		1
#define ST_PLAY		2
#define ST_CLEAR	3
#define ST_OVER		4

//-----------------------------------------------------------------------------
// Graficos

// Bloco: linha de cima clara, coluna da direita e linha de baixo escuras.
static const u8 g_PatBrick[8] = { 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0xFE, 0x00 };
static const u8 g_PatFull[8]  = { 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF };
static const u8 g_PatWell[8]  = { 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };

// Moldura fina da caixa da proxima peca: TL, H, TR, V, BL, BR
static const u8 g_PatBox[6][8] =
{
	{ 0x00, 0x00, 0x00, 0x1F, 0x1F, 0x18, 0x18, 0x18 },
	{ 0x00, 0x00, 0x00, 0xFF, 0xFF, 0x00, 0x00, 0x00 },
	{ 0x00, 0x00, 0x00, 0xF8, 0xF8, 0x18, 0x18, 0x18 },
	{ 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18 },
	{ 0x18, 0x18, 0x18, 0x1F, 0x1F, 0x00, 0x00, 0x00 },
	{ 0x18, 0x18, 0x18, 0xF8, 0xF8, 0x00, 0x00, 0x00 },
};

// Claro, base, escuro de cada bloco. Ordem: I O T S Z J L, moldura.
static const u8 g_BrickCol[8][3] =
{
	{ C_WHITE,   C_CYAN,    C_LBLUE   },
	{ C_WHITE,   C_LYELLOW, C_DYELLOW },
	{ C_WHITE,   C_MAGENTA, C_DBLUE   },
	{ C_LGREEN,  C_GREEN,   C_DGREEN  },
	{ C_LRED,    C_RED,     C_DRED    },
	{ C_CYAN,    C_LBLUE,   C_DBLUE   },
	{ C_LYELLOW, C_DYELLOW, C_DRED    },
	{ C_WHITE,   C_GRAY,    C_BLACK   },
};

// Degrade da fonte: cor de cima (linhas 0-4) e de baixo (5-7)
static const u8 g_FontCol[3][2] =
{
	{ C_WHITE,   C_GRAY    },
	{ C_CYAN,    C_LBLUE   },
	{ C_LYELLOW, C_DYELLOW },
};

// Logotipo da abertura: TETRIS em letras de 6 linhas, cada letra montada
// so com tetraminos (16 pecas). Ao comecar o jogo as mesmas pecas voam e
// montam um rosto sorridente (12x14, colunas 10 a 21, linhas 5 a 18).
// Por peca: tipo no logo, tipo no rosto, cor no rosto (tipo cuja cor usa),
// x y giro no logo, x y giro no rosto.
// x y e a origem da caixa 4x4 de g_Shape. Tipos: 0 I, 1 O, 2 T, 3 S, 4 Z, 5 J, 6 L.
// O rosto pede 4 I e nenhuma S: a S do R vira I no meio do voo.
// A boca fica toda amarela: o J da boca usa a cor do L e o L do queixo a do J.
typedef struct
{
	u8 k0, k1, c1;
	u8 sx, sy, sr;
	u8 tx, ty, tr;
} Fly;

// A animacao anda um passo a cada 2 quadros (30 passos/s a 60 Hz).
#define FLY_N		16
#define FLY_GAP		3	// passos entre a partida de uma peca e a seguinte
#define FLY_LEN		32	// passos de voo de cada peca (fixo: g_Ease tem 33 valores)
#define FLY_HOLD	45	// passos com o rosto pronto antes do jogo
#define FLY_ROWS	20	// linhas da tela (0 a 19) redesenhadas pela animacao

static const Fly g_Fly[FLY_N] =
{
	{ 0,0,0,  3, 3,1,  8,10,1 },	// T: haste
	{ 2,2,2,  4, 0,2, 12,10,0 },	// T: topo (olho)
	{ 6,6,6,  8, 0,2, 10,14,3 },	// E
	{ 5,5,5,  8, 3,0, 10, 7,3 },	// E
	{ 5,5,5,  8, 5,0, 12,16,0 },	// E
	{ 0,0,0, 11, 3,1, 14, 4,0 },	// T: haste
	{ 2,2,2, 12, 0,2, 17,10,0 },	// T: topo (olho)
	{ 0,0,0, 14, 3,1, 14,17,0 },	// R: haste
	{ 6,6,6, 16, 0,2, 12, 5,2 },	// R
	{ 6,6,6, 17, 2,0, 16,13,0 },	// R
	{ 3,0,0, 17, 4,1, 19,10,1 },	// R: perna S, vira I
	{ 5,5,5, 21, 1,1, 17, 5,2 },	// I
	{ 5,5,6, 21, 4,3, 13,13,0 },	// I (vira a boca: amarela)
	{ 6,6,6, 25, 0,2, 19, 7,1 },	// S
	{ 5,5,5, 25, 3,0, 19,14,1 },	// S
	{ 6,6,5, 25, 5,0, 17,16,0 },	// S (vira o queixo: azul)
};

// Suavizacao do voo (smoothstep de 0 a FLY_LEN)
static const u8 g_Ease[FLY_LEN + 1] =
{
	0, 0, 0, 1, 1, 2, 3, 4, 5, 6, 7, 9, 10, 12, 13, 15, 16,
	17, 19, 20, 22, 23, 25, 26, 27, 28, 29, 30, 31, 31, 32, 32, 32
};

//-----------------------------------------------------------------------------
// Pecas e regras (iguais a versao MSX2)

// 4 giros, 4 blocos, pares x,y dentro de 4x4. Ordem: I O T S Z J L.
static const u8 g_Shape[7][4][8] =
{
	{
		{ 0,1, 1,1, 2,1, 3,1 },
		{ 2,0, 2,1, 2,2, 2,3 },
		{ 0,2, 1,2, 2,2, 3,2 },
		{ 1,0, 1,1, 1,2, 1,3 },
	},
	{
		{ 1,1, 2,1, 1,2, 2,2 },
		{ 1,1, 2,1, 1,2, 2,2 },
		{ 1,1, 2,1, 1,2, 2,2 },
		{ 1,1, 2,1, 1,2, 2,2 },
	},
	{
		{ 1,0, 0,1, 1,1, 2,1 },
		{ 1,0, 1,1, 2,1, 1,2 },
		{ 0,1, 1,1, 2,1, 1,2 },
		{ 1,0, 0,1, 1,1, 1,2 },
	},
	{
		{ 1,0, 2,0, 0,1, 1,1 },
		{ 1,0, 1,1, 2,1, 2,2 },
		{ 1,1, 2,1, 0,2, 1,2 },
		{ 0,0, 0,1, 1,1, 1,2 },
	},
	{
		{ 0,0, 1,0, 1,1, 2,1 },
		{ 2,0, 1,1, 2,1, 1,2 },
		{ 0,1, 1,1, 1,2, 2,2 },
		{ 1,0, 0,1, 1,1, 0,2 },
	},
	{
		{ 0,0, 0,1, 1,1, 2,1 },
		{ 1,0, 2,0, 1,1, 1,2 },
		{ 0,1, 1,1, 2,1, 2,2 },
		{ 1,0, 1,1, 0,2, 1,2 },
	},
	{
		{ 2,0, 0,1, 1,1, 2,1 },
		{ 1,0, 1,1, 1,2, 2,2 },
		{ 0,1, 1,1, 2,1, 0,2 },
		{ 0,0, 1,0, 1,1, 1,2 },
	},
};

static const u8 g_Grav60[21] =
{
	48, 43, 38, 33, 28, 23, 18, 13, 8, 6,
	5, 5, 5, 4, 4, 4, 3, 3, 2, 2, 1
};

static const u16 g_Pts[5] = { 0, 40, 100, 300, 1200 };

static const u32 g_Pow10[8] = { 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1 };

static const c8* g_SongName[3] = { "KALINKA", "KATYUSHA", "KOROBEINIKI" };

static u8 g_Field[200];
static u8 g_State;
static u8 g_Kind;
static u8 g_Next;
static u8 g_Rot;
static u8 g_Last;
static u8 g_Level;
static u8 g_StartLevel;
static u8 g_Period;
static u8 g_Fall;
static u8 g_Das;
static u8 g_DasDelay;
static u8 g_DasRate;
static u8 g_Song;
static u8 g_Hz50;
static u8 g_Paused;
static u8 g_WaveHold;
static u8 g_ClearN;
static u8 g_ClearT;
static u8 g_ClearY[4];
static u8 g_SfxT;
static u8 g_Tick;
static i8 g_PX;
static i8 g_PY;
static u16 g_Lines;
static u16 g_Stat[7];
static u32 g_Score;
static u32 g_Hi;
static u8 g_Buf[32];
static u8 g_Scr[32 * (FLY_ROWS + 4)];	// copia das linhas de cima da tela para a animacao, com folga
static u8 g_FlyT;
// Deslocamento de cada bloco dentro de g_Scr (y * 32 + x), por peca e giro.
// Montado de g_Shape em Gfx_Init.
static u8 g_ShapeOff[7][4][4];

static u8 g_HoldLeft, g_HoldRight, g_HoldDown;
static u8 g_EdgeLeft, g_EdgeRight, g_EdgeDown, g_EdgeRot, g_EdgeRotL, g_EdgeSpace, g_EdgeJoy;
static u8 g_EdgeF1, g_EdgeEsc, g_EdgeM, g_EdgeRet;
static u8 g_Edge1, g_Edge2, g_Edge3;

//-----------------------------------------------------------------------------
// Tabela de nomes

static u16 NameAddr(u8 x, u8 y)
{
	return (u16)(VRAM_NT + ((u16)y << 5) + x);
}

static void Put(u8 x, u8 y, u8 tile)
{
	VDP_Poke_16K(tile, NameAddr(x, y));
}

static void Fill(u8 x, u8 y, u8 w, u8 h, u8 tile)
{
	while (h--)
	{
		VDP_FillVRAM_16K(tile, NameAddr(x, y), w);
		y++;
	}
}

static void Cls(void)
{
	VDP_FillVRAM_16K(T_BLANK, VRAM_NT, 32 * 24);
}

static u8 Len(const c8* s)
{
	u8 n = 0;

	while (s[n])
		n++;
	return n;
}

static void Text(u8 x, u8 y, const c8* s, u8 font)
{
	u8 n = 0;

	while (*s)
	{
		u8 c = (u8)*s++;
		g_Buf[n++] = (c > ' ') ? (u8)(c + font) : T_BLANK;
	}
	if (n)
		VDP_WriteVRAM_16K(g_Buf, NameAddr(x, y), n);
}

// Texto centrado numa faixa de w colunas a partir de x0.
static void TextC(u8 x0, u8 w, u8 y, const c8* s, u8 font)
{
	Text((u8)(x0 + (w - Len(s)) / 2), y, s, font);
}

// Numero alinhado a esquerda; o resto das colunas fica em branco.
static void Num(u8 x, u8 y, u32 v, u8 cols)
{
	u8 i, n = 0, lead = TRUE;

	for (i = 0; i < 8; i++)
	{
		u8 d = 0;

		while (v >= g_Pow10[i])
		{
			v -= g_Pow10[i];
			d++;
		}
		if (d || !lead || (i == 7))
		{
			lead = FALSE;
			g_Buf[n++] = (u8)('0' + d);
		}
	}
	while (n < cols)
		g_Buf[n++] = T_BLANK;
	VDP_WriteVRAM_16K(g_Buf, NameAddr(x, y), n);
}

//-----------------------------------------------------------------------------
// Carga dos padroes e cores

static void Tile_Load(u8 idx, const u8* pat, const u8* col)
{
	VDP_LoadPattern_GM2(pat, 1, idx);
	VDP_LoadColor_GM2(col, 1, idx);
}

// Miniatura da peca k em 2 tiles (16x8), quadradinhos de 3 px com 1 px de folga,
// centrada. A linha de cima de cada quadradinho usa a cor clara.
static void Icon_Make(u8 k)
{
	u8 pat[16], col[16];
	const u8* s = g_Shape[k][0];
	const u8* c = g_BrickCol[k];
	u8 i, minx = 3, maxx = 0, miny = 3, maxy = 0, x0, y0;

	for (i = 0; i < 16; i++)
	{
		pat[i] = 0;
		col[i] = (u8)((c[1] << 4) | C_PAGE);
	}
	for (i = 0; i < 4; i++)
	{
		u8 x = s[i * 2], y = s[i * 2 + 1];

		if (x < minx) minx = x;
		if (x > maxx) maxx = x;
		if (y < miny) miny = y;
		if (y > maxy) maxy = y;
	}
	x0 = (u8)((16 - (maxx - minx + 1) * 4) / 2);
	y0 = (u8)((8 - (maxy - miny + 1) * 4) / 2);
	for (i = 0; i < 4; i++)
	{
		u8 px = (u8)(x0 + (s[i * 2] - minx) * 4);
		u8 py = (u8)(y0 + (s[i * 2 + 1] - miny) * 4);
		// 3 pixels a partir de px nos 16 bits (tile da esquerda e da direita);
		// o quadradinho pode cruzar a divisa entre os dois tiles.
		u16 bits = (u16)(0xE000 >> px);
		u8 r;

		for (r = 0; r < 3; r++)
		{
			pat[py + r] |= (u8)(bits >> 8);
			pat[8 + py + r] |= (u8)bits;
		}
		col[py] = (u8)((c[0] << 4) | C_PAGE);
		col[8 + py] = col[py];
	}
	Tile_Load((u8)(T_ICON + k * 2), pat, col);
	Tile_Load((u8)(T_ICON + k * 2 + 1), pat + 8, col + 8);
}

static void Gfx_Init(void)
{
	u8 col[8];
	u8 i, j;

	// Blocos das pecas (1 a 7) e moldura (8)
	for (i = 0; i < 8; i++)
	{
		const u8* c = g_BrickCol[i];

		col[0] = (u8)((c[0] << 4) | c[2]);
		for (j = 1; j < 7; j++)
			col[j] = (u8)((c[1] << 4) | c[2]);
		col[7] = (u8)((c[2] << 4) | c[2]);
		Tile_Load((u8)(i + 1), g_PatBrick, col);
	}

	// Flash de linha completa
	for (j = 0; j < 8; j++)
		col[j] = (j == 7) ? (u8)((C_GRAY << 4) | C_GRAY) : (u8)((C_WHITE << 4) | C_WHITE);
	Tile_Load(T_FLASH, g_PatFull, col);

	// Caixa da proxima peca
	for (j = 0; j < 8; j++)
		col[j] = (u8)((C_LBLUE << 4) | C_PAGE);
	for (i = 0; i < 6; i++)
		Tile_Load((u8)(T_BOX_TL + i), g_PatBox[i], col);

	// Fundo do poco: preto com um ponto azul em cada casa
	for (j = 0; j < 8; j++)
		col[j] = (u8)((C_DBLUE << 4) | C_BLACK);
	Tile_Load(T_WELL, g_PatWell, col);

	// Espaco em branco da pagina (padrao zerado pelo ClearVRAM)
	for (j = 0; j < 8; j++)
		col[j] = (u8)((C_PAGE << 4) | C_PAGE);
	VDP_LoadColor_GM2(col, 1, T_BLANK);

	// Tres copias da fonte com degrade vertical
	for (i = 0; i < 3; i++)
	{
		u8 base = (u8)(FONT_FIRST + i * 0x40);

		VDP_LoadPattern_GM2(g_Font_MGL_Sys1 + 4, FONT_COUNT, base);
		for (j = 0; j < 8; j++)
			col[j] = (u8)((g_FontCol[i][(j < 5) ? 0 : 1] << 4) | C_PAGE);
		for (j = 0; j < FONT_COUNT; j++)
			VDP_LoadColor_GM2(col, 1, (u8)(base + j));
	}

	// Miniaturas da estatistica
	for (i = 0; i < 7; i++)
		Icon_Make(i);

	// Deslocamentos dos blocos para a animacao da abertura
	for (i = 0; i < 7; i++)
	{
		for (j = 0; j < 4; j++)
		{
			const u8* s = g_Shape[i][j];
			u8 b;

			for (b = 0; b < 4; b++)
				g_ShapeOff[i][j][b] = (u8)((s[b * 2 + 1] << 5) + s[b * 2]);
		}
	}
}

//-----------------------------------------------------------------------------
// Poco

static void Brick(u8 cx, u8 cy, u8 id)
{
	Put((u8)(WELL_X + cx), (u8)(WELL_Y + cy), id ? id : T_WELL);
}

static void EraseCell(u8 cx, u8 cy)
{
	Brick(cx, cy, g_Field[(u8)(cy * 10 + cx)]);
}

static void Frame(void)
{
	Fill(WELL_X - 1, WELL_Y - 1, 12, 1, T_FRAME);
	Fill(WELL_X - 1, WELL_Y + 20, 12, 1, T_FRAME);
	Fill(WELL_X - 1, WELL_Y, 1, 20, T_FRAME);
	Fill(WELL_X + 10, WELL_Y, 1, 20, T_FRAME);
	Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
}

static void Field_Paint(void)
{
	u8 x, y;
	const u8* f = g_Field;

	for (y = 0; y < 20; y++)
	{
		for (x = 0; x < 10; x++)
		{
			u8 id = *f++;
			g_Buf[x] = id ? id : T_WELL;
		}
		VDP_WriteVRAM_16K(g_Buf, NameAddr(WELL_X, (u8)(WELL_Y + y)), 10);
	}
}

// Faixa azul no meio do poco, para PAUSA e FIM DE JOGO
static void Well_Band(u8 y, u8 h)
{
	Fill(WELL_X, (u8)(WELL_Y + y), 10, h, T_BLANK);
}

static void WellText(u8 y, const c8* s, u8 font)
{
	TextC(WELL_X, 10, (u8)(WELL_Y + y), s, font);
}

static void Header(void)
{
	Text(WELL_X - 1, 0, "TETRIS", F_YELLOW);
	Text(WELL_X + 6, 0, "WAVE", F_WHITE);
}

//-----------------------------------------------------------------------------
// Som

// Registrador 7 gravado direto, valor cru (1 = desliga o canal).
// Bit 7 = 1 (porta B saida) e bit 6 = 0 (porta A entrada): e o que o
// MSX exige. PSG_SetMixer do MSXgl 1.5 inverte o valor e trocava as portas.
static void Mixer(u8 off)
{
	PSG_SetRegister(7, (u8)(0x80 | (off & 0x3F)));
}

static void Psg_Silence(void)
{
	Mixer(0x3F);
	PSG_SetVolume(0, 0);
	PSG_SetVolume(1, 0);
	PSG_SetVolume(2, 0);
	g_SfxT = 0;
}

static void Sfx_Beep(u16 period, u8 time)
{
	Mixer(0x3E);
	PSG_SetTone(0, period);
	PSG_SetVolume(0, 12);
	g_SfxT = time;
}

static void Sfx_Tick(void)
{
	if (!g_SfxT)
		return;
	g_SfxT--;
	if (!g_SfxT)
	{
		PSG_SetVolume(0, 0);
		Mixer(0x3F);
	}
	else
		PSG_SetVolume(0, (g_SfxT > 12) ? 12 : g_SfxT);
}

static void Music_Play(void)
{
	WaveGame_PlayLoop((u8)(g_Song + 1));
	g_WaveHold = 0;
}

// Rodape: "MUSICA <nome>" centrado.
static void Music_Name(void)
{
	u8 x = (u8)((32 - (7 + Len(g_SongName[g_Song]))) / 2);

	Fill(0, FOOT_Y, 32, 1, T_BLANK);
	Text(x, FOOT_Y, "MUSICA", F_CYAN);
	Text((u8)(x + 7), FOOT_Y, g_SongName[g_Song], F_WHITE);
}

static void SelectSong(u8 n)
{
	g_Song = n;
	Music_Play();
}

// Troca de musica pelas teclas 1 2 3 e M; o rodape e redesenhado.
static void Song_Keys(void)
{
	if (g_Edge1)
		SelectSong(0);
	else if (g_Edge2)
		SelectSong(1);
	else if (g_Edge3)
		SelectSong(2);
	else if (g_EdgeM)
		SelectSong((u8)((g_Song + 1) % 3));
	else
		return;
	Music_Name();
}

//-----------------------------------------------------------------------------
// Jogo

static u8 Grav(u8 level)
{
	u8 f = g_Grav60[level];

	if (g_Hz50)
	{
		f = (u8)(((u16)f * 5) / 6);
		if (!f)
			f = 1;
	}
	return f;
}

static u8 Fit(i8 px, i8 py, u8 rot)
{
	u8 i;
	const u8* s = g_Shape[g_Kind][rot];

	for (i = 0; i < 4; i++)
	{
		i8 x = (i8)(px + (i8)s[i * 2]);
		i8 y = (i8)(py + (i8)s[i * 2 + 1]);

		if ((x < 0) || (x >= 10) || (y >= 20))
			return FALSE;
		if ((y >= 0) && g_Field[(u8)y * 10 + (u8)x])
			return FALSE;
	}
	return TRUE;
}

static void DrawActive(u8 show)
{
	u8 i;
	const u8* s = g_Shape[g_Kind][g_Rot];

	for (i = 0; i < 4; i++)
	{
		i8 x = (i8)(g_PX + (i8)s[i * 2]);
		i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);

		if ((x < 0) || (x >= 10) || (y < 0) || (y >= 20))
			continue;
		if (show)
			Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
		else
			EraseCell((u8)x, (u8)y);
	}
}

static void Preview(void)
{
	u8 i;
	const u8* s = g_Shape[g_Next][0];

	Fill(PREV_X, PREV_Y, 4, 3, T_WELL);
	for (i = 0; i < 4; i++)
		Put((u8)(PREV_X + s[i * 2]), (u8)(PREV_Y + s[i * 2 + 1]), (u8)(g_Next + 1));
}

static void Preview_Box(void)
{
	Put(PREV_X - 1, PREV_Y - 1, T_BOX_TL);
	Fill(PREV_X, PREV_Y - 1, 4, 1, T_BOX_H);
	Put(PREV_X + 4, PREV_Y - 1, T_BOX_TR);
	Fill(PREV_X - 1, PREV_Y, 1, 3, T_BOX_V);
	Fill(PREV_X + 4, PREV_Y, 1, 3, T_BOX_V);
	Put(PREV_X - 1, PREV_Y + 3, T_BOX_BL);
	Fill(PREV_X, PREV_Y + 3, 4, 1, T_BOX_H);
	Put(PREV_X + 4, PREV_Y + 3, T_BOX_BR);
}

static void Hud_Figures(void)
{
	Num(LEFT_X, 3, g_Score, 8);
	Num(LEFT_X, 9, (u32)g_Level + 1, 3);
	Num(LEFT_X, 12, g_Lines, 4);
}

// Estatistica: uma linha por peca, miniatura (2 tiles) e contagem de 3 digitos.
static void Stat_Num(u8 k)
{
	u16 n = g_Stat[k];

	g_Buf[0] = (u8)('0' + n / 100);
	g_Buf[1] = (u8)('0' + (n / 10) % 10);
	g_Buf[2] = (u8)('0' + n % 10);
	VDP_WriteVRAM_16K(g_Buf, NameAddr(RIGHT_X + 3, (u8)(STAT_Y + k)), 3);
}

static void Stat_Draw(void)
{
	u8 k;

	for (k = 0; k < 7; k++)
	{
		Put(RIGHT_X, (u8)(STAT_Y + k), (u8)(T_ICON + k * 2));
		Put(RIGHT_X + 1, (u8)(STAT_Y + k), (u8)(T_ICON + k * 2 + 1));
		Stat_Num(k);
	}
}

static void Hud(void)
{
	Text(LEFT_X, 2, "POINTS", F_CYAN);
	Text(LEFT_X, 5, "RECORD", F_CYAN);
	Num(LEFT_X, 6, g_Hi, 8);
	Text(LEFT_X, 8, "LEVEL", F_CYAN);
	Text(LEFT_X, 11, "LINES", F_CYAN);
	Text(RIGHT_X, 2, "NEXT", F_CYAN);
	Preview_Box();
	Text(RIGHT_X, 9, "F1 PAUSE", F_CYAN);
	Text(RIGHT_X, 10, "M MUSIC", F_CYAN);
	Text(RIGHT_X, 11, "ESC QUIT", F_CYAN);
	Stat_Draw();
	Hud_Figures();
	Preview();
	Music_Name();
}

static u8 NextRand(void)
{
	u8 p = Math_GetRandom8() % 7;

	if (p == g_Last)
		p = Math_GetRandom8() % 7;
	g_Last = p;
	return p;
}

static void GoTitle(void);
static void GoOver(void);

static void Spawn(void)
{
	g_Kind = g_Next;
	g_Next = NextRand();
	if (g_Stat[g_Kind] < 999)
		g_Stat[g_Kind]++;
	Stat_Num(g_Kind);
	g_Rot = 0;
	g_PX = 3;
	g_PY = 0;
	g_Fall = g_Period;
	Preview();
	if (!Fit(g_PX, g_PY, 0))
	{
		DrawActive(TRUE);
		GoOver();
		return;
	}
	g_State = ST_PLAY;
	DrawActive(TRUE);
}

static u8 FindLines(void)
{
	u8 y, n = 0;

	for (y = 0; y < 20; y++)
	{
		u8 x, full = TRUE;

		for (x = 0; x < 10; x++)
		{
			if (!g_Field[y * 10 + x])
			{
				full = FALSE;
				break;
			}
		}
		if (full)
			g_ClearY[n++] = y;
	}
	g_ClearN = n;
	return n;
}

static void FlashLines(void)
{
	u8 i;

	for (i = 0; i < g_ClearN; i++)
		Fill(WELL_X, (u8)(WELL_Y + g_ClearY[i]), 10, 1, T_FLASH);
}

static void Collapse(void)
{
	i8 y = 19;

	while (y >= 0)
	{
		u8 x, full = TRUE;

		for (x = 0; x < 10; x++)
		{
			if (!g_Field[(u8)y * 10 + x])
			{
				full = FALSE;
				break;
			}
		}
		if (full)
		{
			i8 yy;

			for (yy = y; yy > 0; yy--)
			{
				for (x = 0; x < 10; x++)
					g_Field[(u8)yy * 10 + x] = g_Field[(u8)(yy - 1) * 10 + x];
			}
			for (x = 0; x < 10; x++)
				g_Field[x] = 0;
		}
		else
			y--;
	}
}

static void AddScore(void)
{
	g_Score += (u32)g_Pts[g_ClearN] * (u32)(g_Level + 1);
	g_Lines = (u16)(g_Lines + g_ClearN);
	while ((g_Level < 20) && (g_Lines >= (u16)(g_Level + 1) * 10))
	{
		g_Level++;
		g_Period = Grav(g_Level);
	}
	Hud_Figures();
}

static void Piece_Lock(void)
{
	u8 i;
	const u8* s = g_Shape[g_Kind][g_Rot];

	for (i = 0; i < 4; i++)
	{
		i8 x = (i8)(g_PX + (i8)s[i * 2]);
		i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);

		if ((x >= 0) && (x < 10) && (y >= 0) && (y < 20))
			g_Field[(u8)y * 10 + (u8)x] = (u8)(g_Kind + 1);
	}
	Sfx_Beep(0x220, 8);
	if (FindLines())
	{
		FlashLines();
		g_ClearT = g_Hz50 ? 15 : 18;
		g_State = ST_CLEAR;
		return;
	}
	Spawn();
}

static void MoveX(i8 d)
{
	if (!Fit((i8)(g_PX + d), g_PY, g_Rot))
		return;
	DrawActive(FALSE);
	g_PX = (i8)(g_PX + d);
	DrawActive(TRUE);
	Sfx_Beep(0x140, 4);
}

// step 1 = horario, 3 = anti-horario (um giro para tras).
static void Rotate(u8 step)
{
	u8 nrot = (u8)((g_Rot + step) & 3);
	i8 test[3];
	u8 i;

	test[0] = g_PX;
	test[1] = (i8)(g_PX - 1);
	test[2] = (i8)(g_PX + 1);
	for (i = 0; i < 3; i++)
	{
		if (Fit(test[i], g_PY, nrot))
		{
			DrawActive(FALSE);
			g_PX = test[i];
			g_Rot = nrot;
			DrawActive(TRUE);
			Sfx_Beep(0x0C0, 4);
			return;
		}
	}
}

static void Shift(void)
{
	if (g_HoldLeft && !g_HoldRight)
	{
		if (g_EdgeLeft)
		{
			MoveX(-1);
			g_Das = g_DasDelay;
		}
		else if (g_Das)
			g_Das--;
		else
		{
			MoveX(-1);
			g_Das = g_DasRate;
		}
	}
	else if (g_HoldRight && !g_HoldLeft)
	{
		if (g_EdgeRight)
		{
			MoveX(1);
			g_Das = g_DasDelay;
		}
		else if (g_Das)
			g_Das--;
		else
		{
			MoveX(1);
			g_Das = g_DasRate;
		}
	}
	else
		g_Das = 0;
}

static void Fall(void)
{
	u8 fast = g_Period;

	if (fast > 2)
		fast = 2;
	/* A gravidade normal fica no contador. Sem isto, a queda rapida
	   espera o resto desse tempo e a peca trava antes de descer. */
	if (g_EdgeDown)
		g_Fall = 0;
	else if (g_HoldDown && (g_Fall > fast))
		g_Fall = fast;
	if (g_Fall)
		g_Fall--;
	if (g_Fall)
		return;
	g_Fall = g_Period;
	if (Fit(g_PX, (i8)(g_PY + 1), g_Rot))
	{
		DrawActive(FALSE);
		g_PY++;
		DrawActive(TRUE);
		if (g_HoldDown)
		{
			g_Score++;
			Num(LEFT_X, 3, g_Score, 8);
		}
	}
	else
		Piece_Lock();
}

//-----------------------------------------------------------------------------
// Telas

static void Logo(void)
{
	u8 i, j;
	const Fly* f = g_Fly;

	for (i = 0; i < FLY_N; i++, f++)
	{
		const u8* s = g_Shape[f->k0][f->sr];

		for (j = 0; j < 4; j++)
			Put((u8)(f->sx + s[j * 2]), (u8)(f->sy + s[j * 2 + 1]), (u8)(f->k0 + 1));
	}
}

// Peca k no giro r com a caixa em x,y, na cor do tipo c, gravada na copia g_Scr. As linhas de
// folga no fim de g_Scr absorvem blocos que passem da linha 19 no voo.
static void Fly_Put(u8 k, u8 c, u8 r, u8 x, u8 y)
{
	u8* p = g_Scr + ((u16)y << 5) + x;
	const u8* o = g_ShapeOff[k][r];
	u8 id = (u8)(c + 1);

	p[o[0]] = id;
	p[o[1]] = id;
	p[o[2]] = id;
	p[o[3]] = id;
}

// Peca em voo: posicao em 1/32 de casa, passo por degrau de g_Ease,
// acumulado do giro e giros por voo (o que falta e mais uma volta inteira).
typedef struct
{
	u16 x, y;
	i8 dx, dy;
	u8 r, turns;
} FlyPos;

static FlyPos g_FlyP[FLY_N];

static void Fly_Init(void)
{
	u8 i;
	const Fly* f = g_Fly;
	FlyPos* p = g_FlyP;

	for (i = 0; i < FLY_N; i++, f++, p++)
	{
		p->x = (u16)f->sx << 5;
		p->y = (u16)f->sy << 5;
		p->dx = (i8)(f->tx - f->sx);
		p->dy = (i8)(f->ty - f->sy);
		p->r = 0;
		p->turns = (u8)(((f->tr - f->sr) & 3) + 4);
	}
}

// Avanca e desenha as 16 pecas no passo g_FlyT. As paradas (antes de sair
// ou ja no rosto) sao desenhadas primeiro e as que voam ficam por cima.
static void Fly_Draw(void)
{
	u8 i, t, n = 0;
	u8 start = 0;
	u8 fly[FLY_N];
	const Fly* f = g_Fly;

	for (i = 0; i < FLY_N; i++, f++, start += FLY_GAP)
	{
		// t = passos desde a partida desta peca
		t = (u8)(g_FlyT - start);
		if (g_FlyT <= start)
			Fly_Put(f->k0, f->k0, f->sr, f->sx, f->sy);
		else if (t >= FLY_LEN)
		{
			Fly_Put(f->k1, f->c1, f->tr, f->tx, f->ty);
			if (t == FLY_LEN)
				Sfx_Beep(0x220, 6);
		}
		else
		{
			FlyPos* p = &g_FlyP[i];
			u8 de = (u8)(g_Ease[t] - g_Ease[t - 1]);

			while (de--)
			{
				p->x += (i16)p->dx;
				p->y += (i16)p->dy;
				p->r += p->turns;
			}
			fly[n++] = i;
		}
	}
	while (n--)
	{
		FlyPos* p;
		u8 e;

		i = fly[n];
		f = &g_Fly[i];
		p = &g_FlyP[i];
		e = g_Ease[(u8)(g_FlyT - i * FLY_GAP)];
		if (e < FLY_LEN / 2)
			Fly_Put(f->k0, f->k0, (u8)((f->sr + (p->r >> 5)) & 3),
				(u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
		else
			Fly_Put(f->k1, f->c1, (u8)((f->sr + (p->r >> 5)) & 3),
				(u8)((p->x + 16) >> 5), (u8)((p->y + 16) >> 5));
	}
}

// Nivel inicial na abertura, "< 1 >" a "< 10 >".
static void Level_Draw(void)
{
	c8 b[8];
	u8 n = (u8)(g_StartLevel + 1);
	u8 i = 0;

	b[i++] = '<';
	b[i++] = ' ';
	if (n >= 10)
	{
		b[i++] = '1';
		n -= 10;
	}
	b[i++] = (c8)('0' + n);
	b[i++] = ' ';
	b[i++] = '>';
	b[i] = 0;
	Fill(17, 14, 8, 1, T_BLANK);
	Text(17, 14, b, F_WHITE);
}

static void GoTitle(void)
{
	Cls();
	Logo();
	TextC(0, 32, 8, "W A V E", F_WHITE);
	Text(8, 10, "RECORDE", F_CYAN);
	Num(17, 10, g_Hi, 8);
	Text(8, 12, "ULTIMO", F_CYAN);
	Num(17, 12, g_Score, 8);
	Text(8, 14, "NIVEL", F_CYAN);
	Level_Draw();
	Text(9, 17, "APERTE", F_CYAN);
	Text(16, 17, "ESPACO", F_YELLOW);
	TextC(0, 32, 20, "F1 PAUSA   M MUSICA", F_CYAN);
	Music_Name();
	g_Tick = 0;
	g_Paused = 0;
	g_State = ST_TITLE;
	Music_Play();
}

// Abertura -> jogo: as pecas do logotipo voam e montam o rosto sorridente.
// As linhas 0 a 19 passam a ser desenhadas da copia g_Scr; o resto e limpo,
// menos o rodape da musica.
static void GoFly(void)
{
	Fill(0, FLY_ROWS, 32, FOOT_Y - FLY_ROWS, T_BLANK);
	Fly_Init();
	g_FlyT = 0;
	g_State = ST_FLY;
}

static void GoPlay(void)
{
	u16 i;

	for (i = 0; i < 200; i++)
		g_Field[i] = 0;
	g_Level = g_StartLevel;
	g_Lines = 0;
	g_Score = 0;
	g_Period = Grav(g_Level);
	for (i = 0; i < 7; i++)
		g_Stat[i] = 0;
	g_Last = 7;
	g_Paused = 0;
	g_Next = NextRand();
	Cls();
	Header();
	Frame();
	g_State = ST_PLAY;
	Spawn();
	if (g_State != ST_PLAY)
		return;
	Hud();
}

static void GoOver(void)
{
	u8 record = (g_Score > g_Hi);

	WaveGame_Fade(2);
	g_WaveHold = 0;
	g_Paused = 0;
	if (record)
	{
		g_Hi = g_Score;
		Num(LEFT_X, 6, g_Hi, 8);
	}
	Well_Band(7, record ? 7 : 4);
	WellText(8, "END OF", F_WHITE);
	WellText(9, "GAME", F_WHITE);
	if (record)
	{
		WellText(11, "NEW", F_YELLOW);
		WellText(12, "RECORD", F_YELLOW);
	}
	Fill(0, FOOT_Y, 32, 1, T_BLANK);
	TextC(0, 32, FOOT_Y, "SPACE CONTINUES", F_WHITE);
	g_State = ST_OVER;
}

//-----------------------------------------------------------------------------
// Entrada

static void Input_Read(void)
{
	static u8 pLeft, pRight, pDown, pUp, pJoy, pJoy2, pGraph, pSpace, pF1, pEsc, pM, pRet, p1, p2, p3;
	u8 dir = Joystick_GetDirection(JOY_PORT_1);
	u8 left = Keyboard_IsKeyPressed(KEY_LEFT) || (dir & JOY_INPUT_DIR_LEFT);
	u8 right = Keyboard_IsKeyPressed(KEY_RIGHT) || (dir & JOY_INPUT_DIR_RIGHT);
	u8 down = Keyboard_IsKeyPressed(KEY_DOWN) || (dir & JOY_INPUT_DIR_DOWN);
	u8 up = Keyboard_IsKeyPressed(KEY_UP) || (dir & JOY_INPUT_DIR_UP);
	u8 joy = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_A);
	u8 joy2 = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_B);
	u8 graph = Keyboard_IsKeyPressed(KEY_GRAPH);
	u8 space = Keyboard_IsKeyPressed(KEY_SPACE);
	u8 f1 = Keyboard_IsKeyPressed(KEY_F1);
	u8 esc = Keyboard_IsKeyPressed(KEY_ESC);
	u8 m = Keyboard_IsKeyPressed(KEY_M);
	u8 ret = Keyboard_IsKeyPressed(KEY_RETURN);
	u8 k1 = Keyboard_IsKeyPressed(KEY_1);
	u8 k2 = Keyboard_IsKeyPressed(KEY_2);
	u8 k3 = Keyboard_IsKeyPressed(KEY_3);

	g_HoldLeft = left;
	g_HoldRight = right;
	g_HoldDown = down;
	g_EdgeLeft = left && !pLeft;
	g_EdgeRight = right && !pRight;
	g_EdgeDown = down && !pDown;
	g_EdgeRot = (up && !pUp) || (space && !pSpace) || (joy && !pJoy);
	g_EdgeRotL = (graph && !pGraph) || (joy2 && !pJoy2);
	g_EdgeSpace = space && !pSpace;
	g_EdgeJoy = joy && !pJoy;
	g_EdgeF1 = f1 && !pF1;
	g_EdgeEsc = esc && !pEsc;
	g_EdgeM = m && !pM;
	g_EdgeRet = ret && !pRet;
	g_Edge1 = k1 && !p1;
	g_Edge2 = k2 && !p2;
	g_Edge3 = k3 && !p3;
	pLeft = left;
	pRight = right;
	pDown = down;
	pUp = up;
	pJoy = joy;
	pJoy2 = joy2;
	pGraph = graph;
	pSpace = space;
	pF1 = f1;
	pEsc = esc;
	pM = m;
	pRet = ret;
	p1 = k1;
	p2 = k2;
	p3 = k3;
}

static void Pause_Toggle(void)
{
	g_Paused = !g_Paused;
	if (g_Paused)
	{
		if (!g_WaveHold)
		{
			WaveGame_Pause();
			g_WaveHold = 1;
		}
		// O poco some durante a pausa
		Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
		Well_Band(8, 3);
		WellText(9, "PAUSE", F_YELLOW);
	}
	else
	{
		if (g_WaveHold)
		{
			WaveGame_Pause();
			g_WaveHold = 0;
		}
		Field_Paint();
		if (g_State == ST_CLEAR)
			FlashLines();
		else
			DrawActive(TRUE);
	}
}

static void Play_Keys(void)
{
	if (g_EdgeEsc)
	{
		GoTitle();
		return;
	}
	if (g_EdgeF1)
		Pause_Toggle();
	Song_Keys();
}

static void Title_Frame(void)
{
	Song_Keys();
	if (g_EdgeLeft && g_StartLevel)
	{
		g_StartLevel--;
		Level_Draw();
		Sfx_Beep(0x140, 4);
	}
	else if (g_EdgeRight && (g_StartLevel < 9))
	{
		g_StartLevel++;
		Level_Draw();
		Sfx_Beep(0x140, 4);
	}
	// "ESPACO" pisca a cada meio segundo, mais ou menos.
	g_Tick++;
	if (!(g_Tick & 31))
	{
		if (g_Tick & 32)
			Fill(16, 17, 6, 1, T_BLANK);
		else
			Text(16, 17, "SPACE", F_YELLOW);
	}
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet)
		GoFly();
}

static void Fly_Frame(void)
{
	// Apertar de novo pula a animacao.
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
	{
		GoPlay();
		return;
	}
	Song_Keys();
	g_Tick++;
	if (g_Tick & 1)
		return;
	Mem_Set(T_BLANK, g_Scr, 32 * FLY_ROWS);
	Fly_Draw();
	VDP_WriteVRAM_16K(g_Scr, VRAM_NT, 32 * FLY_ROWS);
	g_FlyT++;
	if (g_FlyT >= (FLY_N - 1) * FLY_GAP + FLY_LEN + FLY_HOLD)
		GoPlay();
}

static void Play_Frame(void)
{
	Play_Keys();
	if ((g_State != ST_PLAY) || g_Paused)
		return;
	if (g_EdgeRot)
		Rotate(1);
	else if (g_EdgeRotL)
		Rotate(3);
	Shift();
	Fall();
}

static void Clear_Frame(void)
{
	Play_Keys();
	if ((g_State != ST_CLEAR) || g_Paused)
		return;
	if (g_ClearT)
	{
		g_ClearT--;
		return;
	}
	Collapse();
	AddScore();
	Field_Paint();
	Spawn();
}

static void Over_Frame(void)
{
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
		GoTitle();
}

//-----------------------------------------------------------------------------

void main(void)
{
	VDP_SetMode(VDP_MODE_SCREEN2);
	VDP_EnableDisplay(FALSE);
	VDP_SetColor(C_PAGE);
	VDP_ClearVRAM();
	VDP_Poke_16K(0xD0, VRAM_SAT);	// sem sprites
	Gfx_Init();
	Cls();
	VDP_EnableDisplay(TRUE);
	BIOS_SetKeyClick(FALSE);
	Psg_Silence();
	g_Hz50 = Sys_Is50Hz();
	g_DasDelay = g_Hz50 ? 10 : 12;
	g_DasRate = g_Hz50 ? 2 : 3;
	// O crt0 nao zera a RAM: no MSX real as globais nascem com lixo
	// (era o recorde gigante). Zera tudo que e lido antes de ser escrito.
	g_Hi = 0;
	g_Score = 0;
	g_Level = 0;
	g_Lines = 0;
	g_Paused = 0;
	g_WaveHold = 0;
	g_Last = 7;
	g_Song = 0;
	g_StartLevel = 0;
	g_Tick = 0;
	Input_Read();
	GoTitle();

	while (1)
	{
		Halt();
		Input_Read();
		Sfx_Tick();
		if (g_State == ST_TITLE)
			Title_Frame();
		else if (g_State == ST_FLY)
			Fly_Frame();
		else if (g_State == ST_PLAY)
			Play_Frame();
		else if (g_State == ST_CLEAR)
			Clear_Frame();
		else
			Over_Frame();
	}
}
