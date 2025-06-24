.target "65C02"
.org $800

N1      .equ    $06
;N2      .equ    $08
RSLT    .equ    $0A
COUT    .equ    $FDED   ; Write to CLI

START   CLC
        LDA     #$01
        STA     N1
        LDA     N1
        CLC             ; Clear carry flag
        ADC     #$08
        ADC     #$B0
        STA     RSLT    ; Result
        JSR     COUT    
END     RTS