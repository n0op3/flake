{ inputs, ... }: {
  imports = with inputs.self.modules.generic; [
    terminal

    ./hardware-configuration.nix
    ./configuration.nix
    ./modules
    ../../modules/domains/software-dev/rust.nix
    ../../homes/rem/home.nix
    ../../modules/desktop
  ];
}
