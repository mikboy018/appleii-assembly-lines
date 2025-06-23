.target "65C02"
.org $800

N1      .equ    $06
N2      .equ    $08
RSLT    .equ    $0A
COUT    .equ    $FDED   ; Write to CLI

START   CLC
        LDA     #$03     ; Simple test
        STA     N1
        LDA     #$02
        STA     N2        
        LDA     N1
        CLC             ; Clear carry flag
        ADC     N2
        ADC     #$B0    ; Add 48+64+64 ($30+$40+$40) to display a number
        STA     RSLT    ; Result
        JSR     COUT    ; Added to display the result
END     RTS