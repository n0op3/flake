{ pkgs, ... }: {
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

  services.syncthing.enable = true;

  programs.git = {
    enable = true;
    config = {
      init.defaultBranch = "main";
      pull.rebase = true;

      credential = {
        helper = "store";
        credentialStore = "gpg";
      };

      user = {
        name = "n0op3";
        email = "n0op3@proton.me";
      };
    };
  };
}
