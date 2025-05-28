.target "6502"
.org $800 ; Vs AL04, this has to be set to $800 - not sure why that breaks here, yet

HOME .equ $FC58
START JSR HOME
    LDX #$FF ; Load X-Register at $700
LOOP STX $700 ; Store X-Register at $700
    DEX     ; Decrement the X-Register
    BEQ END ; Break if Equal to 'END'
    JMP LOOP ; If not breaking, continue the loop
END RTS