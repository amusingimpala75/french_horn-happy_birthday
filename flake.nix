{
  description = "generic flake-parts flake with devshell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;
      perSystem =
        { pkgs, self', ... }:
        {
          packages.default = pkgs.stdenvNoCC.mkDerivation {
            name = "french_horn-happy_birthday";
            version = "0.0.1";

            src = ./music.ly;
            dontUnpack = true;

            buildPhase = ''
              export HOME=$TMPDIR
              cp $src music.ly
              lilypond music.ly
            '';

            installPhase = ''
              mv music.pdf $out
            '';

            nativeBuildInputs = [
              pkgs.lilypond
              pkgs.fontconfig
            ];

            FONTCONFIG_FILE = "${pkgs.fontconfig.out}/etc/fonts/fonts.conf";
          };

          devShells.default = pkgs.mkShell {
            inputsFrom = [ self'.packages.default ];
          };
        };
    };
}
