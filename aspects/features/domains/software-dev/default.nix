let
  common-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # Additional editors
      glrnvim

      # Toolchains
      gcc
      clang-tools
      cmake
      meson
      samurai
      gnumake
      lua51Packages.lua
      luarocks
      go
      python3
      android-tools
      nodejs

      # Utilities
      bear
      gdb
      just
      perf
      hotspot
      wayland-scanner
      jq
      opencode
      pkg-config
      tokei
      silicon
      rpi-imager
      litecli
      hyperfine
    ];
  };
in
{
  aspects = {
    nixos.features.software-dev = { aspects, ... }: {
      imports = [
        aspects.nixos.features.rust
        common-pkgs
      ];
      services.syncthing.enable = true;
    };
    finix.features.software-dev = { aspects, ... }: {
      imports = [
        aspects.finix.features.rust
        common-pkgs
      ];
    };
  };
}
