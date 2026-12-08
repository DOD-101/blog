{
  description = "Nix flake for my blog";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      eachSystem =
        f:
        lib.foldl' lib.recursiveUpdate { } (
          map (system: lib.mapAttrs (_: value: { ${system} = value; }) (f system)) systems
        );
    in
    eachSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        eleventy = pkgs.callPackage ./eleventy.nix { };
        site = pkgs.callPackage ./site.nix { inherit eleventy; };
      in
      {
        packages = {
          inherit site eleventy;
          default = site;
        };

        devShells.default =
          let
            prettierWithJinja =
              with pkgs;
              runCommand "prettier-with-jinja"
                {
                  nativeBuildInputs = [ makeWrapper ];
                }
                ''
                  mkdir -p $out/lib/node_modules
                  cp -r ${prettier}/lib/node_modules/prettier $out/lib/node_modules/
                  cp -r ${prettier-plugin-jinja-template}/lib/node_modules/prettier-plugin-jinja-template $out/lib/node_modules/

                  makeWrapper ${lib.getExe nodejs} $out/bin/prettier \
                    --add-flags $out/lib/node_modules/prettier/bin/prettier.cjs \
                    --add-flags --plugin=$out/lib/node_modules/prettier-plugin-jinja-template/lib/index.js
                '';
          in
          pkgs.mkShell {
            packages = with pkgs; [
              nodejs
              eleventy
              prettierWithJinja
            ];
          };
      }
    );
}
