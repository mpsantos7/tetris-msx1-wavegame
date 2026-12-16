# Tetris Wave MSX1 — histórico de pedidos e mudanças

Sessão de 15/12/2026 com o Claude Code. Os pedidos estão como foram escritos.

---

## 1. Início do projeto

> Nesta pasta vamos fazer um jogo tetris para msx1, screen1, usando msxgl e com o suporte a som wave. Já temos outro projeto na pasta Tetris, para msx2, que foi concluido e está funcionando bem, então quase tudo pode ser reaproveitado, menos, é claro, os gráficos que precisam ser readaptados da screen 5 para a screen 2, e talvez tenha que ter um redesenho de blocos, fontes e outros elementos gráficos.

- **Modo:** escolhida a Screen 2, em vez da Screen 1, porque cada linha de um caractere tem suas próprias 2 cores.
- **Gráficos refeitos como tiles:** blocos com relevo, moldura do poço em blocos cinza, fundo do poço pontilhado, flash de linha, fonte `font_mgl_sys1` em três cores com degradê e logotipo TETRIS de blocos na abertura.
- **Lógica:** reaproveitada da versão MSX2 (o código era de uma cópia antiga daquele projeto).

## 2. Primeiro teste e sincronização com o projeto MSX2

> Eu fiz os testes. Tiles estão ok, moldura poço ok, logotipo TETRIS ok, poço sumiu durante a pausa e voltou normalmente. m, está mudando a música. STOP para ir para o basic não faz sentido, então pode tirar. Pode tirar também o ESC para teste de som, que creio não ser necessário. Tire "ESPAÇO OU GATILHO JOGA". O recorde está exibindo um número de oito digítos no começo que deve ser lixo binário. Deixe o jogador escolher o nivel (máximo até 10). Considere LGra (ou equivalente) e o trigger 2 para rodar antihorário. DEixe o poço centralizado e faça uma estatistica. Verifique novamente o outro projeto de teste, porque ele estava desatualizado. A maioria desses problemas já foi resolvido lá, principalmente o problema do recorde, a atribuição dos triggers e também tem uma estatistica de blocos já testada.

- **Recorde com lixo:** o `main` zera as globais, como na versão MSX2.
- **Removidos:** o STOP para o BASIC, a tela de teste de som e a linha "ESPACO OU GATILHO JOGA". No lugar dela ficou "APERTE ESPACO", com "ESPACO" piscando, como no MSX2.
- **Nível inicial:** escolhido de 1 a 10 com esquerda e direita na abertura.
- **Giro anti-horário:** GRAPH (LGRA) e gatilho 2.
- **Poço centralizado:** moldura nas colunas 10 a 21, com painéis dos dois lados e a música no rodapé.
- **Estatística:** igual à do MSX2, com miniaturas em 2 tiles e contagem de 3 dígitos.
- **PSG:** o registrador 7 passou a ser gravado direto (correção do MSX2).

## 3. ROM de 16 KB

> Já que está sobrando tanto espaço, pode mudar o target para 16k

- **Resultado:** o alvo passou para `ROM_16K` (página 1, 4000h a 7FFFh; Pico+ / PicoVerse: PLA-16). O código ocupa cerca de 9,4 KB.

## 4. Logotipo de tetraminós e rosto sorridente

> O jogo está funcional e testado no hardware reaal. Eu gostaria a possibilidade de fazer um efeito visual com o título em blocos do Tetris na tela inicial.  A primeira coisa que eu gostaria de saber é se o título TETRIS pode ser escrito com Tetraminos.  Caso positivo, eu gostaria que eles se movessem para formar uma rosto sorridente quando o jogador inicia o jogo.  Se ficar difícil, não precisa ser um movimentação rigorosa e real, basta dar a ilusão de que é.

> Inicialmente não precisa ser muito exato.  Eu avalio e te retroalimento com a minha avaliação.

- **Logotipo:** TETRIS com letras de 6 linhas, cada uma montada só com tetraminós (16 peças, 64 blocos): T = T+I, E = L+J+J, R = I+L+L+S, I = J+J, S = L+J+L. Com traço de 1 bloco, a letra T só fecha com altura 6 (topo T + haste I).
- **Animação:** ao apertar ESPAÇO as 16 peças saem uma a uma, voam em linha reta suavizada girando e montam um rosto de 12x14 blocos (olhos são as duas peças T). Um bipe a cada peça que encaixa; o rosto fica ~2 s e o jogo começa. ESPAÇO de novo pula a animação.
- **Ilusão:** o rosto pede 4 peças I e nenhuma S; a S do R vira I no meio do voo. Uma busca por computador não achou rosto simétrico com exatamente as mesmas peças.
- **Tela de abertura:** os textos desceram uma linha por causa do logotipo mais alto.

## 5. Boca amarela

> EStá perfeito. Apenas deixe a boca totalmente amarela, acho que basta trocar a peça azul com uma amarela do queixo.

- **Cores trocadas no rosto:** o J da boca chega amarelo (cor do L) e o L do lado direito do queixo chega azul (cor do J). Os formatos não mudam; a tabela `g_Fly` ganhou a cor de cada peça no rosto.

## 6. Rosto severo

> Já fiz o commit, então podemos tentar outras combinações. Seria possível fazer um rosto mais dramático ? Algo que lembre um rosto másculo e severo ?

- **Rosto severo (12x12):** cabeça quadrada com cabelo reto e mandíbula quadrada em pedra cinza (cor da moldura do poço), sobrancelhas vermelhas em V (uma Z e uma S), olhos brancos quadrados (peças O, cor do flash de linha), nariz em T e boca reta.
- **Ilusão maior:** 9 das 16 peças trocam de formato no voo (o rosto pede O, Z e muitos I, que o título não tem).
- **Escolha do rosto:** `#define FLY_FACE` em `tetris1.c` (0 = sorridente, 1 = severo). O sorridente continua no código.

