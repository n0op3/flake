{
  imports = [
    ./hardware
    ./configuration.nix
    ../../homes/n0op3/home.nix

    ./modules
    ../../modules/domains/system.nix
    ../../modules/desktop/home.nix
    ../../modules/domains/home.nix
  ];

  system.stateVersion = "25.11";
}
