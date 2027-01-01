let
  base-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      shadow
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
    { inputs, aspects, pkgs, ... }:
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
          fcron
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

      hardware.firmware = with pkgs; [ linux-firmware ];

      fonts.fontconfig.enable = true;
      fonts.enableDefaultPackages = true;

      providers.scheduler.backend = "fcron";
      services.chrony.enable = true;
      services.eudev.enable = true;
      services.elogind.enable = true;
      services.dbus.enable = true;
      services.sysklogd.enable = true;
      services.polkit.enable = true;
    };
}
