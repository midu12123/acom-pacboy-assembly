; *********************************************************************
; *********************************************************************
; * IST-UL
; * Modulo:     grupo06.asm
; * Grupo:      06
; * Projeto de grupo (3 alunos)
; *
; *********************************************************************

; **********************************************************************
; * Constantes do jogo
; **********************************************************************
NUM_MAX_GHOST           EQU  4      ; número máximo de fantasmas em jogo (0 a 4)
PACMAN_TELEPORTA        EQU  1      ; 1 se o pacman pode passar pelos tuneis, 0 senão
PACMAN_CHEWS			EQU  1		; 1 se o pacman faz som ao fechar a boca, 0 senão
RANDOMINA_MOVIMENTO     EQU  0      ; 1 define se o movimento dos fantasmas é parcialmente aleatório, 0 senão
FANTASMAS_COLORIDOS     EQU  1      ; 1 se os fantasmas têm várias cores, 0 se são verdes

; **********************************************************************
; * Constantes do display de 7 segmentos
; **********************************************************************
DISPLAYS                EQU 0A000H  ; endereço dos displays de 7 segmentos (periférico POUT-1)
NIBBLE_3_0              EQU 000FH   ; máscara para isolar os 4 bits de menor peso
NIBBLE_7_4              EQU 00F0H   ; máscara para isolar os bits 7 a 4

; **********************************************************************
; * Constantes teclado
; **********************************************************************
TEC_LIN                 EQU 0C000H  ; endereço das linhas do teclado (periférico POUT-2)
TEC_COL                 EQU 0E000H  ; endereço das colunas do teclado (periférico PIN)
LINHA_TEC               EQU 8       ; linha a testar (4ª linha, 1000b)
MASCARA                 EQU 0FH     ; para isolar os 4 bits de menor peso, ao ler as colunas do teclado

KEY_0                   EQU 11H     ; tecla "0"
KEY_1                   EQU 12H     ; tecla "1"
KEY_2                   EQU 14H     ; tecla "2"
KEY_3                   EQU 18H     ; tecla "3"
KEY_4                   EQU 21H     ; tecla "4"
KEY_5                   EQU 22H     ; tecla "5"
KEY_6                   EQU 24H     ; tecla "6"
KEY_7                   EQU 28H     ; tecla "7"
KEY_8                   EQU 41H     ; tecla "8"
KEY_9                   EQU 42H     ; tecla "9"
KEY_A                   EQU 44H     ; tecla "A"
KEY_B                   EQU 48H     ; tecla "B"
KEY_C                   EQU 81H     ; tecla "C"
KEY_D                   EQU 82H     ; tecla "D"
KEY_E                   EQU 84H     ; tecla "E"
KEY_F                   EQU 88H     ; tecla "F"

; *********************************************************************************
; * Constantes do ecran
; *********************************************************************************
DEFINE_LINHA            EQU 0600AH  ; endereço do comando para definir a linha
DEFINE_COLUNA           EQU 0600CH  ; endereço do comando para definir a coluna
DEFINE_PIXEL            EQU 06012H  ; endereço do comando para escrever um pixel
APAGA_AVISO             EQU 06040H  ; endereço do comando para apagar o aviso de nenhum cenário selecionado
APAGA_ECRÃ              EQU 06002H  ; endereço do comando para apagar todos os pixels já desenhados
SELECIONA_CENARIO_FUNDO EQU 06042H  ; endereço do comando para selecionar uma imagem de fundo
LEITURA_ECRÃ            EQU 06010H  ; endereço da zona de memoria que permite ler o ecrã

LARGURA_PACMAN          EQU  5      ; largura do boneco
ALTURA_PACMAN           EQU  5
COR_PACMAN              EQU 0FFF0H  ; cor do pixel em ARGB (opaco vermelho e verde no máximo, azul a 0)
LINHA_PACMAN_INICIAL    EQU  13     ; linha do boneco (a meio do ecrã))
COLUNA_PACMAN_INICIAL   EQU  30     ; coluna do boneco (a meio do ecrã)

LARGURA_GHOST           EQU  4      ; largura do boneco
ALTURA_GHOST            EQU  4
COR_GHOST               EQU 0F0F0H  ; cor do pixel em ARGB (opaco e vermelho no máximo, verde e azul a 0)
GHOST_TABLE_WIDTH       EQU  8      ; numero de bytes numa linha da GHOST_TABLE

LARGURA_REBUCADO        EQU  4      ; largura do rebuçado
ALTURA_REBUCADO         EQU  4
COR_REBUCADO            EQU 0FF00H  ; cor do pixel em ARGB
LINHA_REBUCADO_UL       EQU  1
COLUNA_REBUCADO_UL      EQU  1
LINHA_REBUCADO_DL       EQU  27
COLUNA_REBUCADO_DL      EQU  1
LINHA_REBUCADO_UR       EQU  1
COLUNA_REBUCADO_UR      EQU  59
LINHA_REBUCADO_DR       EQU  27
COLUNA_REBUCADO_DR      EQU  59

COR_PAREDE              EQU 0F26CH  ; cor do pixel em ARGB (opaco e vermelho no máximo, verde e azul a 0)
COR_EXPLOSAO            EQU 0F0FFH  ; cor do pixel em ARGB (opaco e vermelho no máximo, verde e azul a 0)

COLISAO_PAREDE          EQU 00001H  ; bit 0 a "1" indica uma colisão com uma parede
COLISAO_GHOST           EQU 00002H  ; bit 1 a "1" indica uma colisão com um fantasma
COLISAO_PACMAN          EQU 00004H  ; bit 2 a "1" indica uma colisão com um pacman
COLISAO_REBUCADO        EQU 00008H  ; bit 3 a "1" indica uma colisão com um rebucado

MC_PIC0_MENU            EQU  0      ; media center images
MC_PIC1_LABIRINTO       EQU  1
MC_PIC2_GAME_PAUSED     EQU  2
MC_PIC3_VITORIA         EQU  3
MC_PIC4_GAME_PAUSED_DRK EQU  4
MC_PIC5_GAME_OVER       EQU  5
MC_PIC6_INTRO_SCREEN    EQU  6

MC_SND0_BEGINNING       EQU  0      ; media center sounds
MC_SND1_CHOMP           EQU  1
MC_SND2_DEATH           EQU  2
MC_SND3_EATFRUIT        EQU  3
MC_SND4_INTERMISSION    EQU  4
MC_SND5_MENU            EQU  5
MC_SND6_CHEW			EQU  6

; *********************************************************************************
; * Constantes som
; *********************************************************************************
PLAY_MEDIA              EQU  6000H + 5AH

; **********************************************************************
; * ZONA DE DADOS - BONECOS
; **********************************************************************
INICIO_DOS_DADOS        EQU 1100H
    PLACE       INICIO_DOS_DADOS

; bonecos:
; tabela que define o pacman com a boca aberta (cor, largura, pixels)

DEF_PACMAN_R:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, 0         , 0         , 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
DEF_PACMAN_UR:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, 0         , 0
    WORD        COR_PACMAN, COR_PACMAN, 0         , 0         , 0
    WORD        COR_PACMAN, COR_PACMAN, 0         , 0         , COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
DEF_PACMAN_DR:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, 0         , 0         , COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, 0         , 0         , 0
    WORD        0         , COR_PACMAN, COR_PACMAN, 0         , 0
DEF_PACMAN_L:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , 0         , 0         , COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
DEF_PACMAN_UL:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , 0         , COR_PACMAN, COR_PACMAN, 0
    WORD        0         , 0         , 0         , COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, 0         , 0         , COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
DEF_PACMAN_DL:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, 0         , 0         , COR_PACMAN, COR_PACMAN
    WORD        0         , 0         , 0         , COR_PACMAN, COR_PACMAN
    WORD        0         , 0         , COR_PACMAN, COR_PACMAN, 0
DEF_PACMAN_U:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, 0         , COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, 0         , COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, 0         , COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
DEF_PACMAN_D:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, 0         , COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, 0         , COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, 0         , COR_PACMAN, 0
DEF_PACMAN_BOLA:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, COR_PACMAN, 0

DEF_GHOST:        ; tabela que define o fantasma (cor, largura, pixels)
    WORD        ALTURA_GHOST
    WORD        LARGURA_GHOST
    WORD        0        , COR_GHOST, COR_GHOST, 0
    WORD        COR_GHOST, COR_GHOST, COR_GHOST, COR_GHOST
    WORD        COR_GHOST, COR_GHOST, COR_GHOST, COR_GHOST
    WORD        COR_GHOST, 0        , 0        , COR_GHOST

