{ inputs, pkgs, ... }:
{
  hjem.users.n0op3.xdg.config.files."hypr/nix-plugins.lua".text = ''
    return {
      "${inputs.gloview.packages.${pkgs.stdenv.hostPlatform.system}.gloview}/lib/libgloview.so",
    }
  '';

  hjem.users.n0op3.xdg.data.files."hyprland/stubs".source = "${
    inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland
  }/share/hypr/stubs";

  systemd.user.services.hyprpolkitagent = {
    description = "Hyprland PolicyKit Agent";
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];
    serviceConfig.ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
  };

  environment.systemPackages = with pkgs; [
    hyprlock
    hypridle
    hyprshutdown
    hyprpicker
    hyprsunset
    inputs.hyprquickframe.packages.${pkgs.stdenv.hostPlatform.system}.default
    quickshell
    waybar
    brightnessctl
    playerctl
    wl-clipboard
    clipse
    unipicker
    pwvucontrol
    qpwgraph
    awww
    swaynotificationcenter
  ];
}
