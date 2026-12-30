{ inputs, ... }: {
  imports = with inputs.self.modules.generic; [
    finix-profile-laptop
    finix-keyring
    homes-rem

    ./hardware-configuration.nix
    ./configuration.nix
    ./modules
  ];
}
