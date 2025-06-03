.target "65C02"
.org $800

PTR     .equ    $06         ; Base address, will hold screen area

ENTRY   LDA     #$04        ; Sets base address to $400 (screen area)
        STA     PTR+1
        LDY     #$00
        STY     PTR
; Set PTR (6,7) to $400
START   LDA     #$A0        ; ASCII ' '
LOOP    STA     (PTR),Y
        INY
        BNE     LOOP
NXT     INC     PTR+1
        LDA     PTR+1
        CMP     #$08
        BCC     START
EXIT    RTS