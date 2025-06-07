.target "65C02"
.org $800

; Index value is passed to $08, that is used as an offset via x-register

N1      .equ    $06
INDX    .equ    $08
RSLT    .equ    $0A
TBL     .equ    $800

START   LDA     N1
        LDX     INDX
        CLC             ; Clear carry flag
        ADC     TBL,X
        STA     RSLT    ; Result
END     RTS