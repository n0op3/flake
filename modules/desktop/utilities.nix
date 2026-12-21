{ pkgs, ... }:
{
  home.packages = with pkgs; [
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

  services.activitywatch = {
    enable = true;
    watchers.awatcher.package = pkgs.awatcher;
  };
}
