{
  lib,
  mkRocqDerivation,
  rocq-core,
  stdlib,
  version ? null,
}:

mkRocqDerivation {
  pname = "read-file";
  owner = "theorem-labs";
  repo = "rocq-read-file";
  inherit version;

  defaultVersion = if lib.versionAtLeast rocq-core.rocq-version "9.0" then "0.0.3" else null;
  release."0.0.3".hash = "sha256-H2a5VRzcLCijUnSXMLSnGpD0HtvMxvWzWJyVmSnFg0E=";
  releaseRev = v: "v${v}";

  useDune = true;
  nativeBuildInputs = [ rocq-core.ocamlPackages.ppx_optcomp ];
  propagatedBuildInputs = [ stdlib ];

  doCheck = true;
  checkPhase = ''
    runHook preCheck
    dune runtest -p rocq-read-file
    runHook postCheck
  '';

  meta = {
    description = "Read binary files into Rocq primitive values";
    license = lib.licenses.mit;
  };
}
