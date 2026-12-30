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
      jujutsu
      git
      git-credential-manager
      git-filter-repo
      github-cli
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
  flake.modules = {
    nixos.software-dev = { inputs, ... }: {
      imports = [
        inputs.self.modules.nixos.rust
        common-pkgs
      ];
      services.syncthing.enable = true;
    };
    generic.finix-software-dev = { inputs, ... }: {
      imports = [
        inputs.self.modules.generic.finix-rust
        common-pkgs
      ];
    };
  };
}
