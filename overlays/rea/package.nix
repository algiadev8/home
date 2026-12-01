{
  lib,
  buildNpmPackage,
  importNpmLock,
  makeWrapper,
  nodejs_22,
  npm-cli,
  packageLockFile,
}:

(npm-cli.lib.mkNpmCli {
  inherit
    lib
    buildNpmPackage
    importNpmLock
    makeWrapper
    nodejs_22
    ;
}) {
  pname = "rea-agents";
  src = ./.;
  packageName = "rea-agents";
  inherit packageLockFile;
  binName = "rea";
  binPath = "scripts/rea.mjs";
  description = "MCP server and CLI for reverse engineering binaries, applications and runtime behavior";
  homepage = "https://github.com/morluto/rea";
  license = lib.licenses.mit;
}
