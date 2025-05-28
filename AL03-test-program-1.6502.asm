.target "6502"
.org $300

HOME .equ $FC58

START JSR HOME ; CLEAR SCREEN

    LDA #$C1 ;  'A'
    STA $700 ;  'Screen memory'
    LDA #$D0 ;  'P'
    STA $701 ;
    STA $702 ;
    LDA #$CC ;  'L'
    STA $703 ;  
    LDA #$C5 ;  'E'
    STA $704 ;
END RTS
    