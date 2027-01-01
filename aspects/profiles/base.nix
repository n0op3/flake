let
  base-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      jujutsu
      git
      git-credential-manager
      git-filter-repo
      github-cli
    ];
  };
in
{
  aspects.nixos.profiles.base =
    { aspects, ... }:
    {
      imports =
        with aspects.generic.features;
        with aspects.nixos.features;
        [
          base-pkgs

          nix
          cachix
          nh
          shell
          cleanup
          network
          sysadmin
        ];
    };
  aspects.finix.profiles.base =
    { inputs, aspects, ... }:
    {
      imports =
        with inputs.finix.nixosModules;
        with aspects.generic.features;
        with aspects.finix.features;
        [
          base-pkgs

          nix
          cachix
          nh
          shell
          cleanup
          network
          sysadmin

          nix-daemon
          chronyd
          openssh
          sysklogd
          limine
          sudo
          polkit
          getty
          bash
          dhcpcd
          iwd
          eudev
        ];

      # TODO: figure out what's with the scheduler backends not being available
      providers.scheduler.backend = "none";
      services.chrony.enable = true;
      services.eudev.enable = true;
      services.elogind.enable = true;
      services.dbus.enable = true;
      services.sysklogd.enable = true;
      services.polkit.enable = true;
    };
}
