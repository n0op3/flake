{
  time.timeZone = "Europe/Warsaw";

  documentation = {
    dev.enable = true;

    nixos.enable = false;
    doc.enable = false;
    info.enable = false;

    man = {
      enable = true;
      cache = {
        enable = true;
        generateAtRuntime = true;
      };
    };
  };

  programs.appimage = {
    enable = true;
    binfmt = true; # Allow running AppImages just by supplying their path
  };

  programs.kclock.enable = true;
  programs.kdeconnect.enable = true;

  services = {
    envfs.enable = true;
    flatpak.enable = true;
    printing.enable = true;

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandlePowerKey = "suspend";
    };

    udisks2 = {
      enable = true;
      mountOnMedia = true;
    };

    earlyoom = {
      enable = true;
      enableNotifications = true;
    };

    openssh = {
      enable = true;
      ports = [ 2248 ];
      openFirewall = true;
      settings.PasswordAuthentication = false;
    };

    locate = {
      enable = true;
      interval = "never";
    };
  };
}
