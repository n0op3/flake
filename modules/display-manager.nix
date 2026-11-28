{ inputs, pkgs, ... }: {
  services.displayManager.sddm = {
    enable = true;
    theme = "pixie";
    wayland.enable = true;

    package = pkgs.kdePackages.sddm;

    extraPackages = with pkgs; [
      kdePackages.qtsvg
      kdePackages.qtdeclarative
      kdePackages.qt5compat
    ];
  };

  environment.systemPackages = [
    (inputs.pixie-sddm.packages.${pkgs.stdenv.hostPlatform.system}.pixie-sddm.override {
      fontFamily = "JetBrains Mono";
      use24Hourclock = true;
      background = builtins.path {
        path = ../assets/sddm-background.png;
        name = "sddm-background.png";
      };
      avatar = ../assets/sddm-avatar.png;
    })
  ];
}
