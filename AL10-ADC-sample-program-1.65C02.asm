.target "65C02"
.org $800

N1      .equ    $06
N2      .equ    $08
RSLT    .equ    $0A

START   LDA     N1
        CLC             ; Clear carry flag
        ADC     N2
        STA     RSLT    ; Result
END     RTS