{ npm-cli, writeShellApplication, nodejs_22 }:

(npm-cli.lib.mkUpdateLock { inherit writeShellApplication nodejs_22; }) {
  name = "update-rea-lock";
  overlayName = "rea";
  overlayRootEnvVar = "REA_OVERLAY_ROOT";
  packageName = "rea-agents";
}
