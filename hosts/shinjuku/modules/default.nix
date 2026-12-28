{ inputs, ... }: {
  imports =
    with inputs.self.modules;
    with generic;
    with nixos;
    [
      display-manager
      hyprland
      shell
      theming
      terminal

      ./boot.nix
      ./nix
      ./system-packages.nix
      ./firewall.nix
      ./network.nix
    ];
}
