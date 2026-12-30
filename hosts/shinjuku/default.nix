{ inputs, ... }: {
  imports =
    with inputs.self.modules.generic;
    with inputs.self.modules.nixos;
    [
      homes-rem
      profile-laptop
      keyring
      activity-watch
      gaming
      audio
      music-prod
      graphics-design
      engineering
      software-dev
      cybersec
      ./hardware
      ./configuration.nix
      ./modules
    ];

  system.stateVersion = "25.11";
}
