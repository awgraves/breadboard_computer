.PHONY: build hexdump
build:
	python makerom.py

hexdump:
	@hexdump -C build/rom.bin
	
flash: build/rom.bin
	@minipro -p AT28C256 -u -w build/rom.bin
