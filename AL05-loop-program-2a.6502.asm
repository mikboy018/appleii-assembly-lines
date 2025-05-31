.target "6502"
.org $800
; Reverse branch example
HOME .equ $FC58
START JSR HOME
    JMP SETX
END RTS
SETX LDS #$FF
LOOP STX $700
    DEX
    BEQ END
    JMP loop
