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
