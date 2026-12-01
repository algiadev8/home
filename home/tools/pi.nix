{
  config,
  pkgs,
  lib,
  ...
}:

let
  cfg = config.my.tools.pi;
in
{
  options.my.tools.pi.enable = lib.mkEnableOption "Pi agent toolchain";

  config = lib.mkIf cfg.enable {
   my.tools.aqua.packages = [ "earendil-works/pi" ];
  };
}
