{
  config,
  pkgs,
  lib,
  ...
}:

let
  cfg = config.my.tools.rea;
in
{
  options.my.tools.rea = {
    enable = lib.mkEnableOption "REA reverse-engineering MCP server";

    ghidra = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Install Ghidra and a JDK for REA's native analysis provider, and export
        GHIDRA_INSTALL_DIR and JAVA_HOME. REA requires Ghidra 12.1 or newer, which
        nixpkgs-unstable provides; the stable channel is too old.
      '';
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        home.packages = [ pkgs.rea-agents ];
      }
      (lib.mkIf cfg.ghidra {
        home.packages = [
          pkgs.ghidra
        ];
        home.sessionVariables = {
          GHIDRA_INSTALL_DIR = "${pkgs.ghidra}/lib/ghidra";
          JAVA_HOME = "${pkgs.jdk25}/lib/openjdk";
        };
      })
    ]
  );
}
