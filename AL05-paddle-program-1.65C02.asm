.target "65C02"
.org $800

TEMP    .equ    $06     ; Temp variable
PREAD   .equ    $FB1E   ; Paddle Read
HOME    .equ    $FC58   ; Clear screen
COUT    .equ    $FDED   ; Write to screen

START   JSR     HOME    ; Start @ home
        LDX     #$00    ; Load 0 to X
LOOP    JSR     PREAD   ; Start w/paddle read
        STY     TEMP    ; Store Y to TEMP
        LDA     TEMP    ; Load TEMP to accumulator
        JSR     COUT    ; Write character
        JMP     LOOP    ; Infinite loop