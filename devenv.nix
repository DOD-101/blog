{ pkgs, lib, ... }:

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
{
  languages.javascript = {
    enable = true;
    package = pkgs.nodejs;
    npm.enable = true;
    npm.install.enable = true;
  };

  packages = [ prettierWithJinja ];

  scripts.dev.exec = "npx eleventy --serve";
}