DEF_REBUCADO:        ; tabela que define o fantasma (cor, largura, pixels)
    WORD        ALTURA_REBUCADO
    WORD        LARGURA_REBUCADO
    WORD        COR_REBUCADO, 0           , 0           , 0
    WORD        0           , COR_REBUCADO, COR_REBUCADO, 0
    WORD        0           , COR_REBUCADO, COR_REBUCADO, 0
    WORD        0           , 0           , 0           , COR_REBUCADO

DEF_EXPLOSAO_1:        ; tabela que definem as explosões (cor, largura, pixels)
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        COR_EXPLOSAO, 0           , 0           , 0           , COR_EXPLOSAO
    WORD        0           , COR_EXPLOSAO, 0           , COR_EXPLOSAO, 0
    WORD        0           , 0           , COR_EXPLOSAO, 0           , 0
    WORD        0           , COR_EXPLOSAO, 0           , COR_EXPLOSAO, 0
    WORD        COR_EXPLOSAO, 0           , 0           , 0           , COR_EXPLOSAO

DEF_EXPLOSAO_2:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0           , COR_EXPLOSAO, 0           , COR_EXPLOSAO, 0
    WORD        0           , COR_EXPLOSAO, 0           , COR_EXPLOSAO, 0
    WORD        0           , 0           , COR_EXPLOSAO, 0           , 0
    WORD        0           , COR_EXPLOSAO, 0           , COR_EXPLOSAO, 0
    WORD        0           , COR_EXPLOSAO, 0           , COR_EXPLOSAO, 0

DEF_EXPLOSAO_3:
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0           , 0           , COR_EXPLOSAO, 0           , 0
    WORD        0           , 0           , COR_EXPLOSAO, 0           , 0
    WORD        COR_EXPLOSAO, COR_EXPLOSAO, COR_EXPLOSAO, COR_EXPLOSAO, COR_EXPLOSAO
    WORD        0           , 0           , COR_EXPLOSAO, 0           , 0
    WORD        0           , 0           , COR_EXPLOSAO, 0           , 0


; **********************************************************************
; * ZONA DE DADOS - VARIÁVEIS
; **********************************************************************
TECLA:              WORD    0
IS_KEY_0_DOWN:      WORD    0
IS_KEY_1_DOWN:      WORD    0
IS_KEY_2_DOWN:      WORD    0
IS_KEY_3_DOWN:      WORD    0
IS_KEY_4_DOWN:      WORD    0
IS_KEY_5_DOWN:      WORD    0
IS_KEY_6_DOWN:      WORD    0
IS_KEY_7_DOWN:      WORD    0
IS_KEY_8_DOWN:      WORD    0
IS_KEY_9_DOWN:      WORD    0
IS_KEY_A_DOWN:      WORD    0
IS_KEY_B_DOWN:      WORD    0
IS_KEY_C_DOWN:      WORD    0
IS_KEY_D_DOWN:      WORD    0
IS_KEY_E_DOWN:      WORD    0
IS_KEY_F_DOWN:      WORD    0

CONTADOR_UNIDADES:  WORD    0
CONTADOR_DEZENAS:   WORD    0
CONTADOR_CENTENAS:  WORD    0

COLISAO:            WORD    0
PACMAN_APANHADO:    WORD    0

PACMAN_INDEX:       WORD    DEF_PACMAN_R
PACMAN_INDEX_DIR:   WORD    DEF_PACMAN_R
PACMAN_EM_BOLA:     WORD    1
LINHA_PACMAN:       WORD    0           ; linha da posição do pacman no ecrã
COLUNA_PACMAN:      WORD    0           ; coluna da posição do pacman no ecrã

GHOST_TABLE:        ; tabela dos fantasmas com a estrutura: flag de vida, linha, coluna, cor do fantasma
                    WORD    0, 0, 0, 0FB38H
                    WORD    0, 0, 0, 0F7BFH
                    WORD    0, 0, 0, 0FF28H
                    WORD    0, 0, 0, 0FF77H

REBUCADO_UL_COMIDO: WORD    0
REBUCADO_DL_COMIDO: WORD    0
REBUCADO_UR_COMIDO: WORD    0
REBUCADO_DR_COMIDO: WORD    0

TIMER_GENERICO_1:   WORD    0

; **********************************************************************
; * ZONA DE DADOS - INTERRUPÇÕES & STACK
; **********************************************************************
TABELA_DE_INTERRUPÇÃO:                  ; Tabela das rotinas de interrupção
    WORD rot_int_0                      ; rotina de atendimento da interrupção 0 (relógio dos fantasmas)
    WORD rot_int_1                      ; rotina de atendimento da interrupção 1 (relógio de jogo)
    WORD rot_int_2                      ; rotina de atendimento da interrupção 2 (relógio das explosões)
    WORD rot_int_3                      ; rotina de atendimento da interrupção 3 (relógio do pacman)

INT_MOVE_GHOSTS:                WORD    0
INT_INCREMENTA_TEMPO_DE_JOGO:   WORD    0
INT_TERMINA_EXPLOSAO:           WORD    0
INT_MOVE_PACMAN:                WORD    0

PILHA: STACK        0200H               ; necessitamos de um stack...
SP_INICIAL:                             ; inicio da pilha

; **********************************************************************
; **********************************************************************
; **********************************************************************
; **********************************************************************

; **********************************************************************
; * Código
; **********************************************************************
    PLACE      0
    MOV  SP, SP_INICIAL                 ; Inicializa o SP

    MOV  BTE, TABELA_DE_INTERRUPÇÃO     ; inicializa BTE (registo de Base da Tabela de Interrupção)

    MOV  [APAGA_AVISO], R7              ; apaga o aviso de nenhum cenário selecionado (o valor de R7 não é relevante)

    EI0                                 ; permite interrupções 0 (movimento dos fantasmas)
    EI1                                 ; permite interrupções 1 (contagem do tempo de jogo)
    EI3                                 ; permite interrupções 3 (movimento do pacman)
    EI                                  ; permite interrupções (geral)

; *********************************************************************
; * menu do jogo
; *********************************************************************
menu:
    MOV  R0, MC_SND5_MENU
    CALL play_sound                     ; toca o inicio do programa

    MOV  [APAGA_ECRÃ], R7               ; apaga todos os pixels já desenhados (o valor de R7 não é relevante)
    MOV  R7, MC_PIC6_INTRO_SCREEN       ; cenário de fundo número 0 (menu)
    MOV  [SELECIONA_CENARIO_FUNDO], R7  ; seleciona o cenário de fundo

	MOV  R0, 40							; aguarda 4 segundos para que MC_SND4_INTERMISSION toque
	CALL delay 

    MOV  [APAGA_ECRÃ], R7               ; apaga todos os pixels já desenhados (o valor de R7 não é relevante)
    MOV  R7, MC_PIC0_MENU               ; cenário de fundo número 0 (menu)
    MOV  [SELECIONA_CENARIO_FUNDO], R7  ; seleciona o cenário de fundo

menu_loop:                              ; mostra o menu principal do jogo
    CALL key_down                       ; R1 contem a tecla primida assim como a variavel TECLA

    MOV R0, KEY_C                       ; Lê a tecla C para iniciar o jogo
    MOV R1, [TECLA]
    MOV R2, IS_KEY_C_DOWN
    CALL is_key_pressed_first_time      ; verifica se a tecla foi primida a 1ª vez (R3=1 se sim)
    CMP R3, 1
    JZ joga

    jmp menu_loop


; *********************************************************************
; * inicia o jogo
; *********************************************************************
joga:
    MOV R0, MC_SND0_BEGINNING
    CALL play_sound                     ; toca o inicio do jogo

    MOV  [APAGA_ECRÃ], R7               ; apaga todos os pixels já desenhados (o valor de R1 não é relevante)
    MOV  R7, MC_PIC1_LABIRINTO          ; cenário de fundo número 1
    MOV  [SELECIONA_CENARIO_FUNDO], R7  ; seleciona o cenário de fundo

    MOV  R7, DEF_PACMAN_R               ; define a tabela gráfica inicial do pacman (boca aberta à direita)
    MOV  [PACMAN_INDEX], R7
    MOV  [PACMAN_INDEX_DIR], R7

    MOV  R7, LINHA_PACMAN_INICIAL       ; posiciona o pacman
    MOV  [LINHA_PACMAN], R7
    MOV  R7, COLUNA_PACMAN_INICIAL
    MOV  [COLUNA_PACMAN], R7

    MOV  R7, 0
    MOV  [CONTADOR_UNIDADES], R7        ; inicializa o CONTADOR_UNIDADES
    MOV  [CONTADOR_DEZENAS], R7         ; inicializa o CONTADOR_DEZENAS
    MOV  [CONTADOR_CENTENAS], R7        ; inicializa o CONTADOR_CENTENAS
    CALL clear_display                  ; limpa o display de 7 segmentos

    CALL init_ghosts                    ; inicializa os fantasmas na GHOST_TABLE

    MOV  R0, 0
    MOV  [REBUCADO_UL_COMIDO], R0       ; prepara os rebuçados
    MOV  [REBUCADO_DL_COMIDO], R0
    MOV  [REBUCADO_UR_COMIDO], R0
    MOV  [REBUCADO_DR_COMIDO], R0
    CALL desenha_rebucados              ; desenha os 4 rebuçados na sala

    MOV  [PACMAN_APANHADO], R0          ; o pacman ainda não foi apanhado
    MOV  [INT_TERMINA_EXPLOSAO], R0     ; rearma variável do tempo de explosão

    CALL pinta_paredes                  ; desenha as paredes da sala

