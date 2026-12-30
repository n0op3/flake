{ aspects, ... }: {
  imports = with aspects.generic; [
    finix.profiles.laptop
    finix-keyring
    users.rem

    ./hardware-configuration.nix
    ./configuration.nix
    ./modules
  ];
}
