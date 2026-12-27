{ inputs, ... }: {
  programs.nh.flake = "/home/n0op3/flake";

  imports = with inputs.self.modules.nixos; [
    display-manager
    hyprland
    shell
    theming
  ];

  documentation = {
    man = {
      enable = true;
      cache.enable = true;
    };

    nixos.enable = false;
    doc.enable = false;
    info.enable = false;
  };
}
