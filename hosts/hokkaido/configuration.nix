{ config, pkgs, ... }: {
  imports = [ ./hardware-configuration.nix ];

  finit.runlevel = 3;
  finit.services.nix-daemon.environment.CURL_CA_BUNDLE = config.security.pki.caBundle;
  services.nix-daemon.enable = true;
  services.nix-daemon.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  services.nix-daemon.settings.trusted-users = [
    "root"
    "@wheel"
  ];

  services.dbus.enable = true;
  services.sysklogd.enable = true;
  services.polkit.enable = true;
  services.chrony.enable = true;

  programs.sudo.enable = true;
  programs.bash.enable = true;

  # bootloader
  programs.limine.enable = true;
  programs.limine.efiSupport = true;
  programs.limine.settings.editor_enabled = true;
  programs.limine.settings.wallpaper = [ ];
  programs.limine.maxGenerations = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # root shell on the console when stage 1 fails
  boot.initrd.emergencyAccess = true;

  # low-RAM machine: one build at a time
  services.nix-daemon.settings.max-jobs = 1;
  services.nix-daemon.settings.cores = 3;

  services.mdevd.enable = true;
  services.seatd.enable = true;
  services.getty.enable = true;

  # network
  services.dhcpcd.enable = true;
  services.dhcpcd.extraArgs = [ "--noipv6rs" ];
  programs.resolvconf.enable = true;
  programs.resolvconf.settings.name_servers_append = [
    "1.1.1.1"
    "1.0.0.1"
  ];
  programs.resolvconf.settings.resolv_conf_options = [
    "timeout:2"
    "attempts:2"
  ];
  programs.resolvconf.settings.libc_restart = "true";

  services.iwd.enable = true;

  services.bluetooth.enable = true;

  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  hardware.graphics.enable = true;
  fonts.fontconfig.enable = true;
  fonts.enableDefaultPackages = true;

  # login
  programs.regreet.enable = true;
  programs.regreet.compositor.environment.XDG_DATA_DIRS = "/run/current-system/sw/share";
  programs.regreet.settings.background = {
    path = "/etc/finix/wallpaper.png";
    fit = "Cover";
  };
  programs.regreet.settings.GTK.application_prefer_dark_theme = true;
  services.greetd.settings.terminal.vt = 1;
  services.getty.ttys = [
    "tty2"
    "tty3"
    "tty4"
    "tty5"
    "tty6"
  ];

  # audio
  programs.pipewire.enable = true;
  programs.pipewire.alsa.enable = true;
  programs.wireplumber.enable = true;
  services.rtkit.enable = true;
  users.groups.audio.gid = config.ids.gids.audio;

  # desktop
  programs.mango.enable = true;

  hardware.console.keyMap = "pl2";

  users.users."n0op3" = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "video"
      "audio"
      config.services.seatd.group
    ];
  };

  # hardware
  hardware.cpu.intel.updateMicrocode = true;
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
    intel-vaapi-driver
  ];
  boot.initrd.kernelModules = [ "i915" ];

  environment.systemPackages = with pkgs; [
    neovim
    man-db
    yazi
    gnumake
    zsh
    stow
    git
    wget
    iproute2
    iputils
    pciutils
    shadow
    foot
    firefox
    (lib.hiPrio (
      writeShellScriptBin "finix-rebuild" ''
        set -e
        ${git}/bin/git -C /etc/finix add -A
        exec ${nixos-rebuild}/bin/nixos-rebuild "''${1:-switch}" --flake /etc/finix#finixos "''${@:2}"
      ''
    ))
    fastfetch
    (writeShellScriptBin "neofetch" ''
      exec ${fastfetch}/bin/fastfetch "$@"
    '')
  ];

  environment.etc."xdg/fastfetch/config.jsonc".text = builtins.toJSON {
    logo = {
      source = "nixos";
      color = {
        "1" = "31";
        "2" = "90";
        "3" = "31";
        "4" = "90";
        "5" = "31";
        "6" = "90";
      };
    };
    modules = [
      "title"
      "separator"
      "os"
      "host"
      "kernel"
      "uptime"
      "packages"
      "shell"
      "display"
      "de"
      "wm"
      "wmtheme"
      "theme"
      "icons"
      "font"
      "cursor"
      "terminal"
      "terminalfont"
      "cpu"
      "gpu"
      "memory"
      "swap"
      "disk"
      "localip"
      "battery"
      "poweradapter"
      "locale"
      "break"
      "colors"
    ];
  };

  services.openssh.enable = true;
}
