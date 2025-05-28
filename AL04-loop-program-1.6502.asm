.target "6502"
.org $800 ; This worked at $300, although my disk starts at $300 - apple commander thing?

HOME .equ $FC58
START JSR HOME  ; CLEAR SCREEN
    LDX #$FF    ; Load X-Register with starting value
LOOP STX $700   ; Store X-Register at $700
    ;JSR $FBDD   ; Make a beep -- Comment out to be less annoying, remove comment to show loop works!
    DEX         ; Decrement X-Register
    BNE LOOP    ; Branch Not Equal, executed when register loaded with non-zero
END RTS