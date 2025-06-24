.target "65C02"
.org $800

N1      .equ    $06
N2      .equ    $08
RSLT    .equ    $0A

START   CLC
        LDA     #$FF
        STA     N1
        LDA     #$00
        STA     N1+1
        LDA     #$FF
        STA     N2
        LDA     #$00
        STA     N2+1
        CLC
        LDA     N1
        ADC     N2
        STA     RSLT
        LDA     N1+1
        ADC     N2+1
        STA     RSLT+1
END     RTS