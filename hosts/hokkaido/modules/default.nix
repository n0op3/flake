{ inputs, ... }: {
  imports = with inputs.finix.nixosModules; [
    ./brcmfmac-sleep-fix.nix
    ./keyd.nix
    rtkit
  ];
}
