{
  lib,
  config,
  pkgs,
  ...
}:
let
  modprobe = "${pkgs.kmod}/bin/modprobe";

  brcmfmacSuspensionWrapper = pkgs.writeShellScript "brcmfmac-sleep" ''
    set -e
    case "$1" in
      suspend) state=mem ;;
      hibernate) state=disk ;;
      *) exit 1 ;;
    esac
    trap '${modprobe} brcmfmac' EXIT
    ${modprobe} -r brcmfmac_wcc brcmfmac
    for d in $(awk '/\*enabled/ {print $1}' /proc/acpi/wakeup); do
      echo "$d" | sudo tee /proc/acpi/wakeup >/dev/null
    done
    if [ "$state" = disk ]; then
      echo shutdown > /sys/power/disk
    fi
    echo "$state" > /sys/power/state
  '';

  loginctl = pkgs.writeShellScriptBin "loginctl" ''
    if [ "$#" -eq 1 ] && ([ "$1" = hibernate ] || [ "$1" = suspend ]); then
      ${config.services.elogind.package}/bin/loginctl lock-session
      sleep 1
      exec ${config.providers.privileges.command} ${brcmfmacSuspensionWrapper} "$1"
    fi
    exec ${config.services.elogind.package}/bin/loginctl "$@"
  '';
in
{
  environment.systemPackages = [ (lib.hiPrio loginctl) ];

  providers.privileges.rules =
    map
      (arg: {
        command = "${brcmfmacSuspensionWrapper}";
        args = [ arg ];
        users = [ "n0op3" ];
        requirePassword = false;
      })
      [
        "suspend"
        "hibernate"
      ];
}
