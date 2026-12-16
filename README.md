# PacBoy: um jogo em Assembly PEPE-16

Projeto da unidade curricular **Arquitetura de Computadores** da Licenciatura em Engenharia Eletrónica (LEE) do Instituto Superior Técnico (Taguspark), em 2023/2024. Projeto de grupo.

Jogo ao estilo Pac-Man escrito de raiz em **assembly do processador PEPE-16**. Corre no simulador **SEPE** (Simulador Especial Para Ensino), com ecrã de pixels, teclado hexadecimal, displays de 7 segmentos e som. São cerca de 2000 linhas de código.

## Funcionalidades

- O PacBoy move-se em 8 direções e anima a boca, ficando sempre virado para onde se desloca
- Até 4 fantasmas que perseguem o PacBoy, com movimento opcionalmente aleatório
- Rebuçados que é preciso comer por completo (pixel a pixel) para ganhar
- Deteção de colisões entre PacBoy, fantasmas, paredes e rebuçados, feita com leitura direta do ecrã
- Túneis laterais que permitem atravessar de um lado do ecrã para o outro (opcional)
- Tempo de jogo mostrado nos displays de 7 segmentos
- Ecrãs de menu, pausa, vitória e game over, com efeitos sonoros
- Tudo é gerido por **interrupções**: os 4 relógios disponíveis controlam os fantasmas, o tempo de jogo, as explosões e o movimento do PacBoy, por isso o jogo corre sem atrasos

## Controlos

| Tecla | Ação |
|---|---|
| `C` | Iniciar o jogo (no menu) |
| `D` | Pausar / continuar |
| `E` | Voltar ao menu |
| `1` `9` `4` `6` | Cima, baixo, esquerda, direita |
| `0` `2` `8` `A` | Diagonais |

## Configuração

No início de [`src/grupo06.asm`](src/grupo06.asm) há constantes que alteram o jogo:

```asm
NUM_MAX_GHOST        EQU 4   ; número de fantasmas (0 a 4)
PACMAN_TELEPORTA     EQU 1   ; túneis laterais ativos
PACMAN_CHEWS         EQU 1   ; som ao mastigar
RANDOMINA_MOVIMENTO  EQU 0   ; movimento dos fantasmas parcialmente aleatório
FANTASMAS_COLORIDOS  EQU 1   ; fantasmas coloridos ou verdes
```

## Estrutura

```
src/grupo06.asm          Código assembly (versão final)
circuito/projeto06.cir   Circuito para o simulador SEPE
versao-intermedia/       Entrega intermédia
```

## Como correr

1. Abre `circuito/projeto06.cir` no simulador SEPE.
2. Carrega `src/grupo06.asm` no PEPE e inicia a simulação.

As imagens de fundo e os sons do jogo **não estão incluídos** neste repositório, porque usam arte e sons originais do Pac-Man, que têm direitos de autor. O jogo funciona na mesma, mas sem cenários nem som. Para os ter, junta à pasta `circuito/` imagens `.jpg` e sons `.wav` com os nomes que o circuito espera (`mc_pic0_menu.jpg`, `mc_snd1_chomp.wav`, etc.).

## Equipa

Projeto de grupo, desenvolvido por três alunos.
