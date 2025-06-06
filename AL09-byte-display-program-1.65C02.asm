.target "65C02"
.org $800

CHR     .equ    $06     ; Takes a value from $00 to $FF from paddle 0, storing it in $06
PRBYTE  .equ    $FDDA   ; JSR to this will scramble the accumulator, so its nice to have the value elsewhere
COUT    .equ    $FDED
PREAD   .equ    $FB1E
HOME    .equ    $FC58

START   JSR     HOME
GETCHR  LDX     #$00
        JSR     PREAD
        STY     CHR     ; Load Char to Y register
        TYA             ; Transfer Y (CHR) to Accum
        JSR     PRBYTE  ; 
        LDA     #$A0    ; Space
        JSR     COUT    
        LDA     CHR     
        JSR     COUT
        LDA     #$8D    ; Return
        JSR     COUT
        JMP     GETCHR