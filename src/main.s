PORTB = $6000
PORTA = $6001
DDRB = $6002
DDRA = $6003

EN = %10000000 ; LCD enable bit
RW = %01000000 ; LCD read/write bit
RS = %00100000 ; LCD register select bit

.segment "CODE"
reset:
    ; initi stack pointer to highest val
    ldx #$FF
    txs
    
    lda #%11111111 ; set all pins on PORTB as output
    sta DDRB

    lda #%11100000 ; top five pins on PORTA are output
    sta DDRA

    ; clear RS, RW, and EN bits
    lda #$0
    sta PORTA

    ; 8 bit, 2 line display, 5 x 8 font
    lda #%00111000
    jsr lcd_cmd_send

    ; clear the display
    lda #%00000001
    jsr lcd_cmd_send
    
    ; go home
    lda #%00000010
    jsr lcd_cmd_send

    ; Display on, cursor on, blink off
    lda #%00001110
    jsr lcd_cmd_send

    ; Entry mode set
    ; inc counter, no display shift
    lda #%00000110
    jsr lcd_cmd_send

    lda #'H'
    jsr lcd_char_send
    lda #'e'
    jsr lcd_char_send
    lda #'l'
    jsr lcd_char_send
    lda #'l'
    jsr lcd_char_send
    lda #'o'
    jsr lcd_char_send
    lda #','
    jsr lcd_char_send
    lda #' '
    jsr lcd_char_send
    lda #'w'
    jsr lcd_char_send
    lda #'o'
    jsr lcd_char_send
    lda #'r'
    jsr lcd_char_send
    lda #'l'
    jsr lcd_char_send
    lda #'d'
    jsr lcd_char_send
    lda #'!'
    jsr lcd_char_send

loop:
    jmp loop

lcd_wait:
    pha ; save the current a register to stack
    lda #%00000000 ; set all portb to inputs
    sta DDRB
    
lcd_busy_flag_read:
    lda #RW ; set LCD to read
    sta PORTA
    lda #(RW | EN) ; activate the status read command
    sta PORTA

    lda PORTB ; read the lcd data

    and #%10000000 ; isolate the BF bit
    bne lcd_busy_flag_read ; after subtraction, if not zero, wait again

    lda #%11111111 ; set all portb back to outputs
    sta DDRB

    lda #$0
    sta PORTA ; clear RS, RW, and EN bits

    pla ; restore a reg from stack
    rts

lcd_cmd_send:
    jsr lcd_wait
    
    sta PORTB; place the val on data lines

    lda #$0 ; clear RS, RW, and EN bits
    sta PORTA
    lda #EN ; toggle enable
    sta PORTA
    lda #%0
    sta PORTA
    rts

lcd_char_send:
    jsr lcd_wait
    
    sta PORTB ; place the val on data lines

    lda #RS ; set register to data
    sta PORTA
    lda #(RS | EN) ; toggle enable with register select set to data
    sta PORTA
    lda #RS ; toggle off enable while maintaining register select set to data
    sta PORTA
    rts

.segment "RESET_VECTOR"
.word reset
.word $eaea
