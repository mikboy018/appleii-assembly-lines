.target "6502"

.org $8000

    CLC
    CLD

    ADC #$01
    LDY #$01
    ADC $01,Y
    RTS
