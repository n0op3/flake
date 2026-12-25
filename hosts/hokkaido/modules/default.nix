{ inputs, ... }: {
  imports = with inputs.finix.nixosModules; [
    ./cachix.nix
    ./brcmfmac-sleep-fix.nix
    pipewire
    wireplumber
    rtkit
    hyprland
    dconf
    greetd
  ];
}
