{ inputs, ... }: {
  imports = with inputs.self.modules.generic; [
    terminal

    ./hardware-configuration.nix
    ./configuration.nix
    ./modules
    ../../modules/domains/software-dev/rust.nix
    ../../homes/n0op3/home.nix
    ../../modules/desktop
  ];
}
