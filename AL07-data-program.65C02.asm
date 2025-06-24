.target "65C02"
.org $800

COUT    .equ    $FDED   ; Write to CLI

START   LDX     #$00    ; Start by zeroing x register
LOOP    LDA     DATA,X  ; Indexed Address Mode
        JSR     COUT
        INX
        CPX     #$05    ; Compare X
        BCC     LOOP    ; Branch on carry clear
        ;LDA     #$BD - prints an '='
        ;JSR     COUT
EXIT    RTS

DATA    .byte   $C1,$D0,$D0,$CC,$C5
