{ inputs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    inputs.self.modules.generic.finix-display-manager
    ../../homes/n0op3/home.nix
  ];
}
