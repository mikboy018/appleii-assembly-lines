.target "65C02"
.org $800

PREAD   .equ    $FB1E   ; Paddle Read
HOME    .equ    $FC58   ; Clear screen
COUT    .equ    $FDED   ; Write to screen

START   JSR     HOME    ; Start @ home
        LDX     #$00    ; Load 0 to X
LOOP    JSR     PREAD   ; Start w/paddle read
        TYA             ; Store Y to Accumulator
        JSR     COUT    ; Write character
        JMP     LOOP    ; Infinite loop