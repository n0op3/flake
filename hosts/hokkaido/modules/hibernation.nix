{
  lib,
  config,
  pkgs,
  ...
}:
let
  modprobe = "${pkgs.kmod}/bin/modprobe";

  hibernateRoot = pkgs.writeShellScript "hibernate-root" ''
    set -e
    trap '${modprobe} brcmfmac' EXIT
    ${modprobe} -r brcmfmac_wcc brcmfmac
    echo shutdown > /sys/power/disk
    echo disk > /sys/power/state
  '';

  loginctl = pkgs.writeShellScriptBin "loginctl" ''
    if [ "$#" -eq 1 ] && [ "$1" = hibernate ]; then
      exec ${config.providers.privileges.command} ${hibernateRoot}
    fi
    exec ${config.services.elogind.package}/bin/loginctl "$@"
  '';
in
{
  environment.systemPackages = [ (lib.hiPrio loginctl) ];

  providers.privileges.rules = [
    {
      command = "${hibernateRoot}";
      users = [ "n0op3" ];
      requirePassword = false;
    }
  ];
}
