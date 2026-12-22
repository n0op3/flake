{
  home-manager.startAsUserService = true;

  imports = [
    ../../../modules/nix
    ../../../modules/network.nix
    ../../../modules/input.nix
    ../../../modules/display-manager.nix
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
