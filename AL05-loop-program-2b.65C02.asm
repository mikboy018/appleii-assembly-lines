.target "65C02"
.org $800

CTR     .equ    $06     ; Our 'counter'
HOME    .equ    $FC58   ; Clear screen
COUT    .equ    $FDED   ; Writes to screen

START   JSR     HOME    ; Start @ home
        LDA     #$FF    ; Accum = 255
        STA     CTR     ; Store in counter
LOOP    LDA     CTR     ; Load accumulator with counter
        JSR     COUT    ; Output
        DEC     CTR     ; Decrement counter
        BEQ     END     ; End program if accum == 0
        JMP     LOOP    ; Otherwise back to 'LOOP'
END     RTS             ; Return to subroutine @ end