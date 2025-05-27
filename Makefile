# NOTE: Assumes the following aliases define in bashrc:
# alias ra='dotnet /home/$USER/Apps/retroassembler/retroassembler.dll'
# alias AppleCommander='java -jar /home/$USER/Apps/AppleCommander-linux-x86_64-1.9.0.jar'
# alias ac='java -jar /home/$USER/Apps/AppleCommander-ac-1.9.0.jar'
# alias acx='java -jar /home/$USER/Apps/AppleCommander-acx-1.9.0.jar'

RA= $(shell grep alias\ ra= ~/.bashrc | awk -F"'" '{print $$2}')
AC = $(shell grep alias\ ac= ~/.bashrc | awk -F"'" '{print $$2}')

.PHONY: all clean simpleIncrement

all: clean simpleIncrement

simpleIncrement:
	$(RA) -x -C=6502 simpleIncrement.6502.asm simpleIncrement.bin
	$(AC) -pro140 simpleIncrement.po volume2
	$(AC) -p simpleIncrement.po simpleIncrement.bin bin 2048 < simpleIncrement.bin


clean:
	rm simpleIncrement.po simpleIncrement.bin