; *********************************************************************
; * ciclo principal de um jogo em curso
; *********************************************************************
joga_loop:
    CALL key_down                       ; R1 contem agora a tecla primida assim como a variavel TECLA
    CALL move_pacman
    CALL desenha_o_pacman               ; desenha o pacman
    CALL come_rebucado

    MOV  R0, NUM_MAX_GHOST
    CMP  R0, 0
    JZ   no_ghosts                      ; skip if NUM_MAX_GHOST=0
    CALL move_ghosts
    CALL desenha_os_fantasmas           ; desenha os fantasmas
no_ghosts:

    CALL incrementa_tempo_de_jogo

; *********************************************************************
; * todos os rebuçados foram comidos?
; *********************************************************************
    MOV  R0, 1
    MOV  R1, [REBUCADO_UL_COMIDO]
    AND  R0, R1
    MOV  R1, [REBUCADO_DL_COMIDO]
    AND  R0, R1
    MOV  R1, [REBUCADO_UR_COMIDO]
    AND  R0, R1
    MOV  R1, [REBUCADO_DR_COMIDO]
    AND  R0, R1
    CMP  R0, 1
    JZ   celebra_vitoria

; *********************************************************************
; * pacman foi apanhado?
; *********************************************************************
    MOV  R0, [PACMAN_APANHADO]
    CMP  R0, 1
    JZ   game_over

; *********************************************************************
; * expirou o tempo?
; *********************************************************************
    MOV  R0, [CONTADOR_CENTENAS]
    CMP  R0, 1
    JZ   game_over

; *********************************************************************
; * pause the game?
; *********************************************************************
    CALL game_paused

; *********************************************************************
; * aborta o jogo se atuada a tecla E (flanco descendente)
; *********************************************************************
    MOV  R0, KEY_E
    MOV  R1, [TECLA]
    MOV  R2, IS_KEY_E_DOWN
    CALL is_key_pressed_first_time      ; verifica se a tecla foi primida a 1ª vez (R3=1 se sim)
    CMP  R3, 1
    JZ   menu

    JMP  joga_loop                      ; ciclo principal do jogo


; *********************************************************************
; * vitória no jogo
; *********************************************************************
celebra_vitoria:

    MOV  [APAGA_ECRÃ], R7               ; apaga todos os pixels já desenhados (o valor de R7 não é relevante)
    MOV  R7, MC_PIC3_VITORIA            ; cenário de fundo
    MOV  [SELECIONA_CENARIO_FUNDO], R7  ; seleciona o cenário de fundo
    MOV R0, MC_SND4_INTERMISSION
    CALL play_sound                     ; toca o inicio do programa
    MOV R0, 60                           ; programa TIMER_GENERICO_1
    call delay
    JMP menu

; *********************************************************************
; * game_over
; *********************************************************************
game_over:
    MOV R0, 15                          ; programa TIMER_GENERICO_1 para contar R0*100ms
    CALL delay                          ; DRAMA !

    MOV  R1, [LINHA_PACMAN]
    MOV  R2,  [COLUNA_PACMAN]
    MOV  R0, MC_SND2_DEATH
    CALL play_sound
    EI2                                 ; permite interrupções 2 (contagem do tempo de explosão)
game_over_loop:
    MOV  R0, DEF_EXPLOSAO_1
    CALL apaga_boneco                   ; params R0=boneco, R1=linha, R2=coluna
    MOV  R4, R0
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco
    MOV R0, 2                           ; programa TIMER_GENERICO_1 para contar R0*100ms
    CALL delay

    MOV  R0, DEF_EXPLOSAO_2
    CALL apaga_boneco                   ; params R0=boneco, R1=linha, R2=coluna
    MOV  R4, R0
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco
    MOV R0, 2                           ; programa TIMER_GENERICO_1 para contar R0*100ms
    CALL delay

    MOV  R0, DEF_EXPLOSAO_3
    CALL apaga_boneco                   ; params R0=boneco, R1=linha, R2=coluna
    MOV  R4, R0
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco
    MOV R0, 2                           ; programa TIMER_GENERICO_1 para contar R0*100ms
    CALL delay
    MOV  R0, [INT_TERMINA_EXPLOSAO]
    CMP  R0, 1
    JNZ  game_over_loop
    DI2                                 ; inibe interrupções 2 (contagem do tempo de explosão)

    MOV  [APAGA_ECRÃ], R7               ; apaga todos os pixels já desenhados (o valor de R7 não é relevante)
    MOV  R2, MC_PIC5_GAME_OVER          ; cenário de fundo número
    MOV  [SELECIONA_CENARIO_FUNDO], R2  ; seleciona o cenário de fundo
    MOV  R0, 30                         ; programa TIMER_GENERICO_1
    CALL delay

    JMP menu

; *********************************************************************
; * game paused
; *     pausa/retoma o jogo se atuada a tecla D (flanco descendente)
; * entrada: nada
; * saida: nada
; *********************************************************************
game_paused:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3

    MOV  R0, KEY_D                       ; verifica tecla de pausa
    MOV  R1, [TECLA]
    MOV  R2, IS_KEY_D_DOWN
    CALL is_key_pressed_first_time      ; verifica se a tecla foi primida a 1ª vez (R3=1 se sim)
    CMP  R3, 1
    JNZ  pausa_jogo_sai
	
pausa_jogo_loop:
	MOV  R0, [TIMER_GENERICO_1]
	MOV  R1, 1
	AND  R0, R1
	JZ   pausa_jogo_1
    MOV  R2, MC_PIC2_GAME_PAUSED        ; cenário de fundo número
    MOV  [SELECIONA_CENARIO_FUNDO], R2  ; seleciona o cenário de fundo
	JMP  pausa_jogo_2
pausa_jogo_1:
    MOV  R2, MC_PIC4_GAME_PAUSED_DRK    ; cenário de fundo número
    MOV  [SELECIONA_CENARIO_FUNDO], R2  ; seleciona o cenário de fundo
pausa_jogo_2:
	
    CALL key_down                       ; R1 contem a tecla primida assim como a variavel TECLA
    MOV  R0, KEY_D                      ; verifica tecla de pausa
    MOV  R1, [TECLA]
	CMP  R0, R1
	JNZ  pausa_jogo_loop

    MOV  R7, MC_PIC1_LABIRINTO          ; cenário de fundo número 1 (jogo)
    MOV  [SELECIONA_CENARIO_FUNDO], R7  ; seleciona o cenário de fundo

pausa_jogo_sai:
    POP  R3
    POP  R2
    POP  R1
    POP  R0
    RET

; *********************************************************************
; * desenha_o_pacman
; *     desenha o pacman
; * entrada: nada
; * saida: nada
; *********************************************************************
desenha_o_pacman:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R4
    MOV  R1, [LINHA_PACMAN]             ; linha do boneco
    MOV  R2, [COLUNA_PACMAN]            ; coluna do boneco
    MOV  R4, [PACMAN_INDEX]             ; endereço da tabela que define o boneco
    MOV  R0, R4
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco
    POP  R4
    POP  R2
    POP  R1
    POP R0
    RET

; *********************************************************************
; * desenha_os_fantasmas
; *     desenha os fantasmas
; * entrada: nada
; * saida: nada
; *********************************************************************
desenha_os_fantasmas:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R4
    PUSH R5
    PUSH R6
    PUSH R7
	PUSH R8

    MOV  R0, GHOST_TABLE
    MOV  R5, NUM_MAX_GHOST
    MOV  R6, GHOST_TABLE_WIDTH
    MOV  R7, 2
