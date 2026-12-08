{
  stdenvNoCC,
  nodejs,
  eleventy,
}:
stdenvNoCC.mkDerivation {
  name = "site";

  src = ./.;

  buildInputs = [
    nodejs
    eleventy
  ];

  buildPhase = ''
    runHook preBuild

    eleventy

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r _site/* $out

    runHook postInstall
  '';
}
