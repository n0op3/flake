{
  time.timeZone = "Europe/Warsaw";

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
  };

  programs.appimage = {
    enable = true;
    binfmt = true; # Allow running AppImages just by supplying their path
  };

  programs.kclock.enable = true;
  programs.kdeconnect.enable = true;

  services = {
    envfs.enable = true;
    gnome.gnome-keyring.enable = true;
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