desenha_ghost_loop:
    PUSH R0
    MOV  R4, [R0]
    CMP  R4, 0
    JZ   não_desenha_ghost              ; se o fantasma está inativo não o desenha

    ADD  R0, R7                         ; R0 aponta para a linha do fantasma
    MOV  R1, [R0]                       ; linha do boneco
    ADD  R0, R7                         ; R0 aponta para a coluna do fantasma
    MOV  R2, [R0]                       ; coluna do boneco
    MOV  R4, DEF_GHOST                  ; endereço da tabela que define o boneco

	MOV  R8, FANTASMAS_COLORIDOS
	CMP  R8, 1
	JNZ  desenha_ghost_normais
	ADD  R0, R7
	CALL pinta_fantasma
desenha_ghost_normais:

    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco
não_desenha_ghost:
    POP R0
    ADD R0, R6                          ; aponta para a próxima linha da tabela dos fantasmas
    DEC  R5
    CMP  R5, 0
    JNZ desenha_ghost_loop

	POP  R8
    POP  R7
    POP  R6
    POP  R5
    POP  R4
    POP  R2
    POP  R1
    POP  R0
    RET


; *********************************************************************
; * pinta fantasma
; *     troca a cor de um fantasma
; * entrada: nada
; * saida: nada
; *********************************************************************
pinta_fantasma:   						; R0 aponta para a cor nova
	PUSH R0
	PUSH R1
	PUSH R2
	PUSH R3
	PUSH R4
	PUSH R9
	PUSH R10
	PUSH R11

	MOV  R1, [R0]               		; nova cor
	MOV  R9, DEF_GHOST

	MOV  R10, [R9]						; altura de um fantasma
	ADD  R9, R7
	MOV  R11, [R9]						; largura de um fantasma

pinta_fantasmas_loop1:
	MOV  R4, R11

pinta_fantasmas_loop2:
	ADD  R9, R7
	MOV  R3, [R9]	        			; lê pixel e verifica que é um pixel colorido
	CMP  R3, 0
	JZ  não_pinta
	MOV  [R9], R1               		; troca o pixel do fantasma
não_pinta:
    DEC  R4
	CMP  R4, 0
	JNZ  pinta_fantasmas_loop2
	DEC  R10
	CMP  R10, 0
	JNZ  pinta_fantasmas_loop1

	POP  R11
	POP  R10
	POP  R9
	POP  R4
	POP  R3
	POP  R2
	POP  R1
	POP  R0
	RET

; *********************************************************************
; * move_ghosts
; *     desloca os fantasmas e de INT_MOVE_PACMAN
; * entrada: nada
; * saida: a variavel COLISAO é atualizada após chamada a move_boneco
; *********************************************************************
move_ghosts:
    PUSH R0
    MOV  R0, [INT_MOVE_GHOSTS]
    CMP  R0, 1
    JZ   ok_to_move_ghosts               ; verifica autorização de movimento dos fantasmas (interrupt)
    POP  R0
    RET
ok_to_move_ghosts:
    MOV  R0, 0
    MOV  [INT_MOVE_GHOSTS], R0          ; faz rearm do interrupt de movimento dos fantasmas
    CALL activate_ghosts

    MOV  R0, GHOST_TABLE
    MOV  R1, NUM_MAX_GHOST
    MOV  R10, GHOST_TABLE_WIDTH           ; largura da GHOST_TABLE
    MOV  R11, 2

move_ghosts_loop:
    PUSH R0
    PUSH R1
    MOV  R3, [R0]                        ; fantasma ativado?
    CMP  R3, 0
    JZ   move_ghosts_next                 ; se não está ativado passa ao fantasma seguinte

    ADD  R0, R11                         ; R0 aponta para a linha deste fantasma
    MOV  R1, R0                          ; R1 contém apontador para alinha do fantasma
    MOV  R5, [LINHA_PACMAN]
    MOV  R6, [R0]
    SUB  R6, R5
    JNN  move_ghosts_up
    MOV  R3, +1                          ; R3 contém o deslocamento vertical deste fantasma
    JMP  move_ghosts_down
move_ghosts_up:
    MOV  R3, -1                          ; R3 contém o deslocamento vertical deste fantasma
move_ghosts_down:

    ADD  R0, R11                         ; R0 aponta para a coluna deste fantasma
    MOV  R2, R0                          ; R2 contém apontador para a coluna do fantasma
    MOV  R5, [COLUNA_PACMAN]
    MOV  R6, [R0]
    SUB  R6, R5
    JNN  move_ghosts_left
    MOV  R4, +1                          ; R4 contém o deslocamento horizontal deste fantasma
    JMP  move_ghosts_right
move_ghosts_left:
    MOV  R4, -1                          ; R4 contém o deslocamento horizontal deste fantasma
move_ghosts_right:

    MOV  R0, RANDOMINA_MOVIMENTO         ; CHAMA A FUNÇÃO RANDOMINA DE MOVIMENTO ALTERNATIVO
    CMP  R0, 1
    JNZ  não_randomina
    CALL ramdomina

    MOV  R0, [R2]                        ; impede fantasmas de regressarem pelos tuneis
    MOV  R6, -2
    CMP  R6, R0
    JNZ  não_limita_à_esquerda
    MOV  R4, 0
    MOV  R0, -1
    MOV  [R2], R0
    JMP  não_limita_à_direita
não_limita_à_esquerda:
    MOV  R0, [R2]
    MOV  R6, 62
    CMP  R6, R0
    JNZ  não_limita_à_direita
    MOV  R4, 1
    MOV  R0, 60
    MOV  [R2], R0
não_limita_à_direita:

não_randomina:

    MOV  R0, DEF_GHOST
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal

    MOV  R0, [COLISAO]                  ; deteta se este fantasma apanhou o pacman
    MOV  R1, COLISAO_PACMAN
    AND  R0, R1
    JZ   move_ghosts_next
    MOV  R0, 1
    MOV  [PACMAN_APANHADO], R0

move_ghosts_next:
    POP  R1
    POP  R0
    ADD  R0, R10                        ; próximo fantasma
    DEC  R1
    CMP  R1, 0                          ; ainda há fantasmas?
    JNZ  move_ghosts_loop
    POP  R0
    RET

; *********************************************************************
; * função auxiliar move_ghosts de movimento aleaório dos fantasmas
; * mediante uma probabilidade, ajusta R3 e R4
; *********************************************************************
ramdomina:
    PUSH R10
    MOV  R10, 15                        ; x% de probabilidade
    CALL testa_probabilidade            ; param R10=probabilidade / retorna flag N=1 se se concretizou a probabilidade
    JNN  ramdomino1
    NEG  R3
ramdomino1:
    MOV  R10, 15                        ; x% de probabilidade
    CALL testa_probabilidade            ; param R10=probabilidade / retorna flag N=1 se se concretizou a probabilidade
    JNN  ramdomino2
    NEG  R4
ramdomino2:
    POP  R10
    RET


; *********************************************************************
; * activate_ghosts
; *     percorre a tabela de fantasmas e de ativa os fantasmas aleatóriamente
; * entrada: nada
; * saida: a tabela GHOST_TABLE é atualizada
; *********************************************************************
activate_ghosts:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R10

    MOV  R0, GHOST_TABLE
    MOV  R1, NUM_MAX_GHOST
    MOV  R2, GHOST_TABLE_WIDTH           ; largura da GHOST_TABLE

activate_ghosts_loop:
    MOV  R10, [R0]
    CMP  R10, 1
    JZ   activate_ghosts_loop_continue  ; se já está ativo passa para o seguinte

    MOV  R10, 5                         ; x% de probabilidade de um fantasma ser ativado a cada 500ms
    CALL testa_probabilidade            ; param R10=probabilidade / retorna flag N=1 se se concretizou a probabilidade
    JNN  activate_ghosts_loop_continue
    MOV  R10, 1
    MOV  [R0], R10                      ; ativa o fantasma

activate_ghosts_loop_continue:

    ADD  R0, R2                         ; next ghost in the GHOST_TABLE
    DEC  R1
    CMP  R1, 0                          ; ainda há fantasmas?
    JNZ  activate_ghosts_loop

    POP  R10
    POP  R2
    POP  R1
    POP  R0
    RET

; *********************************************************************
; * init_ghosts
; *     percorre a tabela de fantasmas e de desativa-os a todos.
; * entrada: nada
; * saida: a tabela GHOST_TABLE é atualizada com os fantasmas inativos
; *        as coordenadas iniciais de cada fantasma são também
; *        inicalizadas aleatóriamente para quando ele for ativado
; *********************************************************************
init_ghosts:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R7
    PUSH R10
    PUSH R11

    MOV R11, 2

    MOV  R0, GHOST_TABLE
    MOV  R1, NUM_MAX_GHOST               ; conta os fantasmas
    CMP  R1, 0
    JZ   init_ghosts_no_ghosts           ; no ghosts in this game

