{ inputs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ./modules
    ../../modules/domains/software-dev/rust.nix
    inputs.self.modules.generic.finix-display-manager
    inputs.self.modules.generic.finix-hyprland
    ../../homes/n0op3/home.nix
    ../../modules/desktop
  ];
}
