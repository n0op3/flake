{ inputs, ... }: {
  programs.nh.flake = "/home/n0op3/flake";

  imports = [
    inputs.self.modules.nixos.display-manager
    inputs.self.modules.nixos.hyprland
    inputs.self.modules.nixos.shell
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
