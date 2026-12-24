{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    droidcam
    v4l-utils
    anki
    libreoffice
    vial
    libnotify
    networkmanager_dmenu
    cloudflared
    fd
    russ
    tuxedo
    pamixer
    pulseaudio
    qalculate-gtk
    firefoxpwa
    ungoogled-chromium
    aw-qt
    awatcher
    sone
    seahorse
    ydotool
  ];

  # systemd.user.targets.activitywatch = {
  #   description = "ActivityWatch server";
  #   wantedBy = [ "default.target" ];
  # };

  # systemd.user.services = {
  #   activitywatch = {
  #     description = "ActivityWatch time tracker server";
  #     bindsTo = [ "activitywatch.target" ];
  #     wantedBy = [ "activitywatch.target" ];
  #     serviceConfig = {
  #       ExecStart = "${lib.getExe' pkgs.activitywatch "aw-server"}";
  #       Restart = "on-failure";
  #       LockPersonality = true;
  #       NoNewPrivileges = true;
  #       RestrictNamespaces = true;
  #     };
  #   };
  #
  #   "activitywatch-watcher-awatcher" = {
  #     description = "ActivityWatch watcher 'awatcher'";
  #     after = [ "activitywatch.service" ];
  #     bindsTo = [ "activitywatch.target" ];
  #     wantedBy = [ "activitywatch.target" ];
  #     serviceConfig = {
  #       ExecStart = "${lib.getExe' pkgs.awatcher "awatcher"}";
  #       LockPersonality = true;
  #       NoNewPrivileges = true;
  #       RestrictNamespaces = true;
  #     };
  #   };
  # };
}
