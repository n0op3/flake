{
  inputs,
  config,
  pkgs,
  ...
}:
let
  tui-timer = pkgs.callPackage ./modules/nix/pkgs/tui-timer.nix { };
in
{
  home.stateVersion = "25.11";

  imports = [
    ./modules/domains/home.nix
    ./modules/desktop/home.nix
  ];

  manual = {
    manpages.enable = false;
    html.enable = false;
    json.enable = false;
  };

  home.packages = with pkgs; [
    droidcam
    v4l-utils
    anki
    libreoffice
    microfetch
    onefetch
    vial
    mpv
    stow
    starship
    jj-starship
    kitty
    pywal16
    pywalfox-native
    inputs.themecord.packages.${pkgs.stdenv.hostPlatform.system}.default
    bibata-cursors
    cava
    scrcpy
    satty
    eog
    libnotify
    davinci-resolve
    kdePackages.kdenlive
    networkmanager_dmenu
    cloudflared
    dragon-drop
    ffmpeg
    yt-dlp
    file-roller
    ffmpegthumbnailer
    fd
    russ
    tuxedo
    pamixer
    pulseaudio
    qalculate-gtk
    firefoxpwa
    nwg-look
    ungoogled-chromium
    aw-qt
    awatcher
    sone
    seahorse
    ydotool
    tui-timer
  ];

  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    nativeMessagingHosts = with pkgs; [
      pywalfox-native
    ];
  };

  services.activitywatch = {
    enable = true;
    watchers.awatcher.package = pkgs.awatcher;
  };

  qt = {
    enable = true;
    style.name = "kvantum";
  };

  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "kvantum";
    DOTNET_ROOT = "${pkgs.dotnet-sdk_10}/share/dotnet";
    DOTNET_ROOT_X64 = "${pkgs.dotnet-sdk_10}/share/dotnet";
  };

  programs.rofi = {
    enable = true;
    plugins = [ pkgs.rofi-emoji ];
  };

  home.file.".local/share/icons/default" = {
    source = "${pkgs.bibata-cursors}/share/icons/Bibata-Modern-Ice/";
    recursive = true;
  };
}
