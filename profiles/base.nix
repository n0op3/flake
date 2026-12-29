{
  flake.modules.nixos.profile-base =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        nix
        cachix
        nh
        shell
        cleanup
      ];
    };
  flake.modules.generic.finix-profile-base =
    { inputs, ... }:
    {
      imports =
        with inputs.finix.nixosModules;
        with modules.generic;
        [
          finix-nix
          finix-cachix
          finix-nh
          finix-shell
          finix-cleanup
        ]
        // [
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
    };
}
