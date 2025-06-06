.target "65C02"
.org $800

; Similar to 1, just uses the stack (LIFO)

PRBYTE  .equ    $FDDA
COUT    .equ    $FDED
PREAD   .equ    $FB1E
HOME    .equ    $FC58

START   JSR     HOME
GETCHR  LDX     #$00
        JSR     PREAD
        TYA
        PHA             ; PusH Accumulator onto Stack
        JSR     PRBYTE
        LDA     #$A0    ; Space
        JSR     COUT
        PLA             ; PulL Accumulator from Stack
        JSR     COUT
        LDA     #$8D    ; Return
        JSR     COUT
        JMP     GETCHR