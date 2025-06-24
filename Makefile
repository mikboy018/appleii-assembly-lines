# NOTE: Assumes the following aliases define in bashrc:
# alias ra='dotnet /home/$USER/Apps/retroassembler/retroassembler.dll'
# alias AppleCommander='java -jar /home/$USER/Apps/AppleCommander-linux-x86_64-1.9.0.jar'
# alias ac='java -jar /home/$USER/Apps/AppleCommander-ac-1.9.0.jar'
# alias acx='java -jar /home/$USER/Apps/AppleCommander-acx-1.9.0.jar'

RA= $(shell grep alias\ ra= ~/.bashrc | awk -F"'" '{print $$2}')
AC= $(shell grep alias\ ac= ~/.bashrc | awk -F"'" '{print $$2}')

.PHONY: all clean simpleIncrement

all: simpleIncrement chap3 chap4 chap5 chap6 chap7 chap8 chap9 chap10

chap3: AL03-test-program-1

chap4: AL04-loop-program-1

chap5: AL05-loop-program-2 AL05-loop-program-2a AL05-loop-program-2b AL05-loop-program-3 AL05-paddle-program-1

chap6: AL06-paddle-program-2a AL06-keyboard-program-1a AL06-keyboard-program-1b

chap7: AL07-data-program AL07-screen-clear-program-1a AL07-screen-clear-program-1b

chap8: AL08-sound-routine-2 AL08-sound-routine-3 AL08-sound-routine-4 AL08-sound-routine-5

chap9: AL09-byte-display-program-1 AL09-byte-display-program-2

chap10: AL10-ADC-sample-program-1 AL10-ADC-sample-program-2 AL10-ADC-sample-program-3 AL10-ADC-sample-program-4 AL10-ADC-sample-program-5a

simpleIncrement:
	$(RA) -x -C=6502 simpleIncrement.6502.asm simpleIncrement.bin
	$(AC) -pro140 simpleIncrement.po volume2
	$(AC) -p simpleIncrement.po simpleIncrement.bin bin 2048 < simpleIncrement.bin

AL03-test-program-1:
	$(RA) -x -C=6502 AL03-test-program-1.6502.asm AL03-test-program-1.bin
	$(AC) -pro140 AL03-test-program-1.po volume2
	$(AC) -p AL03-test-program-1.po AL03-test-program-1.bin bin 2048 < AL03-test-program-1.bin

AL04-loop-program-1:
	$(RA) -x -C=6502 AL04-loop-program-1.6502.asm AL04-loop-program-1.bin
	$(AC) -pro140 AL04-loop-program-1.po volume2
	$(AC) -p AL04-loop-program-1.po AL04-loop-program-1.bin bin 2048 < AL04-loop-program-1.bin

AL05-loop-program-2:
	$(RA) -x -C=6502 AL05-loop-program-2.6502.asm AL05-loop-program-2.bin
	$(AC) -pro140 AL05-loop-program-2.po volume2
	$(AC) -p AL05-loop-program-2.po AL05-loop-program-2.bin bin 2048 < AL05-loop-program-2.bin

AL05-loop-program-2a:
	$(RA) -x -C=6502 AL05-loop-program-2.6502.asm AL05-loop-program-2a.bin
	$(AC) -pro140 AL05-loop-program-2a.po volume2
	$(AC) -p AL05-loop-program-2a.po AL05-loop-program-2a.bin bin 2048 < AL05-loop-program-2a.bin

AL05-loop-program-2b:
	$(RA) -x -C=65C02 AL05-loop-program-2b.65C02.asm AL05-loop-program-2b.bin
	$(AC) -pro140 AL05-loop-program-2b.po volume2
	$(AC) -p AL05-loop-program-2b.po AL05-loop-program-2b.bin bin 2048 < AL05-loop-program-2b.bin

