{
  lib,
  inputs,
  pkgs,
  ...
}:
let
  wlrRemote = pkgs.xdg-desktop-portal-wlr.overrideAttrs (old: {
    src = pkgs.fetchFromGitHub {
      owner = "David96";
      repo = "xdg-desktop-portal-wlr";
      rev = "remotedesktop";
      hash = "sha256-BuigVzpH/zb4cdfJE1m46BGchWWui626zzFUbZLILOg=";
    };
    buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.libxkbcommon ];
    mesonFlags = (old.mesonFlags or [ ]) ++ [ "-Dwerror=false" ];
    postInstall = (old.postInstall or "") + ''
      f=$out/share/xdg-desktop-portal/portals/wlr.portal
      grep -q RemoteDesktop "$f" || \
        sed -i 's/^Interfaces=.*/&org.freedesktop.impl.portal.RemoteDesktop;/' "$f"
    '';
  });
in

{
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  xdg.portal = {
    enable = true;
    config.common.default = "*";
    extraPortals = [ wlrRemote ];
    config.hyprland = {
      default = [
        "hyprland"
        "gtk"
      ];
      "org.freedesktop.impl.portal.RemoteDesktop" = [ "wlr" ];
    };
  };

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  services.pipewire = {
    enable = true;
    extraConfig.pipewire-pulse = {
      "51-block-vesktop-source" = {
        "pulse.rules" = [
          {
            matches = [
              {
                "application.process.binary" = "electron";
                "application.name" = "vesktop";
              }
            ];
            actions.quirks = [ "block-source-volume" ];
          }
        ];
      };
      "52-block-element-source" = {
        "pulse.rules" = [
          {
            matches = [
              {
                "application.process.binary" = "electron";
                "application.name" = "Element";
              }
            ];
            actions.quirks = [ "block-source-volume" ];
          }
        ];
      };
    };
  };

  environment.sessionVariables = {
    XDG_DATA_DIRS = [
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
      "/run/current-system/sw/share"
      "/var/lib/flatpak/exports/share"
      "$HOME/.local/share/flatpak/exports/share"
    ];
    QML2_IMPORT_PATH = [
      "${pkgs.kdePackages.qt5compat}/lib/qt-6/qml"
    ];
  };

  environment.systemPackages = with pkgs; [
    # Theming utils and libs
    sassc
    gnome-themes-extra
    glib
    gsettings-desktop-schemas
    xsettingsd
    libsForQt5.qt5ct
    qt6Packages.qt6ct
    kdePackages.qt5compat

    # Themes
    adw-gtk3
    qogir-icon-theme
    whitesur-icon-theme
    tela-icon-theme
    adwaita-icon-theme
    hicolor-icon-theme

    nautilus
    kdePackages.plasma-workspace # for wine tray icons
  ];

  programs.xfconf.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;

  fonts = {
    fontDir.enable = true;
    fontconfig = {
      enable = true;
      defaultFonts = rec {
        monospace = [
          "JetBrainsMono"
          "Noto Sans Mono"
        ];
        serif = monospace;
        sansSerif = monospace;
      };
      antialias = true;
      hinting.enable = true;
      hinting.style = "slight";
    };
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      fira-code
    ];
  };
}
