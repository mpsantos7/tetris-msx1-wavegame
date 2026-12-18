// Tetris Wave MSX1 — screen 2 (Graphic 2), musica pela porta 92h (Pico+ / PicoVerse).
// Mesma jogabilidade da versao MSX2 (projeto Tetris): pecas, gravidade, pontos e
// niveis no modelo classico (NES, niveis 0 a 9 aqui numerados de 1 a 10), poco
// 10x20, trava imediata, sem queda dura e sem reserva. Giro nos dois sentidos
// (GRAPH / gatilho 2 = anti-horario), com chute de uma casa para o lado.
// Nivel inicial escolhido na abertura. Estatistica das pecas no painel direito.
// Tudo e desenhado com tiles: os mesmos padroes e cores nos 3 tercos da tela,
// e cada quadro de jogo so escreve na tabela de nomes.
// Efeitos ficam no PSG. A musica e 01.wav, 02.wav e 03.wav ao lado da ROM.
//
//=============================================================================
// GUIA DE MANUTENCAO
//=============================================================================
//
// 1. MAPA DO ARQUIVO (na ordem em que aparece)
//
//    VRAM / cores / tiles ... constantes: enderecos, paleta, numeros dos tiles
//    Tela ................... posicoes do poco e dos paineis, estados (ST_*)
//    Graficos ............... desenhos 8x8 e cores dos blocos e da fonte
//    Abertura (Fly) ......... logotipo TETRIS e rostos montados pelas pecas
//    Pecas e regras ......... formatos, gravidade, pontos
//    Variaveis globais ...... todo o estado do jogo
//    Tabela de nomes ........ Put/Fill/Text/Num: escrever tiles na tela
//    Carga dos padroes ...... Gfx_Init: monta todos os tiles uma vez so
//    Poco ................... desenhar o campo de 10x20
//    Som .................... efeitos no PSG e musica WAV (porta 92h)
//    Jogo ................... peca ativa, colisao, linhas, pontos
//    Telas .................. abertura, animacao, inicio e fim de partida
//    Entrada ................ teclado/joystick, pausa e um *_Frame por estado
//    main ................... inicializacao e laco principal
//
// 2. O QUADRO (laco de main)
//
//    Halt() espera a interrupcao de video: o laco roda 1 vez por quadro
//    (60 vezes por segundo num MSX de 60 Hz, 50 num de 50 Hz). Em cada quadro:
//      Input_Read()  le as teclas e calcula g_Hold* (segurada) e g_Edge*
//                    (acabou de ser apertada neste quadro);
//      Sfx_Tick()    vai abaixando o volume do efeito sonoro em curso;
//      <Estado>_Frame() faz o trabalho do estado atual.
//    Os tempos do jogo sao contados em quadros. Onde 50 Hz muda o ritmo, o
//    codigo ajusta os numeros com g_Hz50 (gravidade, repeticao, flash).
//
// 3. ESTADOS (g_State) E TRANSICOES
//
//    ST_TITLE --espaco--> ST_FLY --fim da animacao ou tecla--> ST_PLAY
//    ST_PLAY  --peca trava e completa linha--> ST_CLEAR --pisca--> ST_PLAY
//    ST_PLAY  --peca nova nao cabe--> ST_OVER --tecla--> ST_TITLE
//    ESC no jogo volta para ST_TITLE.
//    As funcoes Go*() (GoTitle, GoFly, GoPlay, GoOver) desenham a tela nova
//    e trocam o estado; as funcoes *_Frame() rodam a cada quadro.
//    A pausa nao e um estado: e a flag g_Paused dentro de PLAY/CLEAR.
//
// 4. COMO O VIDEO FUNCIONA (screen 2 do MSX1)
//
//    A tela e uma grade de 32x24 casas de 8x8 pixels. Tres tabelas na VRAM:
//      - tabela de nomes (VRAM_NT, 768 bytes): qual tile vai em cada casa;
//      - tabela de padroes: o desenho de cada tile (8 bytes, 1 bit por pixel);
//      - tabela de cores: para cada LINHA de 8 pixels do tile, um byte
//        (cor do pixel aceso << 4) | (cor do pixel apagado).
//    O screen 2 divide a tela em 3 tercos, cada um com suas proprias tabelas
//    de padroes e cores. Aqui os 3 tercos recebem os mesmos tiles
//    (VDP_LoadPattern_GM2 / VDP_LoadColor_GM2 gravam nos 3), entao o tile N
//    tem a mesma cara em qualquer lugar da tela, como num modo de texto.
//    Consequencia pratica: desenhar = escrever numeros de tile na tabela de
//    nomes, o que e rapido. Mudar a cor de um tile (como o olho vermelho)
//    muda todas as casas que usam aquele tile ao mesmo tempo.
//
// 5. COORDENADAS
//
//    Tela: x 0..31, y 0..23 (em tiles). Poco: cx 0..9, cy 0..19, e a casa
//    (cx,cy) fica na tela em (WELL_X+cx, WELL_Y+cy). g_Field guarda o poco
//    linha a linha: indice = cy * 10 + cx; 0 = vazio, 1..7 = bloco da peca
//    (que e tambem o numero do tile). Pecas: g_Shape da as 4 casas dentro
//    de uma caixa 4x4; g_PX/g_PY e o canto da caixa no poco.
//
// 6. RECEITAS
//
//    - Trocar o rosto da abertura: FLY_FACE (0 a 4). Cada rosto e uma tabela
//      g_Fly; veja o comentario do struct Fly.
//    - Mudar cores de uma peca: g_BrickCol (clara, base, escura).
//    - Novo tile: escolha um numero livre (20 a 31 e 0xEE a 0xFF; os outros
//      estao na lista de tiles abaixo e nas 3 copias da fonte, 0x21 a 0xDF),
//      crie um T_*, carregue em Gfx_Init com Tile_Load e desenhe com Put/Fill.
//    - Novo estado: crie ST_*, uma funcao Go*() que desenha a tela e muda
//      g_State, uma *_Frame() e um else-if no laco de main.
//    - Texto: Text(x, y, "TEXTO", F_WHITE / F_CYAN / F_YELLOW). A fonte so tem
//      maiusculas, numeros e pontuacao (ASCII 0x21 a 0x5F).
//    - Velocidade: g_Grav60 (quadros por linha a 60 Hz, por nivel).
//    - Tempos da animacao: FLY_GAP, FLY_LEN, FLY_HOLD e, no olho, FLY_DARK.
//    - Caveira: olho em FLY_EYE_X/Y e g_EyeCol (cintilar).
//
// 7. CUIDADOS
//
//    - O crt0 NAO zera a RAM: toda global lida antes de ser escrita precisa
//      ser zerada em main (ou na funcao Go* que a usa).
//    - ROM de 16 KB: o .map em out/ mostra quanto sobra. Tabelas
//      grandes custam caro; prefira u8 e calculos simples.
//    - SDCC/Z80: u8 e mais rapido que u16/u32; evite multiplicar e dividir
//      dentro de lacos (por isso g_ShapeOff e as tabelas prontas).
//    - Os rostos nao usados (FLY_FACE) ficam fora da ROM pelo #if.

