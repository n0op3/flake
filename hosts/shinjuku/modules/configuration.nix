{ inputs, ... }: {
  home-manager.startAsUserService = true;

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
