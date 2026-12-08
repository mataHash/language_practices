{
  description = "vue trial";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/26.05";
  };

  outputs = {nixpkgs, ...}: let
    inherit (nixpkgs) lib;
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    forAllSystems = f: lib.genAttrs supportedSystems (system: f system);
  in {
    devShells = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
        packages = with pkgs; [
          vtsls
          biome
          vue-language-server
          nodejs
          bun
          figlet
        ];
        shellHook = ''

          export VUE_TS_PLUGIN="${pkgs.vue-language-server}/lib/language-tools/packages/language-server"
          figlet "vue trial ready"
        '';
      };
    });
  };
}