AL05-loop-program-3:
	$(RA) -x -C=65C02 AL05-loop-program-3.65C02.asm AL05-loop-program-3.bin
	$(AC) -pro140 AL05-loop-program-3.po volume2
	$(AC) -p AL05-loop-program-3.po AL05-loop-program-3.bin bin 2048 < AL05-loop-program-3.bin

AL05-paddle-program-1:
	$(RA) -x -C=65C02 AL05-paddle-program-1.65C02.asm AL05-paddle-program-1.bin
	$(AC) -pro140 AL05-paddle-program-1.po volume2
	$(AC) -p AL05-paddle-program-1.po AL05-paddle-program-1.bin bin 2048 < AL05-paddle-program-1.bin

AL05-paddle-program-1a:
	$(RA) -x -C=65C02 AL05-paddle-program-1a.65C02.asm AL05-paddle-program-1a.bin
	$(AC) -pro140 AL05-paddle-program-1a.po volume2
	$(AC) -p AL05-paddle-program-1a.po AL05-paddle-program-1a.bin bin 2048 < AL05-paddle-program-1a.bin

AL06-paddle-program-2a:
	$(RA) -x -C=65C02 AL06-paddle-program-2a.65C02.asm AL06-paddle-program-2a.bin
	$(AC) -pro140 AL06-paddle-program-2a.po volume2
	$(AC) -p AL06-paddle-program-2a.po AL06-paddle-program-2a.bin bin 2048 < AL06-paddle-program-2a.bin

AL06-keyboard-program-1a:
	$(RA) -x -C=65C02 AL06-keyboard-program-1a.65C02.asm AL06-keyboard-program-1a.bin
	$(AC) -pro140 AL06-keyboard-program-1a.po volume2
	$(AC) -p AL06-keyboard-program-1a.po AL06-keyboard-program-1a.bin bin 2048 < AL06-keyboard-program-1a.bin

AL06-keyboard-program-1b:
	$(RA) -x -C=65C02 AL06-keyboard-program-1b.65C02.asm AL06-keyboard-program-1b.bin
	$(AC) -pro140 AL06-keyboard-program-1b.po volume2
	$(AC) -p AL06-keyboard-program-1b.po AL06-keyboard-program-1b.bin bin 2048 < AL06-keyboard-program-1b.bin

AL07-data-program:
	$(RA) -x -C=65C02 AL07-data-program.65C02.asm AL07-data-program.bin
	$(AC) -pro140 AL07-data-program.po volume2
	$(AC) -p AL07-data-program.po AL07-data-program.bin bin 2048 < AL07-data-program.bin

AL07-screen-clear-program-1a:
	$(RA) -x -C=65C02 AL07-screen-clear-program-1a.65C02.asm AL07-screen-clear-program-1a.bin
	$(AC) -pro140 AL07-screen-clear-program-1a.po volume2
	$(AC) -p AL07-screen-clear-program-1a.po AL07-screen-clear-program-1a.bin bin 2048 < AL07-screen-clear-program-1a.bin

AL07-screen-clear-program-1b:
	$(RA) -x -C=65C02 AL07-screen-clear-program-1b.65C02.asm AL07-screen-clear-program-1b.bin
	$(AC) -pro140 AL07-screen-clear-program-1b.po volume2
	$(AC) -p AL07-screen-clear-program-1b.po AL07-screen-clear-program-1b.bin bin 2048 < AL07-screen-clear-program-1b.bin

AL08-sound-routine-2:
	$(RA) -x -C=65C02 AL08-sound-routine-2.65C02.asm AL08-sound-routine-2.bin
	$(AC) -pro140 AL08-sound-routine-2.po volume2
	$(AC) -p AL08-sound-routine-2.po AL08-sound-routine-2.bin bin 2048 < AL08-sound-routine-2.bin

