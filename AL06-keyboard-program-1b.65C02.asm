.target "65C02"
.org $800
; Example to read from keyboard

KYBD    .equ    $C000   ; Last key pressed, unless strobe has been hit
STROBE  .equ    $C010   ; NOTE: Reading or writing clears the strobe
COUT    .equ    $FDED   ; Write to screen
HOME    .equ    $FC58   ; Clear screen

START   JSR     HOME    ; Start @ home
LOOP    LDA     KYBD    ; Load keyboard
        CMP     #$80    ; Compare keypress
        BCC     LOOP    ; <80? Keep going
        STA     STROBE  ; Clear the register - 1a just keeps printing, this will stop that
        JSR     COUT    ; Else write character
        JMP     LOOP    ; Infinite loop