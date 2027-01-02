let
  xdg-data-dirs = { pkgs, ... }: [
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    "/run/current-system/sw/share"
    "/var/lib/flatpak/exports/share"
    "$HOME/.local/share/flatpak/exports/share"
  ];
  wlrRemote =
    { pkgs, ... }:
    pkgs.xdg-desktop-portal-wlr.overrideAttrs (old: {
      src = pkgs.fetchFromGitHub {
        owner = "David96";
        repo = "xdg-desktop-portal-wlr";
        rev = "remotedesktop";
        hash = "sha256-zavGZiQV5ntLNXwaYR0m4U7Rz58TNeGDjU9eYzmZ3DE=";
      };
      buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.libxkbcommon ];
      mesonFlags = (old.mesonFlags or [ ]) ++ [ "-Dwerror=false" ];
      postInstall = (old.postInstall or "") + ''
        f=$out/share/xdg-desktop-portal/portals/wlr.portal
        grep -q RemoteDesktop "$f" || \
          sed -i 's/^Interfaces=.*/&org.freedesktop.impl.portal.RemoteDesktop;/' "$f"
      '';
    });
  hyprland-common = { inputs, pkgs, ... }: {
    programs.hyprland = {
      enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    };

    programs.dconf.enable = true;

    # use the
    # "${inputs.plugin.packages.${pkgs.stdenv.hostPlatform.system}.plugin}/lib/libplugin.so"
    # syntax here
    hjem.users.rem.xdg.config.files."hypr/nix-plugins.lua".text = ''
      return {
      }
    '';

    hjem.users.rem.xdg.data.files."hyprland/stubs".source = "${
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland
    }/share/hypr/stubs";

    xdg.portal.enable = true;

    environment.pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
      "/share/icons"
    ];

    environment.variables = {
      QML2_IMPORT_PATH = [
        "${pkgs.kdePackages.qt5compat}/lib/qt-6/qml"
      ];
    };

    environment.systemPackages = with pkgs; [
      # Hyprland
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

    fonts = {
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
        noto-fonts-cjk-sans
      ];
    };
  };
in
{
  aspects = {
    nixos.features.hyprland = { inputs, pkgs, ... }: {
      imports = [ hyprland-common ];

      programs.hyprland.portalPackage =
        inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;

      systemd.user.services.hyprpolkitagent = {
        description = "Hyprland PolicyKit Agent";
        partOf = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        wantedBy = [ "graphical-session.target" ];
        serviceConfig.ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      };

      environment.sessionVariables.XDG_DATA_DIRS = xdg-data-dirs pkgs;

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

      programs.xfconf.enable = true;
      services.gvfs.enable = true;
      services.tumbler.enable = true;

      xdg.portal = {
        config.common.default = "*";
        extraPortals = [ (wlrRemote pkgs) ];
        config.hyprland = {
          default = [
            "hyprland"
            "gtk"
          ];
          "org.freedesktop.impl.portal.RemoteDesktop" = [ "wlr" ];
        };
      };
    };
    finix.features.hyprland = { inputs, pkgs, ... }: {
      imports = with inputs.finix.nixosModules; [
        hyprland-common
        hyprland
        dconf
      ];
      environment.variables.XDG_DATA_DIRS = xdg-data-dirs pkgs;
    };
  };
}
