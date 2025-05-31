.target "65C02"
.org $800
; Reverse of 2b, puts characters on screen in alphabetical order
CTR     .equ    $06     ; Our 'counter'
HOME    .equ    $FC58   ; Clear screen
COUT    .equ    $FDED   ; Writes to screen

START   JSR     HOME    ; Start @ home
        LDA     #$00    ; Accum = 0
        STA     CTR     ; Store in counter
LOOP    LDA     CTR     ; Load accumulator with counter
        JSR     COUT    ; Output
        INC     CTR     ; Increment counter
        BEQ     END     ; Equal to 0? End (note this will wrap-around)
        JMP     LOOP    ; Otherwise back to 'LOOP'
END     RTS             ; Return to subroutine