{ pkgs, ... }: {

  # low-RAM machine: one build at a time
  services.nix-daemon.settings.max-jobs = 1;
  services.nix-daemon.settings.cores = 3;

  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  hardware.graphics.enable = true;

  hardware.console.keyMap = "pl2";

  # hardware
  hardware.cpu.intel.updateMicrocode = true;
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
    intel-vaapi-driver
  ];
  boot.initrd.kernelModules = [ "i915" ];

  environment.etc."zshenv".text = ''
    if [ -z "$__ETC_PROFILE_SOURCED" ]; then
        export __ETC_PROFILE_SOURCED=1
        emulate sh -c '. /etc/profile'
    fi
  '';

  environment.systemPackages = with pkgs; [
    neovim
    yazi
    gnumake
    zsh
    stow
    git
    btop
    wget
    iproute2
    iputils
    pciutils
    shadow
  ];

  services.openssh.enable = true;
}
