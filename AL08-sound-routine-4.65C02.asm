.target "65C02"
.org $800

; Sound with a delay to alter the frequency, keyboard input
; CTRL+SHIFT+@ to exit
KYBD    .equ    $C000
STROBE  .equ    $C010
SPKR    .equ    $C030

ENTRY   LDA     KYBD
        STA     STROBE
        CMP     #$80
        BEQ     EXIT
        TAY
LOOP    LDA     SPKR
DELAY   DEY
        BNE     DELAY
        JMP     ENTRY
EXIT    RTS