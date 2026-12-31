.PHONY: clean dump map

build: build/main.o
	ld65 $^ -C src/linker.cfg -o build/rom.bin -m build/rom.map

build/%.o: src/%.s
	ca65 $< -o $@

clean:
	rm -rf build/*

dump:
	@hexdump -C build/rom.bin

map:
	@cat build/rom.map
	
flash: build/rom.bin
	@minipro -p AT28C256 -u -w build/rom.bin