#include "msxgl.h"
#include "psg.h"
#include "device/wavegame.h"
#include "font/font_mgl_sys1.h"

//-----------------------------------------------------------------------------
// VRAM (screen 2)

#define VRAM_NT		0x1800	// tabela de nomes: 32x24 bytes, um numero de tile por casa
#define VRAM_SAT	0x1B00	// atributos de sprites (nao usados; 0xD0 desliga todos)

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

// Cor de fundo da pagina (borda e espacos vazios). Troque aqui para testar.
//#define C_PAGE		C_DBLUE
#define C_PAGE		C_BLACK

// Tiles. 1 a 7 sao os blocos das pecas (o mesmo numero guardado no poco).
// 17 e 18 sao blocos extras da abertura (C1_NAVY + 1, C1_LIGHT + 1).
#define T_FRAME		8
#define T_FLASH		9
#define T_BOX_TL	10
#define T_BOX_H		11
#define T_BOX_TR	12
#define T_BOX_V		13
#define T_BOX_BL	14
#define T_BOX_BR	15
#define T_WELL		16
#define T_EYE		19	// olho da caveira, vermelho (17 e 18 sao blocos extras)
#define T_BLANK		0x20
#define T_ICON		0xE0	// 14 tiles: miniatura de cada peca em 16x8

// Tres copias da fonte: o tile e o codigo ASCII mais o deslocamento.
// Ex.: 'A' (0x41) branco = tile 0x41, ciano = 0x81, amarelo = 0xC1.
#define F_WHITE		0x00
#define F_CYAN		0x40
#define F_YELLOW	0x80

#define FONT_FIRST	0x21
#define FONT_COUNT	63

//-----------------------------------------------------------------------------
// Tela (em tiles de 8x8, 32x24)

// Poco centralizado: moldura nas colunas 10 a 21, linhas 1 a 22.
#define WELL_X		11	// casa (0,0) do poco na tela
#define WELL_Y		2
#define LEFT_X		1	// coluna do painel esquerdo (pontos, nivel, linhas)
#define RIGHT_X		23	// coluna do painel direito (proxima, teclas, estatistica)
#define PREV_X		24	// interior da caixa da proxima peca (4x3)
#define PREV_Y		4
#define STAT_Y		15	// primeira linha da estatistica (uma linha por peca)
#define FOOT_Y		23	// rodape com o nome da musica

// Estados do jogo (g_State). Veja o item 3 do guia no topo.
#define ST_TITLE	0	// abertura, escolha do nivel
#define ST_FLY		1	// animacao: o logotipo vira um rosto
#define ST_PLAY		2	// peca caindo
#define ST_CLEAR	3	// linhas completas piscando antes de sumir
#define ST_OVER		4	// fim de jogo, esperando tecla

//-----------------------------------------------------------------------------
// Graficos

// Padroes 8x8: um byte por linha, bit 7 = pixel da esquerda, 1 = aceso.
// Bloco: linha de cima clara, coluna da direita e linha de baixo escuras.
// O padrao so define o formato (7 colunas acesas e a ultima linha apagada);
// o relevo vem das cores por linha, montadas em Gfx_Init / Brick_Load.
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
// montam um rosto. Os formatos e cores podem mudar no meio do voo (ilusao).
// Por peca: tipo no logo, tipo no rosto, cor no rosto (tipo cuja cor usa;
// 7 = pedra cinza da moldura, 8 = branco do flash), x y giro no logo,
// x y giro no rosto.
// x y e a origem da caixa 4x4 de g_Shape. Tipos: 0 I, 1 O, 2 T, 3 S, 4 Z, 5 J, 6 L,
// 7 = bloco solto (FLY_DOT: um bloco cinza so, os 4 blocos na mesma casa).
//
// Como desenhar um rosto novo:
//   1. Desenhe o rosto em blocos numa folha (txt) e divida-o em tetraminos.
//   2. Cada tetramino vira uma linha da tabela: escolha qual peca do logotipo
//      (sx sy sr k0) voa para ele (tx ty tr k1) e a cor que ela ganha (c1).
//      As pecas do logo sao sempre as 16 primeiras linhas dos rostos 0 e 1;
//      copie as colunas k0 sx sy sr de uma tabela existente.
//   3. Pecas a mais "sobem de baixo": use sy = FLY_ROWS (20) e sx qualquer.
//   4. Para conferir giros, veja g_Shape: giro r de cada tipo, casas na caixa.
typedef struct
{
	u8 k0, k1, c1;	// tipo no logo, tipo no rosto, cor no rosto
	u8 sx, sy, sr;	// partida: x y da caixa e giro (no logotipo)
	u8 tx, ty, tr;	// chegada: x y da caixa e giro (no rosto)
} Fly;

// A animacao anda um passo a cada 2 quadros (30 passos/s a 60 Hz, 25 a 50 Hz).
// Linha do tempo em passos (g_FlyT): a peca i parte no passo i * FLY_GAP e
// chega FLY_LEN passos depois; a ultima chega em (FLY_N-1)*FLY_GAP + FLY_LEN.
// Dai o rosto fica pronto FLY_HOLD passos (mais o apagar do olho, se houver)
// e o jogo comeca. g_FlyT e u8: o total precisa ficar abaixo de 256.
#define FLY_LEN		32	// passos de voo de cada peca (fixo: g_Ease tem 33 valores)
#define FLY_HOLD	45	// passos com o rosto pronto antes do jogo
#define FLY_ROWS	20	// linhas da tela (0 a 19) redesenhadas pela animacao
#define FLY_DOT		7	// tipo "bloco solto" (cor 7: cinza da moldura)

// Rosto montado na abertura: 0 = sorridente, 1 = severo, 2 = moai, 3 = caveira,
// 4 = caveira pequena
#define FLY_FACE	4

// Cores extras dos blocos (indice de cor da peca, tile = indice + 1)
#define C1_NAVY		16	// azul-marinho: sobrancelhas e boca do moai
#define C1_LIGHT	17	// cinza claro: cabelo e nariz do moai

