{ aspects, ... }: {
  imports =
    with aspects.generic;
    with aspects.finix;
    with features;
    [
      profiles.laptop
      keyring
      users.rem

      ./hardware-configuration.nix
      ./configuration.nix
      ./modules
    ];
}