## 7. Moai (desenho do usuário)

> Ok, eu fiz um desenho em caracteres em rosto_moau_exp1.txt. Repare que há espaços vazios para os olhos e a boca. O olho direito não tem borda, dando a impressão que está um pouco de lado. A arte que eu me baseie também está na pasta: moau_penta.png

> Você pode passar por esse limite talvez, deixando espaços vazios, usando mais o fundo, mas é só uma sugestão, ou reduzir o tamanho

- **Primeira tentativa (descartada):** esvaziada em 15 colunas, ficou larga demais.

> A sua versão ficou muito larga

- **Causa:** o desenho foi feito em caracteres de texto, que são cerca de 2:1 (mais altos que largos); o bloco na tela é quase quadrado. As colunas foram juntadas de duas em duas: 8x13 blocos, rosto cheio, 80 blocos = 20 peças. Versão usada em `rosto_moau_exp1_8col.txt`.
- **Ajustes para fechar em tetraminós:** sobrancelha de 8 blocos de ponta a ponta; cabelo com 5 + 7 blocos; orelha começa na linha abaixo dos olhos; canto esquerdo do queixo arredondado.
- **Animação:** as 16 peças do título descem e 4 sobem de baixo da tela.
- **Cores (da arte):** orelha e lado esquerdo azul (cor da peça J), lado direito amarelo (cor da O), cabelo claro, sobrancelha azul-marinho, metade esquerda do rosto cinza e metade direita cinza claro. Cinza claro e marinho são blocos novos (tiles 17 e 18). O encaixe foi escolhido entre milhares para respeitar esse mapa de cores.
- **Escolha do rosto:** `FLY_FACE 2` (0 = sorridente, 1 = severo).

## 8. Caveira (ROSTO3)

> Não está muito bom, tente o ROSTO3 do arquivo rosto_moau.exp1.txt. Ele mais se assemelha a uma caveira e o certo é o lado mais sombreado (cores mais escuras) ficar a direita. Ele também é menor, então deve dar menos problema

- **Adaptação:** o ROSTO3 tem 13x8 caracteres de texto; bloco a bloco ficaria achatado, e juntando colunas ficaria minúsculo (7x8). Foi refeito à mão em 11x11 blocos (`rosto3_caveira_11x11.txt`), mantendo os traços: olho esquerdo fechado pela borda, direito aberto, ponte e buraco do nariz deslocados para a direita, mandíbula.
- **Peças:** 88 blocos = 22 peças; 16 descem do título e 6 sobem de baixo.
- **Cores (luz da esquerda):** borda esquerda amarela, rosto claro, centro cinza, borda direita azul (sombra), sobrancelhas marinho.
- **Escolha do rosto:** `FLY_FACE 3`.

## 9. Caveira pequena (ROSTO4)

> os olhos devem ser uma linha só.  Tente o rosto 4, que é menor e mais simplificada do rosto3.

- **Desenho:** ROSTO4 usado bloco a bloco (10x8), olhos numa linha só. Foram acrescentados 2 blocos nas pontas da linha de cima do crânio para fechar 64 blocos = exatamente as 16 peças do título (nenhuma vem de baixo). Versão usada em `rosto4_caveira_10x8.txt`.
- **Cores:** as da caveira anterior (luz da esquerda, sombra azul à direita, sobrancelhas marinho).
- **Escolha do rosto:** `FLY_FACE 4`.

## 10. Olho vermelho da caveira

> O olho deve ser um único bloquinho, não um tetramino.

- **Olho:** um único bloco (tile 19, mesmo desenho dos blocos das peças), na órbita esquerda (coluna 14, linha 12), aceso quando o rosto termina de montar.
- **Cintilar:** a cor do bloco alterna entre vermelho escuro, vermelho e vermelho claro, com um apagão de vez em quando (como brasa). Só a tabela de cores do tile muda, um passo a cada 2 quadros.

> Faça um pequeno fading até apagar o olho vermelho, mas 1 segundo no máximo até completamente apagado e 0,2 segundos de pausa com ele escuro.

- **Apagar:** depois de cintilar, o olho passa por vermelho claro, vermelho e vermelho escuro (5 passos cada, 0,5 s a 60 Hz) e fica escuro por 6 passos (0,2 s) antes do jogo começar. O cintilar continua com a mesma duração; o fade e a pausa somam 0,7 s à abertura.

## 11. Documentação do código

> Documente também o source do projeto de forma didática para facilitar manutenção.

- **Guia no topo de `tetris1.c`:** mapa das seções, o laço de quadros, estados e transições, como o screen 2 desenha (tabelas de nomes, padrões e cores), coordenadas do poço e das peças, receitas (trocar rosto, cores, criar tile, estado ou texto) e cuidados (RAM não zerada, ROM de 16 KB).
- **No resto do arquivo:** cada variável global e cada função ganharam um comentário dizendo para que servem; as tabelas `g_Fly`, `g_Shape`, `g_Ease` e a animação explicam os formatos e o ponto fixo. Nenhuma linha de código mudou.

## 12. MSX1 de 16 KB de RAM

> Esse jogo funcionaria em um msx 1 de 16 kbytes de ram ?

- **Problema:** o alvo ROM_16K do MSXgl põe as variáveis em 8000h. Num MSX1 de 16 KB a RAM existe só de C000h a FFFFh, então as variáveis cairiam onde não há memória.
- **Correção:** `ForceRamAddr = 0xC000` em `project_config.js`. As variáveis ocupam cerca de 1,4 KB (C000h a C55Fh) e a pilha fica no HIMEM (F380h sem disco), com folga.