// FLY_N = pecas; FLY_GAP = passos entre a partida de uma peca e a seguinte.
// Pecas com sy >= FLY_ROWS nao estao no logotipo: sobem de baixo da tela.
#if (FLY_FACE == 0)
#define FLY_N		16
#define FLY_GAP		3
// Sorridente (12x14, colunas 10 a 21, linhas 5 a 18). O rosto pede 4 I e
// nenhuma S: a S do R vira I. A boca fica toda amarela: o J da boca usa a
// cor do L e o L do queixo a do J.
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
#elif (FLY_FACE == 1)
#define FLY_N		16
#define FLY_GAP		3
// Severo (12x12, colunas 10 a 21, linhas 5 a 16): cabeca quadrada de pedra
// cinza, sobrancelhas vermelhas em V (uma Z e uma S), olhos brancos (O),
// nariz em T e boca reta. 9 pecas trocam de formato no voo.
static const Fly g_Fly[FLY_N] =
{
	{ 0,0,7,  3, 3,1,  9, 6,1 },	// T: haste -> lado esquerdo
	{ 2,3,7,  4, 0,2, 10,14,1 },	// T: topo -> canto do queixo
	{ 6,1,8,  8, 0,2, 12, 8,0 },	// E -> olho esquerdo
	{ 5,4,4,  8, 3,0, 13, 7,0 },	// E -> sobrancelha esquerda
	{ 5,0,7,  8, 5,0,  9,10,1 },	// E -> lado esquerdo
	{ 0,0,7, 11, 3,1, 11, 4,0 },	// T: haste -> cabelo
	{ 2,2,7, 12, 0,2, 14,11,0 },	// T: topo -> nariz
	{ 0,0,7, 14, 3,1, 15, 4,0 },	// R -> cabelo
	{ 6,1,8, 16, 0,2, 16, 8,0 },	// R -> olho direito
	{ 6,6,7, 17, 2,0, 17,15,0 },	// R -> canto do queixo
	{ 3,3,4, 17, 4,1, 16, 7,0 },	// R: perna S -> sobrancelha direita
	{ 5,0,7, 21, 1,1, 18,12,1 },	// I -> lado direito
	{ 5,0,7, 21, 4,3, 18, 8,1 },	// I -> lado direito
	{ 6,0,7, 25, 0,2, 13,15,0 },	// S -> queixo
	{ 5,0,7, 25, 3,0, 14,13,0 },	// S -> boca
	{ 6,6,7, 25, 5,0, 19, 5,3 },	// S -> canto do cabelo
};
#elif (FLY_FACE == 2)
#define FLY_N		20
#define FLY_GAP		2
// Moai (8x13, colunas 12 a 19, linhas 7 a 19), desenho rosto_moau_exp1.txt
// com as colunas juntadas de duas em duas (caractere de texto e 2:1, bloco
// e quase quadrado). Rosto cheio; olhos e boca sao vazios. Cores da arte
// moau_penta.png: orelha e lado esquerdo azul, lado direito amarelo, cabelo
// claro, sobrancelha marinho, metade esquerda do rosto cinza e direita clara.
// As 16 pecas do logo descem; 4 sobem de baixo (sy = 20).
// Ordem de partida: quatro do logo, uma de baixo.
static const Fly g_Fly[FLY_N] =
{
	{ 0,0,C1_LIGHT,  3, 3,1, 13, 7,0 },	// I -> I claro
	{ 2,0, 7,  4, 0,2, 12,11,1 },	// T -> I cinza
	{ 6,0, 5,  8, 0,2, 11,11,1 },	// L -> I azul
	{ 5,0, 5,  8, 3,0, 10,11,1 },	// J -> I azul
	{ 0,0, 5, 11,20,1, 11,15,1 },	// sobe: I azul
	{ 5,5, 7,  8, 5,0, 13,15,1 },	// J -> J cinza
	{ 0,0,C1_NAVY, 11, 3,1, 12, 8,0 },	// I -> I marinho
	{ 2,2, 1, 12, 0,2, 17, 7,0 },	// T -> T amarelo
	{ 0,0,C1_LIGHT, 14, 3,1, 14, 6,0 },	// I -> I claro
	{ 5,5, 7, 14,20,0, 14,18,0 },	// sobe: J cinza
	{ 6,0,C1_LIGHT, 16, 0,2, 15,10,1 },	// L -> I claro
	{ 6,6,C1_LIGHT, 17, 2,0, 16,13,0 },	// L -> L claro
	{ 3,0,C1_NAVY, 17, 4,1, 16, 8,0 },	// S -> I marinho
	{ 5,0, 1, 21, 1,1, 17,13,1 },	// J -> I amarelo
	{ 4,4,C1_LIGHT, 16,20,0, 16,18,0 },	// sobe: Z claro
	{ 5,1,C1_LIGHT, 21, 4,3, 17,10,0 },	// J -> O claro
	{ 6,0,C1_LIGHT, 25, 0,2, 15,15,0 },	// L -> I claro
	{ 5,0, 7, 25, 3,0, 13,11,1 },	// J -> I cinza
	{ 6,0, 7, 25, 5,0, 14,10,1 },	// L -> I cinza
	{ 2,2, 1, 18,20,3, 18,17,3 },	// sobe: T amarelo
};
#elif (FLY_FACE == 3)
#define FLY_N		22
#define FLY_GAP		2
// Caveira (11x11, colunas 10 a 20, linhas 8 a 18), adaptada do ROSTO3 de
// rosto_moau_exp1.txt (desenho em texto 13x8, refeito para blocos quadrados).
// Rosto de lado: olho esquerdo fechado pela borda, direito aberto, buraco do
// nariz deslocado para a direita. Luz da esquerda: borda esquerda amarela,
// rosto claro, centro cinza, borda direita azul (sombra), sobrancelhas marinho.
// As 16 pecas do logo descem; 6 sobem de baixo (sy = 20).
static const Fly g_Fly[FLY_N] =
{
	{ 0,0, 1,  3, 3,1, 10, 9,0 },	// I -> I amarelo
	{ 2,2, 5,  4, 0,2, 18, 9,0 },	// T -> T azul
	{ 6,6, 1, 10,20,3, 10,16,3 },	// sobe: L amarelo
	{ 6,0, 1,  8, 0,2, 10,13,0 },	// L -> I amarelo
	{ 5,0,C1_NAVY,  8, 3,0, 12,10,0 },	// J -> I marinho
	{ 1,1,C1_LIGHT, 11,20,0, 11,15,0 },	// sobe: O claro
	{ 5,5, 1,  8, 5,0,  9,11,1 },	// J -> J amarelo
	{ 0,0,C1_LIGHT, 11, 3,1, 11, 8,0 },	// I -> I claro
	{ 0,0,C1_LIGHT, 12,20,0, 12,17,0 },	// sobe: I claro
	{ 2,2, 7, 12, 0,2, 16, 8,1 },	// T -> T cinza
	{ 0,0,C1_LIGHT, 14, 3,1, 13, 7,0 },	// I -> I claro
	{ 6,6, 7, 16,20,0, 16,17,0 },	// sobe: L cinza
	{ 6,0, 7, 16, 0,2, 14,10,1 },	// L -> I cinza
	{ 6,0,C1_NAVY, 17, 2,0, 17,10,0 },	// L -> I marinho
	{ 0,0, 5, 17,20,1, 17,15,1 },	// sobe: I azul
	{ 3,3,C1_LIGHT, 17, 4,1, 14, 9,0 },	// S -> S claro
	{ 5,1, 7, 21, 1,1, 16,14,0 },	// J -> O cinza
	{ 0,0, 5, 18,20,1, 18,15,1 },	// sobe: I azul
	{ 5,0, 7, 21, 4,3, 17,13,0 },	// J -> I cinza
	{ 6,0, 1, 25, 0,2, 10,14,0 },	// L -> I amarelo
	{ 5,0,C1_LIGHT, 25, 3,0, 12,14,1 },	// J -> I claro
	{ 6,0,C1_LIGHT, 25, 5,0, 13,14,1 },	// L -> I claro
};
#else
#define FLY_N		18
#define FLY_GAP		3
// Caveira pequena (10x8, colunas 11 a 20, linhas 9 a 16), desenhada no
// Tetromino Maker (caveira.json / caveira.png na pasta do projeto). Vazios:
// orbitas e nariz em L. Cores do titulo: S verde, T magenta, I e L amarelos;
// rosto ciano a esquerda, azul a direita e dois blocos cinza soltos.
// As 16 pecas do logo descem (algumas trocam de formato) e os dois blocos
// cinza dos lados de WAVE (tipo 7, FLY_DOT) voam para os buracos cinza.
// Uma J do logo nao tem lugar: vira um T magenta em cima do outro
// (FLY_TWIN), invisivel; ela nao cai quando a caveira desmonta.
// O bloco cinza do canto de cima a direita do desenho ficou de fora.
// O ciano e uma I em pe na coluna 11 (a orelha) e dois O: assim, ao
// desmontar, a orelha cai inteira ate o chao.
// Olho: um bloco so (FLY_EYE_X/Y, tile T_EYE) que cintila em vermelho.
// Desenho (Y amarelo, G S verde, M T magenta, c ciano, b azul, g cinza,
// r olho), colunas 11 a 20:
//    9   . . G G Y Y Y Y M .
//   10   . G G Y Y Y Y Y M M
//   11   c Y Y Y g b b b M g
//   12   c . . r . . b . . .
//   13   c c c Y b b . b b M
//   14   c c c Y b b . b M M
//   15   . c c Y Y b . b b M
//   16   . c c b b b . b b b
// Com o olho aceso a caveira fala (04.wav), o olho apaga e as pecas caem
// e se empilham.
#define FLY_EYE_X	14
#define FLY_EYE_Y	12
#define FLY_TWIN	3
static const Fly g_Fly[FLY_N] =
{
	{ 0,0,0,  3, 3,1,  9,11,1 },	// I -> I ciano (orelha: lado esquerdo inteiro)
	{ 2,2,2,  4, 0,2, 19,13,3 },	// T -> T magenta
	{ 6,6,1,  8, 0,2, 12,10,0 },	// L -> L amarelo
	{ 5,2,2,  8, 3,0, 18, 9,1 },	// J -> T magenta, igual ao de baixo (FLY_TWIN)
	{ 5,1,5,  8, 5,0, 14,12,0 },	// J -> O azul
	{ 7,7,7, 10, 8,0, 15,11,0 },	// bloco cinza a esquerda de WAVE
	{ 2,2,2, 12, 0,2, 18, 9,1 },	// T -> T magenta
	{ 0,0,1, 14, 3,1, 15, 8,0 },	// I -> I amarelo
	{ 6,1,0, 16, 0,2, 11,12,0 },	// L -> O ciano
	{ 6,6,1, 17, 2,0, 13,13,1 },	// L -> L amarelo
	{ 3,3,3, 17, 4,1, 12, 9,0 },	// S -> S verde
	{ 7,7,7, 20, 8,0, 20,11,0 },	// bloco cinza a direita de WAVE
	{ 5,5,5, 21, 1,1, 17,13,1 },	// J -> J azul
	{ 5,2,5, 21, 4,3, 16,10,2 },	// J -> T azul
	{ 6,6,5, 25, 0,2, 14,15,0 },	// L -> L azul
	{ 5,2,5, 25, 3,0, 18,15,0 },	// J -> T azul
	{ 6,1,0, 25, 5,0, 11,14,0 },	// L -> O ciano
	{ 0,0,1, 11, 3,1, 15, 9,0 },	// I -> I amarelo
};
#endif