init_ghosts_loop:
    MOV  R7, 0
    MOV  [R0], R7                        ; desativa fantasma

    ADD  R0, R11                         ; R0 aponta para a linha do fantasma

    MOV  R7, 14                          ; linha onde começam os fantasmas
    MOV  [R0], R7

    ADD  R0, R11                         ; R0 aponta para a coluna do fantasma
    MOV  R10, 50                         ; 50% dos fantasmas começam do lado esquerdo
    CALL testa_probabilidade             ; param R10=probabilidade / retorna flag N=1 se se concretizou a probabilidade
    JNN  init_ghosts_right
    MOV  R7, 0                           ; coluna onde surgem os fantasmas à esquera
    MOV  [R0], R7
    JMP init_ghosts_left
init_ghosts_right:
    MOV R7, 60                           ; coluna onde surgem os fantasmas à direita
    MOV [R0], R7
init_ghosts_left:

    ADD  R0, R11                        ; não afetamos a cor do fantasma
    ADD  R0, R11                        ; R0 aponta para o fantasma seguinte

    DEC  R1
    CMP  R1, 0                          ; ainda há fantasmas?
    JNZ init_ghosts_loop

init_ghosts_no_ghosts:
    POP  R11
    POP  R10
    POP  R7
    POP  R2
    POP  R1
    POP  R0
    RET

; *********************************************************************
; * move_pacman
; *     desloca o pacman em funcao da tecla atuada e de INT_MOVE_PACMAN
; * entrada: a variavel TECLA contem a tecla atuada
; * saida: a variavel COLISAO é atualizada após chamada a move_boneco
; *        o simbolo gráfico do pacman é atualizado em função da tecla atuada
; *********************************************************************
move_pacman:
    PUSH R0
    MOV  R0, [INT_MOVE_PACMAN]
    CMP  R0, 1
    JZ   ok_to_move_pacman              ; verifica autorização de movimento do pacman (interrupt)
    POP  R0
    RET
ok_to_move_pacman:
    MOV  R0, 0
    MOV  [INT_MOVE_PACMAN], R0          ; reinicializa INT_MOVE_PACMAN=0

    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4
    PUSH R5
    PUSH R6
    PUSH R7
    PUSH R8

    MOV  R8, 0

    MOV  R0, [PACMAN_INDEX]
    MOV  R1, LINHA_PACMAN
    MOV  R2, COLUNA_PACMAN
    MOV  R6, [TECLA]

    MOV  R5, KEY_9                      ; move o pacman para baixo:
    CMP  R6, R5
    JNZ  no_key_9
    MOV  R8, 1
    MOV  R3, +1                         ; deslocalmento vertical
    MOV  R4, 0                          ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_D               ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_9:

    MOV  R5, KEY_1                      ; move o pacman para cima
    CMP  R6, R5
    JNZ  no_key_1
    MOV  R8, 1
    MOV  R3, -1                         ; deslocalmento vertical
    MOV  R4, 0                          ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_U               ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_1:

    MOV  R5, KEY_4                      ; move o pacman para a esquerda
    CMP  R6, R5
    JNZ  no_key_4
    MOV  R8, 1
    MOV  R3, 0                          ; deslocalmento vertical
    MOV  R4, -1                         ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_L               ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_4:

    MOV  R5, KEY_0                      ; move o pacman para a cima/esquerda
    CMP  R6, R5
    JNZ  no_key_0
    MOV  R8, 1
    MOV  R3, -1                         ; deslocalmento vertical
    MOV  R4, -1                         ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_UL              ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_0:

    MOV  R5, KEY_8                      ; move o pacman para a baixo/esquerda
    CMP  R6, R5
    JNZ  no_key_8
    MOV  R8, 1
    MOV  R3, +1                         ; deslocalmento vertical
    MOV  R4, -1                         ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_DL              ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_8:

    MOV  R5, KEY_6                      ; move o pacman para a direita
    CMP  R6, R5
    JNZ  no_key_6
    MOV  R8, 1
    MOV  R3, 0                          ; deslocalmento vertical
    MOV  R4, +1                         ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_R               ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_6:

    MOV  R5, KEY_2                      ; move o pacman para a cima/direita
    CMP  R6, R5
    JNZ  no_key_2
    MOV  R8, 1
    MOV  R3, -1                         ; deslocalmento vertical
    MOV  R4, +1                         ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_UR              ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_2:

    MOV  R5, KEY_A                      ; move o pacman para a baixo/direita
    CMP  R6, R5
    JNZ  no_key_a
    MOV  R8, 1
    MOV  R3, +1                         ; deslocalmento vertical
    MOV  R4, +1                         ; deslocamento horizontal
    CALL move_boneco                    ; params R0=boneco, R1=linha, R2=coluna, R3=deslc. vertical, R4=deslc. horizontal
    MOV  R7, DEF_PACMAN_DR              ; atualiza o simbolo gráfico do pacman
    MOV  [PACMAN_INDEX_DIR], R7         ; regista a direção em que o pacman se moveu
no_key_a:

    CALL anima_pacman                   ; params nada / retorna nada
    CALL limita_ou_teleporta

    POP  R8
    POP  R7
    POP  R6
    POP  R5
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    POP  R0
    RET

; *********************************************************************
; * anima_pacman
; *     faz o pacman abrir e fechar a boca quando se move
; * entrada: R8=1 se pacman em movimento, 0 se pacman parado
; * saida: atualiza PACMAN_INDEX
; *********************************************************************
anima_pacman:
    PUSH R0
    PUSH R1

    CMP  R8, 1
    JZ   anima_pacman_em_movimento
    MOV  R0, [PACMAN_INDEX_DIR]         ; pacman parado
    MOV  [PACMAN_INDEX], R0
    JMP  anima_pacman_sai

anima_pacman_em_movimento:
    MOV  R0, [PACMAN_EM_BOLA]
    CMP  R0, 1
    JNZ  anima_pacman_boca_aberta
    MOV  R0, DEF_PACMAN_BOLA
    MOV  [PACMAN_INDEX], R0         	; fecha a boca

	MOV  R0, PACMAN_CHEWS				; pacman mastiga com som!
	CMP  R0, 1
	JNZ  no_chew
	MOV  R0, [TIMER_GENERICO_1]
	MOV  R1, 3
	AND  R0, R1
	CMP  R0, 1
	JNZ  no_chew
	MOV  R0, MC_SND6_CHEW
    CALL play_sound                     ; toca o som de mastigar
no_chew:

    JMP  anima_pacman_sai
anima_pacman_boca_aberta:
    MOV  R0, [PACMAN_INDEX_DIR]     	; abre a boca
    MOV [PACMAN_INDEX], R0

anima_pacman_sai:
    POP  R1
    POP  R0
    RET


; *********************************************************************
; * limita_ou_teleporta
; *     limita ou teleporta o pacman pelos tuneis ajustando a coluna
; * entrada: nada
; * saida: atualiza COLUNA_PACMAN
; *********************************************************************
limita_ou_teleporta:
    MOV  R1, [LINHA_PACMAN]
    MOV  R2, [COLUNA_PACMAN]
    MOV  R0, [PACMAN_INDEX]
    CALL apaga_boneco                   ; params R0=boneco, R1=linha, R2=coluna

    MOV  R0, PACMAN_TELEPORTA
    CMP  R0, 1
    JNZ  pacman_nao_teleporta

    MOV  R0, -3
    CMP  R2, R0
    JNZ  pacman_nao_teleporta_esquerda
    MOV  R2, 61
    MOV  [COLUNA_PACMAN], R2
    JMP  pacman_teleporta_done
pacman_nao_teleporta_esquerda:
    MOV  R0, 62
    CMP  R2, R0
    JNZ  pacman_teleporta_done
    MOV  R2, -2
    MOV  [COLUNA_PACMAN], R2
    JMP  pacman_teleporta_done

pacman_nao_teleporta:
    MOV  R0, -1
    MOV  R2, [COLUNA_PACMAN]
    CMP  R2, R0
    JNZ  pacman_limita_esquerda
    MOV  R2, 0
    MOV  [COLUNA_PACMAN], R2
    JMP  pacman_teleporta_done
pacman_limita_esquerda:
    MOV  R0, 60
    CMP  R2, R0
    JNZ  pacman_teleporta_done
    MOV  R2, 59
    MOV  [COLUNA_PACMAN], R2
pacman_teleporta_done:
    RET

