{ inputs, ... }: {
  imports = with inputs.self.modules.nixos; [
    activity-watch
    ./boot.nix
    ./nix
    ./system-packages.nix
    ./firewall.nix
    ./network.nix
  ];
}
