{ inputs, ... }: {
  imports =
    with inputs.finix.nixosModules;
    with inputs.self.modules.generic;
    [
      ./cachix.nix
      ./brcmfmac-sleep-fix.nix
      ./keyd.nix
      finix-display-manager
      finix-hyprland
      pipewire
      wireplumber
      rtkit
      hyprland
      dconf
      greetd
    ];
}
