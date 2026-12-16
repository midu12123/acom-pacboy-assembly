; *********************************************************************
; * IST-UL
; * Modulo:     projeto.asm
; * Grupo:      06
; * Projeto de grupo (3 alunos)
; *
; *********************************************************************

; **********************************************************************
; * Constantes do display de 7 segmentos
; **********************************************************************
DISPLAYS                EQU 0A000H  ; endereço dos displays de 7 segmentos (periférico POUT-1)
NIBBLE_3_0              EQU 000FH  ; máscara para isolar os 4 bits de menor peso	
NIBBLE_7_4              EQU 00F0H  ; máscara para isolar os bits 7 a 4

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
DEFINE_LINHA            EQU 600AH   ; endereço do comando para definir a linha
DEFINE_COLUNA           EQU 600CH   ; endereço do comando para definir a coluna
DEFINE_PIXEL            EQU 6012H   ; endereço do comando para escrever um pixel
APAGA_AVISO             EQU 6040H   ; endereço do comando para apagar o aviso de nenhum cenário selecionado
APAGA_ECRÃ              EQU 6002H   ; endereço do comando para apagar todos os pixels já desenhados
SELECIONA_CENARIO_FUNDO EQU 6042H   ; endereço do comando para selecionar uma imagem de fundo

LINHA                   EQU  16     ; linha do boneco (a meio do ecrã))
COLUNA                  EQU  30     ; coluna do boneco (a meio do ecrã)

LARGURA_PACMAN          EQU  4      ; largura do boneco
ALTURA_PACMAN           EQU  5
COR_PACMAN              EQU 0FFF0H  ; cor do pixel: vermelho em ARGB (opaco e vermelho no máximo, verde e azul a 0)

LARGURA_GHOST           EQU  4      ; largura do boneco
ALTURA_GHOST            EQU  4
COR_GHOST               EQU 0FF00H  ; cor do pixel: vermelho em ARGB (opaco e vermelho no máximo, verde e azul a 0)


; *********************************************************************************
; * Constantes som
; *********************************************************************************
PLAY_MEDIA              EQU  6000H + 5AH

; **********************************************************************
; * ZONA DE DADOS 
; **********************************************************************
    PLACE       0200H               

DEF_PACMAN_BOCA:  ; tabela que define o pacman com a boca aberta (cor, largura, pixels)
    WORD        ALTURA_PACMAN
    WORD        LARGURA_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        COR_PACMAN, 0         , 0         , 0
    WORD        COR_PACMAN, COR_PACMAN, COR_PACMAN, COR_PACMAN
    WORD        0         , COR_PACMAN, COR_PACMAN, 0
 
DEF_GHOST:        ; tabela que define o fantasma (cor, largura, pixels)
    WORD        ALTURA_GHOST
    WORD        LARGURA_GHOST
    WORD        0        , COR_GHOST, COR_GHOST, 0
    WORD        COR_GHOST, COR_GHOST, COR_GHOST, COR_GHOST
    WORD        COR_GHOST, COR_GHOST, COR_GHOST, COR_GHOST
    WORD        COR_GHOST, 0        , 0        , COR_GHOST


CONTADOR_UNIDADES:  WORD    0
CONTADOR_DEZENAS:   WORD    0
CONTADOR_CENTENAS:  WORD    0

TECLA:              WORD    0
IS_KEY_0_DOWN:      WORD    0
IS_KEY_1_DOWN:      WORD    0
IS_KEY_2_DOWN:      WORD    0

    
PILHA: STACK        0100H               ; necessitamos de um stack...
SP_INICIAL:                             ; inicio da pilha
 
; **********************************************************************
; * Código
; **********************************************************************
    PLACE      0
    MOV SP, SP_INICIAL                  ; Inicializa o SP
    
    MOV  [APAGA_AVISO], R7              ; apaga o aviso de nenhum cenário selecionado (o valor de R1 não é relevante)
    MOV  [APAGA_ECRÃ], R7               ; apaga todos os pixels já desenhados (o valor de R1 não é relevante)
    MOV  R7, 0                          ; cenário de fundo número 0
    MOV  [SELECIONA_CENARIO_FUNDO], R7  ; seleciona o cenário de fundo

    CALL clear_display
  