// Suavizacao do voo (smoothstep de 0 a FLY_LEN): g_Ease[t] diz quanto do
// caminho (em 32 avos) a peca ja fez no passo t. Comeca e termina devagar.
static const u8 g_Ease[FLY_LEN + 1] =
{
	0, 0, 0, 1, 1, 2, 3, 4, 5, 6, 7, 9, 10, 12, 13, 15, 16,
	17, 19, 20, 22, 23, 25, 26, 27, 28, 29, 30, 31, 31, 32, 32, 32
};

//-----------------------------------------------------------------------------
// Pecas e regras (iguais a versao MSX2)

// 4 giros, 4 blocos, pares x,y dentro de 4x4. Ordem: I O T S Z J L.
// g_Shape[tipo][giro] = { x0,y0, x1,y1, x2,y2, x3,y3 }. Giro + 1 = 90 graus
// no sentido horario. Ex.: T giro 0 = { 1,0, 0,1, 1,1, 2,1 }:
//     . X . .
//     X X X .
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

// Gravidade: quadros (a 60 Hz) para a peca descer uma linha, por nivel 0..20.
// Em 50 Hz, Grav() converte para manter o mesmo tempo em segundos.
static const u8 g_Grav60[21] =
{
	48, 43, 38, 33, 28, 23, 18, 13, 8, 6,
	5, 5, 5, 4, 4, 4, 3, 3, 2, 2, 1
};

// Pontos por 0, 1, 2, 3 e 4 linhas de uma vez (multiplicados por nivel + 1).
static const u16 g_Pts[5] = { 0, 40, 100, 300, 1200 };

// Usada por Num para tirar os digitos por subtracao (o Z80 nao tem divisao).
static const u32 g_Pow10[8] = { 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1 };

// Nomes no rodape; a musica n toca o arquivo (n+1).wav (01.wav, 02.wav, 03.wav).
static const c8* g_SongName[3] = { "KALINKA", "KATYUSHA", "KOROBEINIKI" };

//-----------------------------------------------------------------------------
// Variaveis globais (lembrete: o crt0 nao zera a RAM, veja main)

