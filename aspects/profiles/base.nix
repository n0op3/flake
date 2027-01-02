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
    {
      inputs,
      aspects,
      lib,
      config,
      pkgs,
      ...
    }:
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

          bootloader
          nix-daemon
          chronyd
          fcron
          openssh
          sysklogd
          sudo
          polkit
          getty
          bash
          dhcpcd
          iwd
          eudev
        ];

      # TODO: break this into modules as well
      finit.services.nix-daemon.environment.CURL_CA_BUNDLE = config.security.pki.caBundle;

      hardware.firmware = with pkgs; [ linux-firmware ];
      security.pam.environment.PATH.default = lib.mkBefore [ "@{HOME}/.nix-profile/bin" ];

      environment.systemPackages = with pkgs; [
        nixos-rebuild
        (lib.hiPrio (
          writeShellScriptBin "finix-rebuild" ''
            exec ${nixos-rebuild}/bin/nixos-rebuild $@
          ''
        ))
      ];

      programs.sudo.enable = true;

      providers.scheduler.backend = "fcron";

      fonts.fontconfig.enable = true;
      fonts.enableDefaultPackages = true;

      services.getty.enable = true;
      services.chrony.enable = true;
      services.eudev.enable = true;
      services.elogind.enable = true;
      services.dbus.enable = true;
      services.sysklogd.enable = true;
      services.polkit.enable = true;
    };
}
