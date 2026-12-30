{ inputs, ... }: {
  imports =
    with inputs.finix.nixosModules;
    with aspects.generic;
    [
      ./brcmfmac-sleep-fix.nix
      ./keyd.nix
      rtkit
    ];
}