// Poco
static u8 g_Field[200];		// 10x20, indice cy*10+cx; 0 vazio, 1..7 bloco
static u8 g_State;			// ST_*
// Peca ativa
static u8 g_Kind;			// tipo 0..6 (I O T S Z J L)
static u8 g_Next;			// proxima peca (mostrada na caixa)
static u8 g_Rot;			// giro 0..3
static i8 g_PX;				// canto da caixa 4x4 no poco (pode ser negativo)
static i8 g_PY;
static u8 g_Last;			// ultima sorteada (7 = nenhuma), evita repetir
// Nivel e tempo de queda
static u8 g_Level;			// 0..20 (mostrado como 1..21)
static u8 g_StartLevel;		// escolhido na abertura, 0..9
static u8 g_Period;			// quadros por linha no nivel atual (Grav)
static u8 g_Fall;			// contador ate a proxima descida
// Repeticao automatica do movimento lateral (DAS)
static u8 g_Das;			// quadros ate o proximo passo lateral
static u8 g_DasDelay;		// espera antes de comecar a repetir
static u8 g_DasRate;		// quadros entre repeticoes
// Som e sistema
static u8 g_Song;			// musica 0..2
static u8 g_Hz50;			// 1 = maquina de 50 Hz
static u8 g_Paused;			// pausa (F1) ligada
static u8 g_WaveHold;		// 1 = WAV pausado por nos (WaveGame_Pause alterna)
static u8 g_WaveNew;		// firmware do Pico 1.50 / 2.07 ou mais novo (tem "continuar")
static u8 g_SfxT;			// quadros restantes do efeito sonoro
static u8 g_Tick;			// contador livre de quadros (pisca, meio-quadro)
// Linhas completas (estado ST_CLEAR)
static u8 g_ClearN;			// quantas
static u8 g_ClearT;			// quadros de flash que faltam
static u8 g_ClearY[4];		// quais linhas
// Placar
static u16 g_Lines;
static u16 g_Stat[7];		// quantas pecas de cada tipo entraram
static u32 g_Score;			// pontos da partida (fica como ULTIMO na abertura)
static u32 g_Hi;			// recorde (so na RAM: some ao desligar)
// Buffers e animacao
static u8 g_Buf[32];		// uma linha de tiles montada antes de ir para a VRAM
static u8 g_Scr[32 * (FLY_ROWS + 4)];	// copia das linhas de cima da tela para a animacao, com folga
static u8 g_EyeLast;		// cor atual do tile do olho (Fly_Lights so regrava se mudar)
static u8 g_FlyT;			// passo atual da animacao da abertura
// Deslocamento de cada bloco dentro de g_Scr (y * 32 + x), por peca e giro.
// Montado de g_Shape em Gfx_Init.
static u8 g_ShapeOff[8][4][4];	// [7] = FLY_DOT: tudo 0, um bloco so

// Entrada, preenchida por Input_Read a cada quadro.
// Hold = tecla segurada agora. Edge = apertada neste quadro (nao estava antes).
static u8 g_HoldLeft, g_HoldRight, g_HoldDown;
static u8 g_EdgeLeft, g_EdgeRight, g_EdgeDown, g_EdgeRot, g_EdgeRotL, g_EdgeSpace, g_EdgeJoy;
static u8 g_EdgeF1, g_EdgeEsc, g_EdgeM, g_EdgeRet;
static u8 g_Edge1, g_Edge2, g_Edge3;

//-----------------------------------------------------------------------------
// Tabela de nomes
// Funcoes basicas de desenho: so escrevem numeros de tile na VRAM_NT.
// x e y sao casas de tile (0..31, 0..23).

// Endereco na VRAM da casa (x,y): linha * 32 + coluna.
static u16 NameAddr(u8 x, u8 y)
{
	return (u16)(VRAM_NT + ((u16)y << 5) + x);
}

// Um tile numa casa.
static void Put(u8 x, u8 y, u8 tile)
{
	VDP_Poke_16K(tile, NameAddr(x, y));
}

// Retangulo w x h todo com o mesmo tile.
static void Fill(u8 x, u8 y, u8 w, u8 h, u8 tile)
{
	while (h--)
	{
		VDP_FillVRAM_16K(tile, NameAddr(x, y), w);
		y++;
	}
}

// Tela inteira em branco.
static void Cls(void)
{
	VDP_FillVRAM_16K(T_BLANK, VRAM_NT, 32 * 24);
}

// Tamanho de uma string (sem a biblioteca de strings).
static u8 Len(const c8* s)
{
	u8 n = 0;

	while (s[n])
		n++;
	return n;
}

// Texto a partir de (x,y). font = F_WHITE, F_CYAN ou F_YELLOW.
// Espaco vira T_BLANK; os outros caracteres viram ASCII + font.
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
// Tudo aqui roda uma vez so (Gfx_Init, na partida). Cada funcao grava o
// desenho e a cor de um tile nos 3 tercos da tela.

// Tile idx: 8 bytes de padrao (pat) e 8 bytes de cor (col), um por linha.
static void Tile_Load(u8 idx, const u8* pat, const u8* col)
{
	VDP_LoadPattern_GM2(pat, 1, idx);
	VDP_LoadColor_GM2(col, 1, idx);
}