; *********************************************************************
; * move_boneco
; *     desloca um boneco no ecran
; * entrada:R0 contem um apontador para o boneco
; *         R1 contem um apontador para a LINHA onde está o boneco
; *         R2 contem um apontador para a COLUNA onde está o boneco
; *         R3 contem o deslocamento vertical -1 (0FFFFH), 0 ou +1
; *         R4 contem o deslocamento horizontal -1 (0FFFFH), 0 ou +1
; * saida: atualiza a variavel COLISAO
; *********************************************************************
move_boneco:
    PUSH R5
    PUSH R6
    PUSH R8
    PUSH R9
    PUSH R10

    MOV  R5, [R1]                       ; linha atual do boneco
    MOV  R6, [R2]                       ; coluna atual do boneco
    MOV  R9, R5

    PUSH R1
    PUSH R2
    MOV  R1, R5
    MOV  R2, R6
    CALL apaga_boneco                   ; params R0=boneco, R1=linha, R2=coluna

    ADD  R5, R3                         ; linha do boneco futura

    MOV  R1, R5
    MOV  R2, R6
    CALL deteta_colisoes                ; params R0=boneco, R1=linha, R2=coluna / retorna R10=colisao
    MOV  R8, R10                        ; regista o resultado a analise das colisões
    POP  R2
    POP  R1

    MOV  R7, COLISAO_PAREDE             ; não permite que um boneco atravesse uma parede
    AND  R7, R10
    CMP  R7, 0
    JNZ  nao_move_boneco_verticalmente
    MOV  [R1], R5                       ; atualiza linha do boneco
nao_move_boneco_verticalmente:

    MOV  R5, R9
    ADD  R6, R4                         ; coluna do boneco futura

    PUSH R1
    PUSH R2
    MOV  R1, R5
    MOV  R2, R6
    CALL deteta_colisoes                ; params R0=boneco, R1=linha, R2=coluna / retorna R10=colisao
    POP  R2
    POP  R1

    MOV  R7, COLISAO_PAREDE             ; não permite que um boneco atravesse uma parede
    AND  R7, R10
    CMP  R7, 0
    JNZ  nao_move_boneco_horizontalmente
    MOV  [R2], R6                       ; atualiza coluna do boneco
nao_move_boneco_horizontalmente:

    OR   R10, R8                        ; recupera o resultado da colisão "vertical"
    MOV  [COLISAO], R10                 ; regista o resultado a analise das colisões

    ; caso especial de movimento na diagonal?
    CMP  R10, 0
    JNZ   move_boneco_sai               ; se já aconteceu uma colisão não avalia mov. na diagonal

    MOV  R5, [R1]                       ; linha nova do boneco
    MOV  R6, [R2]                       ; coluna nova do boneco
    PUSH R1
    PUSH R2
    MOV  R1, R5
    MOV  R2, R6
    CALL deteta_colisoes                ; params R0=boneco, R1=linha, R2=coluna / retorna R10=colisao
    POP  R2
    POP  R1
    MOV  R7, COLISAO_PAREDE             ; não permite que um boneco atravesse uma parede
    AND  R7, R10
    CMP  R7, 0
    JZ   move_boneco_sai
    SUB  R6, R4
    MOV  [R2], R6                       ; corrige o movimento horizontal

move_boneco_sai:
    POP  R10
    POP  R9
    POP  R8
    POP  R6
    POP  R5
    RET

; *********************************************************************
; * deteta_colisoes
; *     deteta se na sua posicao futura um boneco vai colidir com
; *     uma parade, outro boneco ou um rebuçado.
; * entrada:R0 contem um apontador para o boneco
; *         R1 contem a LINHA onde irá estar o boneco
; *         R2 contem a COLUNA onde irá estar o boneco
; * saida: R10 retorna "bits de colisão", ou seja:
; *              bit 0 a "1" indica uma colisão com uma parede
; *              bit 1 a "1" indica uma colisão com um fantasma
; *              bit 2 a "1" indica uma colisão com um pacman
; *              bit 3 a "1" indica uma colisão com um rebucado
; *********************************************************************
deteta_colisoes:
    PUSH R0
    PUSH R1
    PUSH R4
    PUSH R5
    PUSH R6
    PUSH R7
    PUSH R8

    MOV  R10, 0                         ; R10 contem a word de colisões
    MOV  R5, [R0]                       ; Altura do boneco
    ADD  R0, 2
deteta_colisoes_loop1:
    MOV  R6, [R0]                       ; Largura do boneco
    MOV  [DEFINE_LINHA], R1             ; seleciona a linha
    MOV  R8, R2                         ; guardamos a coluna (R8 será um contador)
deteta_colisoes_loop2:
    MOV  [DEFINE_COLUNA], R8
    MOV  R4, [LEITURA_ECRÃ]             ; le o pixel que está na memoria gráfica

    MOV  R7, COR_PAREDE
    CMP  R4, R7
    JNZ  nao_deteta_colisoes_parede
    MOV  R7, COLISAO_PAREDE
    OR   R10, R7                        ; bit 0 a "1" indica uma colisão com uma parede
nao_deteta_colisoes_parede:
    MOV  R7, COR_GHOST
    CMP  R4, R7
    JNZ  nao_deteta_colisoes_ghost
    MOV  R7, COLISAO_GHOST
    OR   R10, R7                        ; bit 1 a "1" indica uma colisão com um fantasma
nao_deteta_colisoes_ghost:
    MOV  R7, COR_PACMAN
    CMP  R4, R7
    JNZ  nao_deteta_colisoes_pacman
    MOV  R7, COLISAO_PACMAN
    OR   R10, R7                        ; bit 2 a "1" indica uma colisão com um pacman
nao_deteta_colisoes_pacman:
    MOV  R7, COR_REBUCADO
    CMP  R4, R7
    JNZ  nao_deteta_colisoes_rebucado
    MOV  R7, COLISAO_REBUCADO
    OR   R10, R7                        ; bit 3 a "1" indica uma colisão com um rebucado
nao_deteta_colisoes_rebucado:

    INC  R8
    DEC  R6
    CMP  R6, 0
    JNZ  deteta_colisoes_loop2
    INC  R1
    DEC  R5
    CMP  R5, 0
    JNZ  deteta_colisoes_loop1

    POP  R8
    POP  R7
    POP  R6
    POP  R5
    POP  R4
    POP  R1
    POP  R0
    RET


; *********************************************************************
; * come_rebucado
; *     verifica se pacman comeu um rebuçado pelas suas coordenadas
; *     e coloca a 1 as viriáveis REBUCADO_XX_COMIDO
; * entrada: nada
; * saida: nada
; *********************************************************************
come_rebucado:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4

come_rebucado_UL:
    MOV  R1, [LINHA_PACMAN]
    MOV  R2, [COLUNA_PACMAN]

    MOV  R3, LINHA_REBUCADO_UL
    MOV  R4, COLUNA_REBUCADO_UL
    CMP  R1, R3
    JNZ  come_rebucado_DL
    CMP  R2, R4
    JNZ  come_rebucado_DL
    MOV  R1, REBUCADO_UL_COMIDO
    JMP  come_rebucado_mesmo

come_rebucado_DL:
    MOV  R3, LINHA_REBUCADO_DL
    DEC  R3
    MOV  R4, COLUNA_REBUCADO_DL
    CMP  R1, R3
    JNZ  come_rebucado_UR
    CMP  R2, R4
    JNZ  come_rebucado_UR
    MOV  R1, REBUCADO_DL_COMIDO
    JMP  come_rebucado_mesmo

come_rebucado_UR:
    MOV  R3, LINHA_REBUCADO_UR
    MOV  R4, COLUNA_REBUCADO_UR
    DEC  R4
    CMP  R1, R3
    JNZ  come_rebucado_DR
    CMP  R2, R4
    JNZ  come_rebucado_DR
    MOV  R1, REBUCADO_UR_COMIDO
    JMP  come_rebucado_mesmo

come_rebucado_DR:
    MOV  R3, LINHA_REBUCADO_DR
    DEC  R3
    MOV  R4, COLUNA_REBUCADO_DR
    DEC  R4
    CMP  R1, R3
    JNZ  come_rebucado_sai
    CMP  R2, R4
    JNZ  come_rebucado_sai
    MOV  R1, REBUCADO_DR_COMIDO

come_rebucado_mesmo:
    MOV R0, [R1]
    CMP R0, 0
    JNZ come_rebucado_sai               ; já foi comido

    MOV  R0, MC_SND3_EATFRUIT
    CALL play_sound

    MOV  R0, 1
    MOV  [R1], R0

come_rebucado_sai:
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    POP  R0
    RET


; *********************************************************************
; * clear_display
; *     limpa o display de 7 segmentos
; * entrada: nada
; * saida: nada
; *********************************************************************
clear_display:
    PUSH R1
    PUSH R4
    MOV  R4, DISPLAYS                   ; endereço do periférico dos displays
    MOV  R1, 0
    MOV  [R4], R1                       ; escreve linha e coluna a zero nos displays
    POP  R4
    POP  R1
    RET

