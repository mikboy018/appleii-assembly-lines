# NOTE: Assumes the following aliases define in bashrc:
# alias ra='dotnet /home/$USER/Apps/retroassembler/retroassembler.dll'
# alias AppleCommander='java -jar /home/$USER/Apps/AppleCommander-linux-x86_64-1.9.0.jar'
# alias ac='java -jar /home/$USER/Apps/AppleCommander-ac-1.9.0.jar'
# alias acx='java -jar /home/$USER/Apps/AppleCommander-acx-1.9.0.jar'

RA= $(shell grep alias\ ra= ~/.bashrc | awk -F"'" '{print $$2}')
AC= $(shell grep alias\ ac= ~/.bashrc | awk -F"'" '{print $$2}')

.PHONY: all clean simpleIncrement

all: simpleIncrement AL03-test-program-1 AL04-loop-program-1 AL05-loop-program-2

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

clean:
	rm *.po *.bin