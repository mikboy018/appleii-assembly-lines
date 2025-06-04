.target "65C02"
.org $800

; Sound with a delay to alter the frequency

PITCH   .equ    $06     ; Pitch
SPKR    .equ    $C030   ; Speaker

ENTRY   LDY     PITCH   ; Load pitch into the Y-register
        LDA     SPKR    ; Load spkr into the accumulator
LOOP    DEY             ; Decrement Y (delay)
        BNE     LOOP
        JMP     ENTRY   ; Inf loop