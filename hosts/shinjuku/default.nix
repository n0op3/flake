{
  imports = [
    ./hardware
    ./configuration.nix
    ../../homes/rem/home.nix
    ./modules
    ../../modules/domains/system.nix
    ../../modules/desktop
    ../../modules/domains/home.nix
  ];

  system.stateVersion = "25.11";
}
