.PHONY: build clean hexdump
build:
	python makerom.py

clean:
	rm -rf ./build/rom.bin

hexdump:
	@hexdump -C build/rom.bin
	
flash: build/rom.bin
	@minipro -p AT28C256 -u -w build/rom.bin