; *********************************************************************
; * Função principal do programa
; *********************************************************************
main_loop:
    MOV  R1, LINHA                      ; linha do boneco
    MOV  R2, COLUNA                     ; coluna do boneco
    MOV  R4, DEF_PACMAN_BOCA            ; endereço da tabela que define o boneco
    CALL desenha_boneco                 
                                        
    MOV  R1, LINHA                      ; linha do boneco
    MOV  R2, COLUNA - 20                ; coluna do boneco
    MOV  R4, DEF_GHOST                  ; endereço da tabela que define o boneco
    CALL desenha_boneco                 

    CALL key_down                       ; R1 contem a tecla primida assim como a variavel TECLA
    
    MOV R0, KEY_2                       ; Esta parte do código toca um som quando a tecla 2 é atuada
    MOV R1, [TECLA]
    MOV R2, IS_KEY_2_DOWN
    CALL is_key_pressed_first_time      ; verifica se a tecla foi primida a 1ª vez (R3=1 se sim)
    CMP R3, 1
    JNZ nao_toca
    CALL play_sound 
nao_toca:    

    ; Incrementa contador 2
    MOV R1, [TECLA]
    MOV R5, KEY_1
    CMP R1, R5
    JNZ nao_incrementa
    call incrementa_display
    call delay
nao_incrementa:    

    ; Decrementa contador 2
    MOV R1, [TECLA]
    MOV R5, KEY_0
    CMP R1, R5
    JNZ nao_decrementa
    call decrementa_display
    call delay
nao_decrementa:    

    JMP  main_loop                      ; retorna ao ciclo principal

; *********************************************************************
; * clear_display
; *     limpa o display
; * entrada: nada
; * saida: nada
; *********************************************************************
clear_display:    
    MOV  R4, DISPLAYS                   ; endereço do periférico dos displays
    MOV  R1, 0
    MOV  [R4], R1                       ; escreve linha e coluna a zero nos displays
    RET

; *********************************************************************
; * incrementa_display
; *     incrementa o número no display
; * entrada: nada
; * saida: nada
; *********************************************************************
incrementa_display:
    MOV  R1, [CONTADOR_UNIDADES]
    MOV  R2, [CONTADOR_DEZENAS]
    MOV  R3, [CONTADOR_CENTENAS]
    CMP R3, 1
    JZ number_full
    INC R1
    MOV R5, 0AH
    CMP R1, R5
    JNZ number_full
    MOV R1, 0
    INC R2
    CMP R2, R5
    JNZ number_full
    MOV R1, 0
    MOV R2, 0
    INC R3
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
    RET

; *********************************************************************
; * decrementa_display
; *     decrementa o número no display
; * entrada: nada
; * saida: nada
; *********************************************************************
decrementa_display:
    MOV  R1, [CONTADOR_UNIDADES]
    MOV  R2, [CONTADOR_DEZENAS]
    MOV  R3, [CONTADOR_CENTENAS]
    DEC R1
    MOV R5, 0FFFFH
    CMP R1, R5
    JNZ number_empty
    MOV R1, 9
    DEC R2
    CMP R2, R5
    JNZ number_empty
    MOV R1, 9
    MOV R2, 9
    DEC R3
    CMP R3, R5
    JNZ number_empty
    MOV R1, 0
    MOV R2, 0
    MOV R3, 0
number_empty:
    MOV  [CONTADOR_UNIDADES], R1
    MOV  [CONTADOR_DEZENAS], R2
    MOV  [CONTADOR_CENTENAS], R3
    MOV  R4, DISPLAYS                   ; endereço do periférico dos displays
    SHL  R2, 4
    OR   R1, R2
    SHL  R3, 8
    OR   R1, R3
    MOV  [R4], R1                       ; escreve unidades
    RET

