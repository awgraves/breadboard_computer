PORTB = $6000
PORTA = $6001
DDRB = $6002
DDRA = $6003

EN = %10000000 ; LCD enable bit
RW = %01000000 ; LCD read/write bit
RS = %00100000 ; LCD register select bit

.segment "CODE"
reset:
    lda #%11111111 ; set all pins on PORTB as output
    sta DDRB

    lda #%11100000 ; top five pins on PORTA are output
    sta DDRA

    ; clear RS, RW, and EN bits
    lda #$0
    sta PORTA

    ; 8 bit, 2 line display, 5 x 8 font
    lda #%00111000 
    sta PORTB

    lda #EN ; toggle enable
    sta PORTA
    lda #%0
    sta PORTA

    ; clear the display
    lda #%00000001
    sta PORTB

    lda #EN ; toggle enable
    sta PORTA
    lda #%0
    sta PORTA
    
    ; go home
    lda #%00000010
    sta PORTB

    lda #EN ; toggle enable
    sta PORTA
    lda #%0
    sta PORTA

    ; Display on, cursor on, blink off
    lda #%00001110
    sta PORTB

    lda #$0 ; clear RS, RW, and EN bits
    sta PORTA

    lda #EN ; toggle enable
    sta PORTA
    lda #%0
    sta PORTA

    ; Entry mode set
    ; inc counter, no display shift
    lda #%00000110
    sta PORTB

    lda #$0 ; clear RS, RW, and EN bits
    sta PORTA

    lda #EN ; toggle enable
    sta PORTA
    lda #%0
    sta PORTA

    lda #'H'
    sta PORTB

    lda #RS
    sta PORTA

    lda #(RS | EN) ; toggle enable with register select set to data
    sta PORTA
    lda #RS
    sta PORTA

loop:
    jmp loop

.segment "RESET_VECTOR"
.word reset
.word $eaea
