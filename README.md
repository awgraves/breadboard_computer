# Breadboard Computer
My build of [Ben Eater's 6502 Breadboard Computer Kit](https://eater.net/6502).

## Tools
- Assembler: Ben uses [VASM](https://sun.hasenbraten.de/vasm/), I'm using CA65 + LD65 (part of the [CC65 dev package](https://cc65.github.io/)).
- LSP Server: [asm-lsp](https://github.com/bergercookie/asm-lsp)
- EEPROM programmer: T48 via [minipro software](https://davidgriffith.gitlab.io/minipro/)

## Address Space
The 6502 supports a 16-bit address space (0x0000 - 0xFFFF).

This build divides that into:
- RAM (CY62256NLL) 32KB: 0x0000 - 0x3FFF (only 16k used)
  - Note: wiring address lines to mirror the ROM chip pins for easier setup even though this IC has slightly different pin orders.
  - Stack: 0x0100 - 0x01FF
- I/O Adapter (W65C22S6TPG): 0x6000 - 0x7FFF (really only 0x6000 - 0x600F is used for functionality, rest is reserved)
- ROM (AT286C256): 0x8000 - 0xFFFF (full 32k utilized)
