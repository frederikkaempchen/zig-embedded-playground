{
  description = "embedded zig on stm32f411ceub";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        zig

        gcc-arm-embedded
        gdb

        picocom

        git
        python3

        # Binary utilities
        binutils
        llvm
      ];

      shellHook = ''
        echo "Embedded ARM development shell"
        echo "  zig  : $(zig version)"
        echo "  gdb  : $(gdb --version | head -1)"
        echo "  arm-gdb: $(arm-none-eabi-gdb --version | head -1)"
      '';
     };
  };
}
