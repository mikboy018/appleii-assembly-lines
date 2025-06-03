.target "65C02"
.org $800

PTR     .equ    $06         ; Base address, will hold screen area
CHAR    .equ    $08         ; What key pressed?
KYBD    .equ    $C000       ; Keyboard address
STROBE  .equ    $C010       ; Strobe for keyboard

ENTRY   LDA     #$04        ; Sets base address to $400 (screen area)
        STA     PTR+1
        LDY     #$00
        STY     PTR
; Set PTR (6,7) to $400
READ    LDA     KYBD        ; Keyboard button pressed
        CMP     #$80        ; Keypress?
        BCC     READ        ; No, try again
        STA     STROBE      ; Clear stroke
        STA     CHAR
CLEAR   LDY     #$00
        LDA     CHAR
LOOP    STA     (PTR),Y
        INY
        BNE     LOOP
NXT     INC     PTR+1
        LDA     PTR+1
        CMP     #$08
        BCC     CLEAR
AGAIN   JMP     ENTRY