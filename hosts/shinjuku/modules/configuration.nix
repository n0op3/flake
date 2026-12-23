{ inputs, ... }: {
  home-manager.startAsUserService = true;

  # NixOS only, TODO: make it properly dendritic
  programs.nh.flake = "/home/n0op3/flake";

  imports = [
    inputs.self.modules.nixos.display-manager
    ../../../modules/nix
    ../../../modules/network.nix
    ../../../modules/shell.nix
    ../../../modules/virtualization.nix
    ../../../modules/domains/system.nix
    ../../../modules/desktop/system.nix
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
