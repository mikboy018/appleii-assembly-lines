.target "65C02"
.org $800

; Sound with a delay to alter the frequency, paddle input

PDL     .equ    $FB1E
SPKR    .equ    $C030

ENTRY   LDX     #$00
        JSR     PDL
        LDA     SPKR    ; Not actually reading from paddle as that returns y, instead relying on runtime
        LDX     #$01
        JSR     PDL
        LDA     SPKR
        JMP     ENTRY   ; Infinite loop