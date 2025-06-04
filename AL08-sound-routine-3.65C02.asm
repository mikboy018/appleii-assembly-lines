.target "65C02"
.org $800

; Sound with a delay to alter the frequency

PITCH           .equ    $06
DURATION        .equ    $07
SPKR            .equ    $C030

ENTRY           LDX     DURATION
LOOP            LDY     PITCH
                LDA     SPKR
DELAY           DEY
                BNE     DELAY
DRTN            DEX
                BNE     LOOP
EXIT            RTS