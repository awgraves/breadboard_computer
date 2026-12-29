rom = bytearray([0xea] * 0x8000) # rom has 0x8000 bytes

# reset vector lives at 0xfffc + 0xfffd
# but using address bit 15 as chip enable
# so address 0x8000 on address bus becomes 0x0000 in the ROM
rom[0x7ffc] = 0x00
rom[0x7ffd] = 0x80

with open("build/rom.bin", "wb") as out_file:
    out_file.write(rom)
