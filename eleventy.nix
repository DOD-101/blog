{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:
buildNpmPackage (finalAttrs: {
  pname = "elevently";
  version = "3.1.8";

  src = fetchFromGitHub {
    owner = "11ty";
    repo = "buildawesome";
    tag = "v${finalAttrs.version}";
    hash = "sha256-qNNDQEzGkeYNTG3V/unRx/rj5TywO9U5AEfTlGdcaxM=";
  };

  npmDepsHash = "sha256-Qpn+MxKXVZnxzqSQ0/iVvkoKkCrBXyJppBvByAqms4g=";

  npmPackFlags = [ "--ignore-scripts" ];

  dontNpmBuild = true;

  meta = {
    description = "A simpler site generator";
    homepage = "build.awesome.me/";
    license = lib.licenses.mit;
  };
})
