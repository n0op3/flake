{ aspects, ... }: {
  system.stateVersion = "27.05";

  imports =
    with aspects.generic;
    with aspects.generic.features;
    with aspects.nixos;
    with aspects.nixos.features;
    [
      users.rem
      profiles.laptop
      keyring
      activity-watch
      gaming
      audio
      music-prod
      graphics-design
      engineering
      software-dev
      cybersec
      virtualization
      ./hardware
      ./configuration.nix
      ./modules
    ];
}