; *********************************************************************
; * is_key_pressed_first_time
; *     função que deteta se uma tecla foi primida pela primeira vez
; * entrada:
; *     em R0 o código da tecla a verificar
; *     em R1 a tecla lida atualmente
; *     em R2 o endereço da variavel IS_KEY_x_DOWN correspondente
; * saida: 
; *     em R3 retorna 1 se sim, 0 nos outros casos
; *********************************************************************
is_key_pressed_first_time:
    CMP R1, R0
    JZ key_is_currently_pressed         ; SE a tecla está primida
    MOV R5, 0                           ; limpamos IS_KEY_x_DOWN e retornamos R3=0
    MOV [R2],R5
    MOV R3, 0
    RET
key_is_currently_pressed:               ; está primida, vamos ver se á a 1ª vez
    MOV R5,[R2]
    CMP R5, 0
    JZ is_key_first_time_pressed        ; SE já estava primida antes retornamos R3=0
    MOV R3, 0
    RET
is_key_first_time_pressed:
    MOV R5, 1
    MOV [R2],R5
    MOV R3, 1
    RET

; *********************************************************************
; * key_down
; *     deteta se uma tecla foi primida e retorna-a em R1
; * entrada: nada
; * saida: codigo da tecla em R1, ou R1=0 se nenhuma tecla está primida
; *********************************************************************
key_down:
; inicializações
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
    JNZ key_down_success                ; se existe tecla premida, sai do loop
    SHR R1, 1                           ; lê a linha sequinte do teclado
    CMP R1, 0                           
    JNZ key_down_1                      
    MOV [TECLA], R1                     
    RET                                 ; se nenhuma tecla premida, retorna
key_down_success:                       ; vai mostrar a linha e a coluna da tecla
    SHL  R1, 4                          ; coloca linha no nibble high
    OR   R1, R0                         ; junta coluna (nibble low)
    MOV [TECLA], R1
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
    MOV R6, [R4]                        ; obtém a altura do boneco
    ADD R4, 2                           
    MOV R5, [R4]                        ; obtém a largura do boneco
    ADD R4, 2                           ; endereço da cor do 1º pixel (2 porque a largura é uma word)
                                        
desenha_pixels_coluna:                  ; desenha os pixels do boneco a partir da tabela
    MOV R7, R5                          
    MOV R8, R2                          
desenha_pixels_linha:                   ; desenha os pixels do boneco a partir da tabela
    MOV  R3, [R4]                       ; obtém a cor do próximo pixel do boneco
    MOV  [DEFINE_LINHA], R1             ; seleciona a linha
    MOV  [DEFINE_COLUNA], R2            ; seleciona a coluna
    MOV  [DEFINE_PIXEL], R3             ; altera a cor do pixel na linha e coluna selecionadas
    ADD  R4, 2                          ; endereço da cor do próximo pixel (2 porque cada cor de pixel é uma word)
    ADD  R2, 1                          ; próxima coluna
    SUB  R7, 1                          ; menos uma coluna para tratar
    JNZ  desenha_pixels_linha           ; continua até percorrer toda a largura do objeto
                                        
    ADD  R1, 1                          ; proxima linha no ecran
                                        
    MOV  R2, R8                         
    SUB  R6, 1                          ; menos uma linha para tratar
    JNZ  desenha_pixels_coluna          ; continua até percorrer toda a largura do objeto
    RET

; *********************************************************************
; * play_sound
; *     toca um som
; * entrada: nada
; * saida: nada
; *********************************************************************
play_sound:
    MOV R0, 0
    MOV  [PLAY_MEDIA], R0               ; toca o ficheiro wav configurado
    RET

; *********************************************************************
; * delay
; *     atrasa o programa
; * entrada: nada
; * saida: nada
; *********************************************************************
delay:
    PUSH R0
    MOV R0, 0FFFFH
delay_loop:
    DEC R0
    JNZ delay_loop
    POP R0
    RET