; *********************************************************************
; * incrementa_tempo_de_jogo
; *     incrementa o número no display de 7 segmentos apenas
; *     se existiu uma interrupção (a cada segundo)
; * entrada: nada
; * saida: nada
; *********************************************************************
incrementa_tempo_de_jogo:				; Verifica se existiu uma interrupção para incrementar o tempo de jogo
    PUSH R0
    MOV  R0, [INT_INCREMENTA_TEMPO_DE_JOGO]  
    CMP  R0, 1
    JNZ  nao_incrementa_o_tempo_de_jogo
    call incrementa_display
    MOV  R0, 0
    MOV  [INT_INCREMENTA_TEMPO_DE_JOGO], R0
nao_incrementa_o_tempo_de_jogo:
    POP  R0
    RET

; *********************************************************************
; * incrementa_display
; *     incrementa o número no display de 7 segmentos
; * entrada: nada
; * saida: nada
; *********************************************************************
incrementa_display:
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4
    PUSH R5

    MOV  R1, [CONTADOR_UNIDADES]
    MOV  R2, [CONTADOR_DEZENAS]
    MOV  R3, [CONTADOR_CENTENAS]
    CMP  R3, 1
    JZ   number_full
    INC  R1
    MOV  R5, 0AH
    CMP  R1, R5
    JNZ  number_full
    MOV  R1, 0
    INC  R2
    CMP  R2, R5
    JNZ  number_full
    MOV  R1, 0
    MOV  R2, 0
    INC  R3
number_full:
    MOV  [CONTADOR_UNIDADES], R1
    MOV  [CONTADOR_DEZENAS], R2
    MOV  [CONTADOR_CENTENAS], R3
    MOV  R4, DISPLAYS                   ; endereço do periférico dos displays
    SHL  R2, 4
    OR   R1, R2
    SHL  R3, 8
    OR   R1, R3
    MOV  [R4], R1                       ; escreve unidades

    POP  R5
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    RET


; *********************************************************************
; * is_key_pressed_first_time
; *     função que deteta se uma tecla foi primida pela primeira vez
; *     ou seja, deteta o flanco descendente da atuação da tecla
; * entrada:
; *     em R0 o código da tecla a verificar
; *     em R1 a tecla lida atualmente
; *     em R2 o endereço da variavel IS_KEY_x_DOWN correspondente
; * saida:
; *     em R3 retorna 1 se sim, 0 nos outros casos
; *********************************************************************
is_key_pressed_first_time:
    PUSH R5
    CMP  R1, R0
    JZ   key_is_currently_pressed       ; SE a tecla está primida
    MOV  R5, 0                          ; limpamos IS_KEY_x_DOWN e retornamos R3=0
    MOV  [R2],R5
    MOV  R3, 0
    JMP  is_key_pressed_first_time_exit
key_is_currently_pressed:               ; está primida, vamos ver se á a 1ª vez
    MOV  R5,[R2]
    CMP  R5, 0
    JZ   is_key_first_time_pressed      ; SE já estava primida antes retornamos R3=0
    MOV  R3, 0
    JMP  is_key_pressed_first_time_exit
is_key_first_time_pressed:
    MOV  R5, 1
    MOV  [R2],R5
    MOV  R3, 1
is_key_pressed_first_time_exit:
    POP  R5
    RET

; *********************************************************************
; * key_down
; *     deteta se uma tecla foi primida e retorna-a em R1
; * entrada: nada
; * saida: codigo da tecla em R1, ou R1=0 se nenhuma tecla está primida
; *********************************************************************
key_down:
    PUSH R0
    PUSH R2
    PUSH R3
    PUSH R4
    PUSH R5

    MOV  R2, TEC_LIN                    ; endereço do periférico das linhas
    MOV  R3, TEC_COL                    ; endereço do periférico das colunas
    MOV  R4, DISPLAYS                   ; endereço do periférico dos displays
    MOV  R5, MASCARA                    ; para isolar os 4 bits de menor peso, ao ler as colunas do teclado
    MOV  R1, LINHA_TEC                  ; testar a linha 4
key_down_1:                             ; neste ciclo espera-se até uma tecla ser premida
    MOVB [R2], R1                       ; escrever no periférico de saída (linhas)
    MOVB R0, [R3]                       ; ler do periférico de entrada (colunas)
    AND  R0, R5                         ; elimina bits para além dos bits 0-3
    CMP  R0, 0                          ; há tecla premida?
    JNZ  key_down_success               ; se existe tecla premida, sai do loop
    SHR  R1, 1                          ; lê a linha sequinte do teclado
    CMP  R1, 0
    JNZ  key_down_1
    MOV  [TECLA], R1
    JMP  key_down_exit                  ; se nenhuma tecla premida, retorna
key_down_success:                       ; vai mostrar a linha e a coluna da tecla
    SHL  R1, 4                          ; coloca linha no nibble high
    OR   R1, R0                         ; junta coluna (nibble low)
    MOV  [TECLA], R1

key_down_exit:
    POP  R5
    POP  R4
    POP  R3
    POP  R2
    POP  R0
    RET

; *********************************************************************
; * desenha_boneco
; *     desenha uma figura genérica numa posição do ecran (tabela)
; * entrada:
; *     R1 contem a linha do ecran (0..63)
; *     R2 contem a coluna do ecran (0..31)
; *     R4 contem o apontador para a zona de memoria onde está o boneco
; * saida: nada
; *********************************************************************
desenha_boneco:                         ; desenha o boneco a partir da tabela
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4
    PUSH R5
    PUSH R6
    PUSH R7
    PUSH R8
    MOV  R6, [R4]                       ; obtém a altura do boneco
    ADD  R4, 2
    MOV  R5, [R4]                       ; obtém a largura do boneco
    ADD  R4, 2                          ; endereço da cor do 1º pixel (2 porque a largura é uma word)

desenha_pixels_coluna:                  ; desenha os pixels do boneco a partir da tabela
    MOV  R7, R5
    MOV  R8, R2
desenha_pixels_linha:                   ; desenha os pixels do boneco a partir da tabela
    MOV  R3, [R4]                       ; obtém a cor do próximo pixel do boneco
    CMP  R3, 0                          ; pixeis a 0 não são desenhados
    JZ   não_desenha_pixels_linha
    MOV  [DEFINE_LINHA], R1             ; seleciona a linha
    MOV  [DEFINE_COLUNA], R2            ; seleciona a coluna
    MOV  [DEFINE_PIXEL], R3             ; altera a cor do pixel na linha e coluna selecionadas
não_desenha_pixels_linha:
    ADD  R4, 2                          ; endereço da cor do próximo pixel (2 porque cada cor de pixel é uma word)
    ADD  R2, 1                          ; próxima coluna
    SUB  R7, 1                          ; menos uma coluna para tratar
    JNZ  desenha_pixels_linha           ; continua até percorrer toda a largura do objeto

    ADD  R1, 1                          ; proxima linha no ecran

    MOV  R2, R8
    SUB  R6, 1                          ; menos uma linha para tratar
    JNZ  desenha_pixels_coluna          ; continua até percorrer toda a largura do objeto
    POP  R8
    POP  R7
    POP  R6
    POP  R5
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    RET

; *********************************************************************
; * apaga_boneco
; *     apaga uma figura genérica numa posição do ecran (tabela)
; * entrada:
; *     R0 contem um apontador para o boneco
; *     R1 contem a linha do ecran (0..63)
; *     R2 contem a coluna do ecran (0..31)
; * saida: nada
; *********************************************************************
apaga_boneco:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4
    PUSH R5
    MOV  R3, 00000H                     ; opacidade no mínimo
    MOV  R5, [R0]
    ADD  R0, 2
    MOV  R4, [R0]
apaga_boneco_loop:
    CALL h_line                         ; params R1=Linha, R2=Coluna, R3=COR, R4=Comprimento
    INC  R1
    DEC  R5
    CMP  R5, 0
    JNZ apaga_boneco_loop
    POP  R5
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    POP  R0
    RET


