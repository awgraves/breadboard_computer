.segment "CODE"
start:
    lda #$FF
    sta $6002 ; set port B pins as output

loop:
    lda #$0F
    sta $6000 ; output every other pin active

    jmp loop

.segment "RESET_VECTOR"
.word start
.byte $ea, $ea
