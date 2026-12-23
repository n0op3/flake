{
  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        ./hosts
        (inputs.import-tree ./dendritic-experiment)
      ];
      systems = [ "x86_64-linux" ];
    };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs?ref=589156e70d93158809f1d578ce1a6bef26d3bd5e";
    finix.url = "github:finix-community/finix/main";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Custom flakes
    kawaru = {
      url = "github:n0op3/kawaru";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nixpkgs still ships 0.23.0, which has severe WebKitGTK UI lag on
    # NVIDIA/dual-GPU systems. Upstream master has unreleased rendering fixes
    # (baked blur canvases, throttled banners, render-mode selector).
    sone = {
      url = "github:lullabyX/sone";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Hyprland

    # gloview is built against this input and only supports the 0.57 API.
    hyprland.url = "github:hyprwm/Hyprland?ref=v0.57.2";

    hyprquickframe = {
      url = "github:n0op3/HyprQuickFrame";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    gloview = {
      url = "github:fedsfarm/gloview";
      inputs.hyprland.follows = "hyprland";
    };

    # END Hyprland

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    musnix = {
      url = "github:musnix/musnix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    themecord = {
      url = "github:danihek/themecord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    blender-bin = {
      url = "github:edolstra/nix-warez?dir=blender";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mac-style-plymouth = {
      url = "github:SergioRibera/s4rchiso-plymouth-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    aagl = {
      url = "github:ezKEa/aagl-gtk-on-nix/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