; *********************************************************************
; * pinta_paredes
; *     pinta as paredes do cenario
; * entrada: nada
; * saida: nada
; *********************************************************************
pinta_paredes:
    MOV  R3, COR_PAREDE

    MOV  R1, 0                          ; primeiro pintamos as linhas horizontais
    MOV  R2, 0
    MOV  R4, 64
    CALL h_line                         ; Linha horizontal de topo

    MOV  R1, 31
    MOV  R2, 0
    MOV  R4, 64
    CALL h_line                         ; Linha horizontal do fundo

    MOV  R1, 10
    MOV  R2, 0
    MOV  R4, 3
    CALL h_line                         ; 4 Linhas horizontais nas entradas esquerdas

    MOV  R1, 12
    MOV  R2, 0
    MOV  R4, 3
    CALL h_line                         ; etc...

    MOV  R1, 19
    MOV  R2, 0
    MOV  R4, 3
    CALL h_line

    MOV  R1, 21
    MOV  R2, 0
    MOV  R4, 3
    CALL h_line

    MOV  R1, 10
    MOV  R2, 61
    MOV  R4, 3
    CALL h_line

    MOV  R1, 12
    MOV  R2, 61
    MOV  R4, 3
    CALL h_line

    MOV  R1, 19
    MOV  R2, 61
    MOV  R4, 3
    CALL h_line

    MOV  R1, 21
    MOV  R2, 61
    MOV  R4, 3
    CALL h_line

    MOV  R1, 12
    MOV  R2, 26
    MOV  R4, 3
    CALL h_line                         ; 4 Linhas horizontais na casa do pacman

    MOV  R1, 19
    MOV  R2, 26
    MOV  R4, 3
    CALL h_line                         ; etc ...

    MOV  R1, 12
    MOV  R2, 35
    MOV  R4, 3
    CALL h_line

    MOV  R1, 19
    MOV  R2, 35
    MOV  R4, 3
    CALL h_line

    MOV  R1, 0                           ; depois pintamos as linhas verticais
    MOV  R2, 0
    MOV  R4, 10
    CALL v_line

    MOV  R1, 21
    MOV  R2, 0
    MOV  R4, 10
    CALL v_line

    MOV  R1, 10
    MOV  R2, 2
    MOV  R4, 3
    CALL v_line

    MOV  R1, 19
    MOV  R2, 2
    MOV  R4, 3
    CALL v_line

    MOV  R1, 0
    MOV  R2, 63
    MOV  R4, 10
    CALL v_line

    MOV  R1, 21
    MOV  R2, 63
    MOV  R4, 10
    CALL v_line

    MOV  R1, 10
    MOV  R2, 61
    MOV  R4, 3
    CALL v_line

    MOV  R1, 19
    MOV  R2, 61
    MOV  R4, 3
    CALL v_line

    MOV  R1, 12
    MOV  R2, 25
    MOV  R4, 8
    CALL v_line

    MOV  R1, 12
    MOV  R2, 38
    MOV  R4, 8
    CALL v_line

    RET

h_line: ; R1=Linha, R2=Coluna, R3=COR, R4=Comprimento
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4
    MOV  [DEFINE_LINHA], R1             ; seleciona a linha
h_line_loop:
    MOV  [DEFINE_COLUNA], R2            ; seleciona a coluna
    MOV  [DEFINE_PIXEL], R3             ; altera a cor do pixel na linha e coluna selecionadas
    INC  R2
    DEC  R4
    CMP  R4, 0
    JNZ  h_line_loop
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    RET

v_line: ; R1=Linha, R2=Coluna, R3=COR, R4=Comprimento
    PUSH  R1
    PUSH  R2
    PUSH  R3
    PUSH  R4
    MOV   [DEFINE_COLUNA], R2            ; seleciona a coluna
v_line_loop:
    MOV  [DEFINE_LINHA], R1             ; seleciona a linha
    MOV  [DEFINE_PIXEL], R3             ; altera a cor do pixel na linha e coluna selecionadas
    INC  R1
    DEC  R4
    CMP  R4, 0
    JNZ  v_line_loop
    POP  R4
    POP  R3
    POP  R2
    POP  R1
    RET

; *********************************************************************
; * desenha_rebucados
; *     desenhaa os 4 rebuçados no ercã
; * entrada: nada
; * saida: nada
; *********************************************************************
desenha_rebucados:
    PUSH R1
    PUSH R2
    PUSH R4

    MOV  R1, LINHA_REBUCADO_UL          ; linha do boneco
    MOV  R2, COLUNA_REBUCADO_UL         ; coluna do boneco
    MOV  R4, DEF_REBUCADO               ; endereço da tabela que define o boneco
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco

    MOV  R1, LINHA_REBUCADO_DL          ; linha do boneco
    MOV  R2, COLUNA_REBUCADO_DL         ; coluna do boneco
    MOV  R4, DEF_REBUCADO               ; endereço da tabela que define o boneco
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco

    MOV  R1, LINHA_REBUCADO_UR          ; linha do boneco
    MOV  R2, COLUNA_REBUCADO_UR         ; coluna do boneco
    MOV  R4, DEF_REBUCADO               ; endereço da tabela que define o boneco
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco

    MOV  R1, LINHA_REBUCADO_DR          ; linha do boneco
    MOV  R2, COLUNA_REBUCADO_DR         ; coluna do boneco
    MOV  R4, DEF_REBUCADO               ; endereço da tabela que define o boneco
    CALL desenha_boneco                 ; params R1=linha ,R2=coluna, R4=boneco

    POP  R4
    POP  R2
    POP  R1
    RET

; *********************************************************************
; * play_sound
; *     toca um som
; * entrada: R0 contém o index no media center do som a tocar
; * saida: nada
; *********************************************************************
play_sound:
    MOV  [PLAY_MEDIA], R0               ; toca o ficheiro wav configurado
    RET


; *********************************************************************
; * delay
; *     R0 contém o número de centenas de milisegundos
; * entrada: nada
; * saida: nada
; *********************************************************************
delay:
    PUSH R0
    MOV  [TIMER_GENERICO_1], R0
delay_loop:
    MOV  R0, [TIMER_GENERICO_1]
    CMP  R0, 0
    JNZ  delay_loop
    POP  R0
    RET

; *********************************************************************
; * testa_probabilidade
; *     testa probabilidade de 10 por cento
; * entrada: R10 contem o valor a testar de 0 a 100
; * saida: a flag N=1 se probabilidade se concretizou
; *********************************************************************
testa_probabilidade:
    PUSH R0
    PUSH R1
    CALL aleatorio                      ; coloca em R0 um valor entre 0 e 255
    MOV  R1, 100
    MUL  R0, R1
    MOV  R1, 255
    DIV  R0, R1
    MOV  R1, R10
    SUB  R0, R1                         ; ativa (ou não) a flag N
    POP  R1
    POP  R0
    RET

; *********************************************************************
; * aleatorio
; *     gera número aleatório entre 0 e 255
; * entrada: nada
; * saida: R0
; *********************************************************************
aleatorio:
    PUSH R1
    PUSH R2
    MOV  R1, 0E000H                     ; endereço do PIN
    MOV  R0, [R1]                       ; R0 contem agora um valor aleatório
    MOV  R1, R0
    SHR  R1, 8                          ; deslocamos a parte alta da word
    MOV  R2, 000FFH                     ; máscara do byte de menor peso
    AND  R0, R2                         ; isolamos a parte baixa da word
    XOR  R0, R1                         ; aleatório é gerado com o XOR de ambos os bytes
    POP  R2
    POP  R1
    RET

; **********************************************************************
; ROT_INT_0 - Rotina de atendimento da interrupção 0
;           Autoriza um movimento dos fantasmas (500ms)
; **********************************************************************
rot_int_0:
    PUSH R0
    MOV  R0, 1
    MOV  [INT_MOVE_GHOSTS], R0
    POP  R0
    RFE                                 ; Return From Exception (diferente do RET)

; **********************************************************************
; ROT_INT_1 - Rotina de atendimento da interrupção 1
;           Autoriza o incremento do display de 7 segmentos (1s)
; **********************************************************************
rot_int_1:
    PUSH R0
    MOV  R0, 1
    MOV  [INT_INCREMENTA_TEMPO_DE_JOGO], R0
    POP  R0
    RFE                                 ; Return From Exception (diferente do RET)

; **********************************************************************
; ROT_INT_2 - Rotina de atendimento da interrupção 2
;           Informa que uma explosão deve terminar
; **********************************************************************
rot_int_2:
    PUSH R0
    MOV  R0, 1
    MOV  [INT_TERMINA_EXPLOSAO], R0
    POP  R0
    RFE                                 ; Return From Exception (diferente do RET)

; **********************************************************************
; ROT_INT_3 -  Rotina de atendimento da interrupção 3
;           Autoriza um movimento do pacman
; *         Assinala que pacman deve ser uma bola
; *         Decrementa o timer genérico
; *         (100ms)
; **********************************************************************
rot_int_3:
    PUSH R0

    MOV  R0, 1
    MOV  [INT_MOVE_PACMAN], R0          ; autoriza movimento do pacman

    MOV  R0, [PACMAN_EM_BOLA]           ; assinala que pacman deve ser uma bola
    NEG  R0
    MOV  [PACMAN_EM_BOLA], R0

    MOV  R0, [TIMER_GENERICO_1]           ; decrementa o timer genérico 1
    DEC  R0
    MOV  [TIMER_GENERICO_1], R0

    POP  R0
    RFE                                 ; Return From Exception (diferente do RET)
