.target "65C02"
.org $800
; Uses BCC (Branch if register < val), and BCS (Branch if register >= val) to only print ASCII alphabet
PREAD       .equ    $FB1E   ; Paddle read
HOME        .equ    $FC58   ; Clear screen
COUT        .equ    $FDED   ; Write to screen

START       JSR     HOME    ; Start @ home
            LDX     #$00    ; Zero-out X-register (To read paddle 0)
LOOP        JSR     PREAD   ; Start w/Paddle read
            TYA             ; Transfer paddle read to accumulator
            CMP     #$C1    ; CMP to ASCII for "A"
            BCC     LOOP    ; Try again if less than
            CMP     #$DB    ; CMP to ASCII for "[" ("Z"+1)
            BCS     LOOP    ; Try again if greater than
            JSR     COUT    ; Write to screen
            JMP     LOOP    ; Infinite Loop