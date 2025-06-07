.target "65C02"
.org $800

; Low and high order bytes for $800 are put in a pair of pointer bytes, and the offset is in y register

N1      .equ    $06
INDX    .equ    $08
RSLT    .equ    $0A
PTR     .equ    $1E

START   LDA     #$00
        STA     PTR
        LDA     #$03
        STA     PTR+1
        LDA     N1
        LDY     INDX
        CLC             ; Clear carry flag
        ADC     (PTR),Y
        STA     RSLT    ; Result
END     RTS