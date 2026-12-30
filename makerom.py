code = bytearray([
                  0xa9, 0xff,        # lda #$FF
                  0x8d, 0x02, 0x60,  # sta $6002
                                     # all pins in data register B are set to outputs
                                     # 
                  0xa9, 0x55,         # lda #$55
                  0x8d, 0x00, 0x60,   # sta $6000
                                     # output vals are every other bit set (for leds)
                                     # 
                  0x4c, 0x05, 0x80,   # jmp $8005
                 ])

rom = code + bytearray([0xea] * (0x8000 - len(code))) # rom has 0x8000 bytes


# reset vector lives at 0xfffc + 0xfffd
# but using address bit 15 as chip enable
# so address 0x8000 on address bus becomes 0x0000 in the ROM
rom[0x7ffc] = 0x00
rom[0x7ffd] = 0x80

with open("build/rom.bin", "wb") as out_file:
    out_file.write(rom)
