.PHONY: clean dump map

build: build/rom.o
	ld65 build/rom.o -C linker.cfg -o build/rom.bin -m build/rom.map

build/rom.o: rom.s
	ca65 rom.s -o build/rom.o

clean:
	rm -rf build/*

dump:
	@hexdump -C build/rom.bin

map:
	@cat build/rom.map
	
flash: build/rom.bin
	@minipro -p AT28C256 -u -w build/rom.bin
