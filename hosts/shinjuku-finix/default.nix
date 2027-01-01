{ aspects, ... }: {
  imports =
    with aspects.generic;
    with aspects.generic.features;
    with aspects.finix;
    with aspects.finix.features;
    [
      users.rem
      profiles.laptop
      keyring
      audio
      graphics-design
      engineering
      software-dev
      cybersec
      ./hardware
      ./configuration.nix
      ./modules
    ];
}
