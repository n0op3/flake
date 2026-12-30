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
  flake.modules.nixos.profile-base =
    { inputs, ... }:
    {
      imports =
        with inputs.self.modules.generic;
        with inputs.self.modules.nixos;
        [
          base-pkgs

          nix
          cachix
          nh
          shell
          cleanup
          sysadmin
        ];
    };
  flake.modules.generic.finix-profile-base =
    { inputs, ... }:
    {
      imports =
        with inputs.finix.nixosModules;
        with inputs.self.modules.generic;
        [
          base-pkgs

          finix-nix
          finix-cachix
          finix-nh
          finix-shell
          finix-cleanup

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
