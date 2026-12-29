{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{

  # https://devenv.sh/packages/
  packages = [
    pkgs.gnumake
    pkgs.asm-lsp
    pkgs.cc65 # includes ca65 (assembler) and ld65 (linker)
    pkgs.minipro # for EEPROM programmer
  ];

  languages.python.enable = true;

}
