{ inputs, ... }: {
  imports =
    with inputs.self.modules.generic;
    with inputs.self.modules.nixos;
    [
      homes-rem
      profile-laptop
      keyring
      activity-watch
      ./hardware
      ./configuration.nix
      ./modules
      ../../modules/domains/system.nix
      ../../modules/domains/home.nix
    ];

  system.stateVersion = "25.11";
}