AL08-sound-routine-3:
	$(RA) -x -C=65C02 AL08-sound-routine-3.65C02.asm AL08-sound-routine-3.bin
	$(AC) -pro140 AL08-sound-routine-3.po volume2
	$(AC) -p AL08-sound-routine-3.po AL08-sound-routine-3.bin bin 2048 < AL08-sound-routine-3.bin

AL08-sound-routine-4:
	$(RA) -x -C=65C02 AL08-sound-routine-4.65C02.asm AL08-sound-routine-4.bin
	$(AC) -pro140 AL08-sound-routine-4.po volume2
	$(AC) -p AL08-sound-routine-4.po AL08-sound-routine-4.bin bin 2048 < AL08-sound-routine-4.bin

AL08-sound-routine-5:
	$(RA) -x -C=65C02 AL08-sound-routine-5.65C02.asm AL08-sound-routine-5.bin
	$(AC) -pro140 AL08-sound-routine-5.po volume2
	$(AC) -p AL08-sound-routine-5.po AL08-sound-routine-5.bin bin 2048 < AL08-sound-routine-5.bin

AL09-byte-display-program-1:
	$(RA) -x -C=65C02 AL09-byte-display-program-1.65C02.asm AL09-byte-display-program-1.bin
	$(AC) -pro140 AL09-byte-display-program-1.po volume2
	$(AC) -p AL09-byte-display-program-1.po AL09-byte-display-program-1.bin bin 2048 < AL09-byte-display-program-1.bin

AL09-byte-display-program-2:
	$(RA) -x -C=65C02 AL09-byte-display-program-2.65C02.asm AL09-byte-display-program-2.bin
	$(AC) -pro140 AL09-byte-display-program-2.po volume2
	$(AC) -p AL09-byte-display-program-2.po AL09-byte-display-program-2.bin bin 2048 < AL09-byte-display-program-2.bin

AL10-ADC-sample-program-1:
	$(RA) -x -C=65C02 AL10-ADC-sample-program-1.65C02.asm AL10-ADC-sample-program-1.bin
	$(AC) -pro140 AL10-ADC-sample-program-1.po volume2
	$(AC) -p AL10-ADC-sample-program-1.po AL10-ADC-sample-program-1.bin bin 2048 < AL10-ADC-sample-program-1.bin

AL10-ADC-sample-program-2:
	$(RA) -x -C=65C02 AL10-ADC-sample-program-2.65C02.asm AL10-ADC-sample-program-2.bin
	$(AC) -pro140 AL10-ADC-sample-program-2.po volume2
	$(AC) -p AL10-ADC-sample-program-2.po AL10-ADC-sample-program-2.bin bin 2048 < AL10-ADC-sample-program-2.bin

AL10-ADC-sample-program-3:
	$(RA) -x -C=65C02 AL10-ADC-sample-program-3.65C02.asm AL10-ADC-sample-program-3.bin
	$(AC) -pro140 AL10-ADC-sample-program-3.po volume2
	$(AC) -p AL10-ADC-sample-program-3.po AL10-ADC-sample-program-3.bin bin 2048 < AL10-ADC-sample-program-3.bin

AL10-ADC-sample-program-4:
	$(RA) -x -C=65C02 AL10-ADC-sample-program-4.65C02.asm AL10-ADC-sample-program-4.bin
	$(AC) -pro140 AL10-ADC-sample-program-4.po volume2
	$(AC) -p AL10-ADC-sample-program-4.po AL10-ADC-sample-program-4.bin bin 2048 < AL10-ADC-sample-program-4.bin

AL10-ADC-sample-program-5a:
	$(RA) -x -C=65C02 AL10-ADC-sample-program-5a.65C02.asm AL10-ADC-sample-program-5a.bin
	$(AC) -pro140 AL10-ADC-sample-program-5a.po volume2
	$(AC) -p AL10-ADC-sample-program-5a.po AL10-ADC-sample-program-5a.bin bin 2048 < AL10-ADC-sample-program-5a.bin


clean:
	rm *.po *.bin