// Pinta um tile de uma cor so (pixels acesos = c, apagados = fundo), sem
// mexer no desenho. Usado no olho da caveira.
static void Tile_Color(u8 idx, u8 c)
{
	u8 col[8];
	u8 j;

	for (j = 0; j < 8; j++)
		col[j] = (u8)((c << 4) | C_PAGE);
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

// Bloco com relevo: linha de cima clara, base, coluna direita e linha de baixo escuras.
static void Brick_Load(u8 idx, u8 light, u8 base, u8 dark)
{
	u8 col[8];
	u8 j;

	col[0] = (u8)((light << 4) | dark);
	for (j = 1; j < 7; j++)
		col[j] = (u8)((base << 4) | dark);
	col[7] = (u8)((dark << 4) | dark);
	Tile_Load(idx, g_PatBrick, col);
}

// Monta todos os tiles do jogo. Lista completa dos tiles no topo (T_*).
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

	// Blocos extras da animacao da abertura: marinho e cinza claro
	Brick_Load(C1_NAVY + 1, C_LBLUE, C_DBLUE, C_BLACK);
	Brick_Load(C1_LIGHT + 1, C_WHITE, C_WHITE, C_GRAY);

	// Olho: blocos vermelhos (a cor muda durante a animacao, em Fly_Lights)
	for (j = 0; j < 8; j++)
		col[j] = (u8)((C_DRED << 4) | C_PAGE);
	Tile_Load(T_EYE, g_PatBrick, col);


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
	// g_ShapeOff[7] = tudo zero: o bloco solto, FLY_DOT. Zerado aqui porque
	// a RAM nao e limpa no boot.
	Mem_Set(0, g_ShapeOff[FLY_DOT], sizeof(g_ShapeOff[FLY_DOT]));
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

// Desenha a casa (cx,cy) do poco: bloco id (1..7) ou fundo se id = 0.
static void Brick(u8 cx, u8 cy, u8 id)
{
	Put((u8)(WELL_X + cx), (u8)(WELL_Y + cy), id ? id : T_WELL);
}

// Redesenha a casa com o que o poco tem guardado (apaga a peca ativa).
static void EraseCell(u8 cx, u8 cy)
{
	Brick(cx, cy, g_Field[(u8)(cy * 10 + cx)]);
}

// Moldura de pedra e fundo vazio do poco.
static void Frame(void)
{
	Fill(WELL_X - 1, WELL_Y - 1, 12, 1, T_FRAME);
	Fill(WELL_X - 1, WELL_Y + 20, 12, 1, T_FRAME);
	Fill(WELL_X - 1, WELL_Y, 1, 20, T_FRAME);
	Fill(WELL_X + 10, WELL_Y, 1, 20, T_FRAME);
	Fill(WELL_X, WELL_Y, 10, 20, T_WELL);
}

// Redesenha o poco inteiro a partir de g_Field (uma linha por escrita).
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

// Texto centrado no poco, na linha y do poco.
static void WellText(u8 y, const c8* s, u8 font)
{
	TextC(WELL_X, 10, (u8)(WELL_Y + y), s, font);
}

// "TETRIS WAVE" no alto da tela de jogo.
static void Header(void)
{
	Text(WELL_X - 1, 0, "TETRIS", F_YELLOW);
	Text(WELL_X + 6, 0, "WAVE", F_WHITE);
}

//-----------------------------------------------------------------------------
// Som
// Efeitos: um bipe no canal A do PSG que some sozinho (Sfx_Tick a cada
// quadro). Musica: WAV tocado pelo Pico+/PicoVerse (modulo wavegame); o MSX
// so manda comandos pela porta 92h (tocar, pausar, fade).

// Registrador 7 gravado direto, valor cru (1 = desliga o canal).
// Bit 7 = 1 (porta B saida) e bit 6 = 0 (porta A entrada): e o que o
// MSX exige. PSG_SetMixer do MSXgl 1.5 inverte o valor e trocava as portas.
static void Mixer(u8 off)
{
	PSG_SetRegister(7, (u8)(0x80 | (off & 0x3F)));
}

// Cala os 3 canais do PSG.
static void Psg_Silence(void)
{
	Mixer(0x3F);
	PSG_SetVolume(0, 0);
	PSG_SetVolume(1, 0);
	PSG_SetVolume(2, 0);
	g_SfxT = 0;
}

// Bipe: period = periodo do tom no PSG (maior = mais grave), time = quadros.
static void Sfx_Beep(u16 period, u8 time)
{
	Mixer(0x3E);
	PSG_SetTone(0, period);
	PSG_SetVolume(0, 12);
	g_SfxT = time;
}

// Chamada a cada quadro: conta o tempo do bipe e abaixa o volume no fim.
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

// Toca a musica g_Song em loop (arquivo 01, 02 ou 03.wav).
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
	Text(x, FOOT_Y, "MUSIC", F_CYAN);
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

// Quadros por linha no nivel, ja convertido para 50 Hz se for o caso.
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

// A peca ativa (g_Kind) cabe com a caixa em (px,py) no giro rot?
// Fora das paredes ou do fundo = nao cabe. Acima do poco (y < 0) = cabe.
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

// Desenha (show = TRUE) ou apaga (FALSE) a peca ativa na tela. A peca
// ativa nao fica em g_Field: so entra nele quando trava (Piece_Lock).
// Para mover: apaga, muda g_PX/g_PY/g_Rot, desenha de novo.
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

// Proxima peca dentro da caixa.
static void Preview(void)
{
	u8 i;
	const u8* s = g_Shape[g_Next][0];

	Fill(PREV_X, PREV_Y, 4, 3, T_WELL);
	for (i = 0; i < 4; i++)
		Put((u8)(PREV_X + s[i * 2]), (u8)(PREV_Y + s[i * 2 + 1]), (u8)(g_Next + 1));
}

// Moldura fina da caixa da proxima peca.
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

// Numeros do painel esquerdo: pontos, nivel e linhas.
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

// Estatistica inteira: miniaturas e contagens.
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

// Paineis completos da tela de jogo (textos fixos e numeros).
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

// Sorteia a proxima peca. Se repetir a anterior, sorteia mais uma vez
// (diminui repeticoes, como no NES).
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

// Peca nova no alto do poco. A proxima passa a ser a atual e uma nova
// proxima e sorteada. Se nao couber, fim de jogo.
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

// Procura linhas completas, guarda em g_ClearY e devolve quantas.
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

// Pinta de branco as linhas completas (efeito antes de sumirem).
static void FlashLines(void)
{
	u8 i;

	for (i = 0; i < g_ClearN; i++)
		Fill(WELL_X, (u8)(WELL_Y + g_ClearY[i]), 10, 1, T_FLASH);
}

// Remove as linhas completas de g_Field, descendo tudo que esta acima.
// Vai de baixo para cima; se a linha caiu, testa a mesma y de novo.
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

// Soma pontos e linhas das g_ClearN linhas feitas e sobe de nivel.
// A partir do nivel inicial N, o proximo vem com (N+1)*10 linhas.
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

// A peca nao pode mais descer: grava em g_Field. Se fez linha vai para
// ST_CLEAR (pisca e depois Clear_Frame recolhe); senao, peca nova.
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

// Move a peca d casas para o lado (-1 ou 1), se couber.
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
// Se o giro nao cabe, tenta uma casa para a esquerda e depois para a
// direita ("chute"), para girar encostado na parede.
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

// Movimento lateral com repeticao (DAS): ao apertar move na hora, espera
// g_DasDelay quadros e entao repete a cada g_DasRate quadros.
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

// Gravidade: a cada g_Period quadros a peca desce uma linha; se nao puder,
// trava. Com baixo segurado o periodo cai para 2 (queda rapida, +1 ponto
// por linha).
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

// Logotipo TETRIS da abertura: as pecas de g_Fly na posicao de partida
// (e os blocos soltos, FLY_DOT, como os cinza dos lados de WAVE).
static void Logo(void)
{
	u8 i, j;
	const Fly* f = g_Fly;

	for (i = 0; i < FLY_N; i++, f++)
	{
		const u8* o = g_ShapeOff[f->k0][f->sr];

		if (f->sy >= FLY_ROWS)	// sobe de baixo: nao faz parte do logotipo
			continue;

		for (j = 0; j < 4; j++)
			Put((u8)(f->sx + (o[j] & 31)), (u8)(f->sy + (o[j] >> 5)), (u8)(f->k0 + 1));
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

// Prepara o voo: posicao inicial em 1/32 de casa e o passo de cada degrau.
// Cada peca da uma volta inteira (4 giros) a mais no caminho.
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

// Avanca e desenha as FLY_N pecas no passo g_FlyT. As paradas (antes de sair
// ou ja no rosto) sao desenhadas primeiro e as que voam ficam por cima.
// Ponto fixo: x e y andam em 1/32 de casa; a cada degrau de g_Ease a peca
// soma dx/dy (a distancia total em casas), entao em 32 degraus chega ao fim.
// Arredonda (+16, >> 5) para a casa mais proxima. Na metade do caminho a peca
// troca de formato (k0 -> k1) e de cor: a "ilusao" da troca de pecas.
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

// Tela de abertura e estado ST_TITLE.
static void GoTitle(void)
{
	Cls();
	Logo();
	TextC(0, 32, 8, "W A V E", F_WHITE);
	Text(8, 10, "RECORD", F_CYAN);
	Num(17, 10, g_Hi, 8);
	Text(8, 12, "LAST", F_CYAN);
	Num(17, 12, g_Score, 8);
	Text(8, 14, "LEVEL", F_CYAN);
	Level_Draw();
	Text(9, 17, "PRESS", F_CYAN);
	Text(16, 17, "SPACE", F_YELLOW);
	TextC(0, 32, 20, "F1 PAUSE   M MUSIC", F_CYAN);
	Music_Name();
	g_Tick = 0;
	g_Paused = 0;
	g_State = ST_TITLE;
	Music_Play();
}

// Abertura -> jogo: as pecas do logotipo voam e montam o rosto (FLY_FACE).
// As linhas 0 a 19 passam a ser desenhadas da copia g_Scr; o resto e limpo,
// menos o rodape da musica.
static void GoFly(void)
{
	Fill(0, FLY_ROWS, 32, FOOT_Y - FLY_ROWS, T_BLANK);
#ifdef FLY_EYE_X
	// Cor inicial do olho (a animacao anterior deixou o tile apagado)
	g_EyeLast = C_DRED;
	Tile_Color(T_EYE, C_DRED);
#endif
	Fly_Init();
	g_FlyT = 0;
	g_State = ST_FLY;
}

// Partida nova: zera poco e placar, desenha a tela de jogo, primeira peca.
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

// Fim de jogo: abaixa a musica, guarda o recorde e mostra a faixa no poco.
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
// Entrada e um *_Frame por estado

// Le teclado e joystick 1 e calcula g_Hold* e g_Edge*. As variaveis p*
// guardam o quadro anterior: Edge = apertada agora e solta antes.
// Cima, espaco e gatilho 1 sao a mesma acao: girar (g_EdgeRot).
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

// F1: liga/desliga a pausa. Esconde o poco e pausa o WAV.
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

// Teclas que valem durante a partida, mesmo pausada: ESC, F1, musica.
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

// ST_TITLE: escolhe o nivel, pisca o texto e espera espaco.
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

#ifdef FLY_EYE_X
// Olho: cintilar de brasa, uma cor por passo, com um apagao de vez em quando.
static const u8 g_EyeCol[16] =
{
	C_DRED, C_RED, C_LRED, C_LRED, C_RED, C_LRED, C_RED, C_DRED,
	C_PAGE, C_DRED, C_RED, C_LRED, C_RED, C_RED, C_LRED, C_RED
};

// Linha do tempo da caveira, em passos contados do rosto pronto:
//   FLY_TALK      a voz comeca (04.wav, uma vez)
//   + FLY_ARM     com a voz ja tocando, o Pico guarda o "continuar a musica"
//                 para quando ela acabar. Se for mandado cedo demais (o Pico
//                 ainda abrindo o 04.wav, musica parada), ele executa na hora
//                 e corta a voz: foi o que aconteceu no hardware com 1 passo.
//   FLY_EYE_HOLD  o olho para de cintilar e apaga em FLY_FADE passos: 5 em
//                 cada tom (vermelho claro, vermelho, vermelho escuro) e
//                 FLY_DARK escuro
//   depois        a caveira desmonta (Drop_Step) e o jogo comeca
// A voz tem 2,3 s: 70 passos a 60 Hz, 58 a 50 Hz. FLY_EYE_HOLD cobre isso.
#define FLY_TALK	8
#define FLY_ARM		30	// 1 s a 60 Hz, 1,2 s a 50 Hz (a voz tem 2,3 s)
#define FLY_EYE_HOLD	80
#define FLY_DARK	6
#define FLY_FADE	(15 + FLY_DARK)
#define FLY_READY	((FLY_N - 1) * FLY_GAP + FLY_LEN)		// passo do rosto pronto
#define FLY_LIGHTS	(FLY_READY + FLY_EYE_HOLD + FLY_FADE)	// passo da desmontagem (< 256)
#define VOICE_WAV	4	// 04.wav: a voz (o Tetris MSX2 usa a mesma pasta de WAV)

// Desmontagem: as pecas sao soltas uma a uma, de baixo para cima, a cada
// FLY_DROP_GAP passos, e caem uma linha por passo ate o chao (linha
// FLY_FLOOR - 1) ou ate outra peca. Pecas encaixadas caem juntas (as de
// baixo andam primeiro no mesmo passo). Com tudo parado, FLY_REST passos e
// o jogo comeca.
#define FLY_FLOOR	23	// linhas 0 a 22: a 23 e o rodape da musica
#define FLY_DROP_GAP	2
#define FLY_REST	20

static u8 g_DropT;			// passos desde o inicio da desmontagem
static u8 g_DropRest;		// passos com tudo parado
static u8 g_DropOrd[FLY_N];	// ordem de soltura (indices de g_Fly, de baixo para cima)

// Olho, chamada a cada passo depois do rosto pronto (s = passos desde
// entao). O olho e posto em g_Scr (limpa a cada passo). So a cor do tile
// muda, e so e regravada na VRAM quando muda (gravar custa).
static void Fly_Lights(u8 s)
{
	u8 c;

	if (s < FLY_EYE_HOLD)
		c = g_EyeCol[g_FlyT & 15];
	else
	{
		s -= FLY_EYE_HOLD;
		c = (s < 5) ? C_LRED : (s < 10) ? C_RED : (s < 15) ? C_DRED : C_PAGE;
	}

	g_Scr[(FLY_EYE_Y << 5) + FLY_EYE_X] = T_EYE;
	if (c != g_EyeLast)
	{
		g_EyeLast = c;
		Tile_Color(T_EYE, c);
	}
}

// Prepara a desmontagem: cada peca parte do lugar no rosto (FlyPos passa a
// guardar a casa: x, y; r = 1 enquanto cai, para o som ao parar) e a ordem
// de soltura vai da linha de baixo mais funda para a mais alta.
static void Drop_Init(void)
{
	u8 i, j, n = 0;
	u8 bot[FLY_N];
	const Fly* f = g_Fly;
	FlyPos* p = g_FlyP;

	for (i = 0; i < FLY_N; i++, f++, p++)
	{
		const u8* o = g_ShapeOff[f->k1][f->tr];
		u8 b = 0;

		p->x = f->tx;
		p->y = f->ty;
		p->r = 1;
		for (j = 0; j < 4; j++)
			if ((o[j] >> 5) > b)
				b = (u8)(o[j] >> 5);
		bot[i] = (u8)(f->ty + b);
	}
	// Ordem: maior linha de baixo primeiro (selecao simples, FLY_N pecas)
	for (j = 0; j < FLY_N; j++)
	{
		u8 best = 0xFF, bi = 0;

		for (i = 0; i < FLY_N; i++)
		{
			if ((bot[i] != 0xFF) && ((best == 0xFF) || (bot[i] > best)))
			{
				best = bot[i];
				bi = i;
			}
		}
		bot[bi] = 0xFF;
		if (bi != FLY_TWIN)
			g_DropOrd[n++] = bi;
	}
	g_DropT = 0;
	g_DropRest = 0;
}

// Um passo da desmontagem: desenha todas as pecas e move as soltas uma linha
// para baixo se as casas de baixo estiverem livres. g_Scr serve de mapa de
// ocupacao (T_BLANK = livre). Devolve TRUE se alguma peca andou.
static bool Drop_Step(void)
{
	u8 i, j, moved = FALSE;
	const Fly* f;
	FlyPos* p;

	Mem_Set(T_BLANK, g_Scr, 32 * FLY_FLOOR);
	for (i = 0; i < FLY_N - 1; i++)
	{
		j = g_DropOrd[i];
		f = &g_Fly[j];
		p = &g_FlyP[j];
		Fly_Put(f->k1, f->c1, f->tr, (u8)p->x, (u8)p->y);
	}
	for (i = 0; i < FLY_N - 1; i++)
	{
		u8* q;
		const u8* o;
		u8 ok = TRUE;

		if (g_DropT < i * FLY_DROP_GAP)
			break;
		j = g_DropOrd[i];
		f = &g_Fly[j];
		p = &g_FlyP[j];
		q = g_Scr + ((u16)p->y << 5) + p->x;
		o = g_ShapeOff[f->k1][f->tr];
		for (j = 0; j < 4; j++)
			q[o[j]] = T_BLANK;
		for (j = 0; j < 4; j++)
		{
			u8* c = q + o[j] + 32;

			if ((c >= g_Scr + 32 * FLY_FLOOR) || (*c != T_BLANK))
				ok = FALSE;
		}
		if (ok)
		{
			p->y++;
			q += 32;
			p->r = 1;
			moved = TRUE;
		}
		else if (p->r)
		{
			p->r = 0;
			Sfx_Beep(0x380, 4);
		}
		for (j = 0; j < 4; j++)
			q[o[j]] = (u8)(f->c1 + 1);
	}
	g_DropT++;
	return moved;
}
#endif

// ST_FLY: a cada 2 quadros monta as linhas 0..19 em g_Scr e copia tudo
// para a VRAM de uma vez (sem piscar). Ao final, ou com uma tecla, joga.
static void Fly_Frame(void)
{
	// Apertar de novo pula a animacao.
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
	{
#ifdef FLY_EYE_X
		// Pulou com a voz tocando e a volta da musica ainda nao pedida:
		// volta a musica agora (corta a voz).
		if (g_WaveNew)
		{
			if ((g_FlyT > FLY_READY + FLY_TALK) && (g_FlyT <= FLY_READY + FLY_TALK + FLY_ARM))
				WaveGame_Continue();
		}
		else if ((g_FlyT > FLY_READY + FLY_TALK) && (g_FlyT <= FLY_READY + FLY_EYE_HOLD))
			Music_Play();
#endif
		GoPlay();
		return;
	}
	Song_Keys();
	g_Tick++;
	if (g_Tick & 1)
		return;
#ifdef FLY_EYE_X
	if (g_FlyT >= FLY_LIGHTS)
	{
		// Desmontagem (g_FlyT para de contar aqui)
		if (g_FlyT == FLY_LIGHTS)
		{
			Drop_Init();
			g_FlyT++;
		}
		if (!Drop_Step() && (g_DropT > FLY_N * FLY_DROP_GAP))
			g_DropRest++;
		VDP_WriteVRAM_16K(g_Scr, VRAM_NT, 32 * FLY_FLOOR);
		if (g_DropRest >= FLY_REST)
			GoPlay();
		return;
	}
#endif
	Mem_Set(T_BLANK, g_Scr, 32 * FLY_ROWS);
	Fly_Draw();
#ifdef FLY_EYE_X
	if (g_FlyT >= FLY_READY)
		Fly_Lights((u8)(g_FlyT - FLY_READY));
	if (g_FlyT == FLY_READY + FLY_TALK)
		WaveGame_PlayOnce(VOICE_WAV);
	else if (g_WaveNew && (g_FlyT == FLY_READY + FLY_TALK + FLY_ARM))
	{
		// Quando a voz acabar, o Pico continua a musica de onde parou
		// (com 1 s de fade in). Firmware v1.50 / v2.07 ou mais novo.
		WaveGame_StoreNext();
		WaveGame_Continue();
	}
	else if (!g_WaveNew && (g_FlyT == FLY_READY + FLY_EYE_HOLD))
	{
		// Firmware antigo (1.49 / 2.05 / 2.06): nao tem "guardar" nem
		// "continuar", e 11xxxxxx e "pausa" (D0 e E0 pausavam e
		// despausavam a musica). Com a voz acabada, a musica recomeca.
		Music_Play();
	}
#endif
	VDP_WriteVRAM_16K(g_Scr, VRAM_NT, 32 * FLY_ROWS);
	g_FlyT++;
#ifndef FLY_EYE_X
	if (g_FlyT >= (FLY_N - 1) * FLY_GAP + FLY_LEN + FLY_HOLD)
		GoPlay();
#endif
}

// ST_PLAY: giro, movimento lateral e queda, nessa ordem.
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

// ST_CLEAR: espera o flash, remove as linhas, pontua e traz peca nova.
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

// ST_OVER: qualquer tecla de acao volta a abertura.
static void Over_Frame(void)
{
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
		GoTitle();
}

//-----------------------------------------------------------------------------
// Inicio: liga o screen 2, monta os tiles, zera as globais e entra no laco
// de quadros (veja o item 2 do guia no topo).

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
	g_WaveNew = (WaveGame_GetVersion() != WAVEGAME_VER_1_49);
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
		Halt();			// espera o proximo quadro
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
