# Apple II Programming Examples
## Assembly

All examples use [Retro Assembler](https://enginedesigns.net/retroassembler/) for assembly and [Apple Commander](https://applecommander.github.io/) for adding the binary data to a disk image for use with [AppleIIJS](https://www.scullinsteel.com/apple2/) or [AppleIIJSe](https://www.scullinsteel.com/apple//e) or [Apple2ts](https://apple2ts.com/)

The [Makefile](Makefile) assumes Retro Assembler is setup in linux (including dotnet 6.0), per the [instructions](https://enginedesigns.net/post/2021/01/how_to_install_dotnet_on_linux_and_macos/), as well as AppleCommander, with `ac` and `acx`. The call to Retro Assembler & Apple Commander should be aliased as referenced in the Makefile.

It is also recommended to use the [VSCode Extension for Retro Assembler](https://marketplace.visualstudio.com/items?itemName=EngineDesigns.retroassembler).

### Examples

To Build:
```
make clean; make -j
```

#### Starters
[simple increment](simpleIncrement.6502.asm) - A simple get-started, showing the makefile is fully working

[AL03-test-program-1](AL03-test-program-1.6502.asm) - Example from [Assembly Lines: The Complete Book](https://archive.org/details/AssemblyLinesCompleteWagner) giving a 'Hello World'-like example.

#### Loops
[AL04-loop-program-1](AL04-loop-program-1.6502.asm) - Example from [Assembly Lines: The Complete Book](https://archive.org/details/AssemblyLinesCompleteWagner) demonstrating a loop in assembly using BNE.

[AL05-loop-program-2](AL05-loop-program-2.6502.asm) - Example from [Assembly Lines: The Complete Book](https://archive.org/details/AssemblyLinesCompleteWagner) demonstrating a loop in assembly using BEQ.

### Useful Links

[6502 Op Codes](http://www.6502.org/tutorials/6502opcodes.html)

[Retro Assembler Documentation](https://enginedesigns.net/download/retroassembler.html)

## BASIC
Coming soon