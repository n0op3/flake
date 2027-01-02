{
  outputs =
    inputs:
    (inputs.nixpkgs.lib.evalModules {
      specialArgs = { inherit inputs; };
      modules = [
        (inputs.import-tree ./aspects)
        ./lib/options/aspects.nix
        ./lib/options/outputs.nix
        ./hosts
      ];
    }).config.flake;

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    finix.url = "github:finix-community/finix/main";
    finix-community-modules.url = "github:finix-community/community-modules";
    import-tree.url = "github:vic/import-tree";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Custom flakes
    kawaru = {
      url = "github:typedRem/kawaru";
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

    hyprland.url = "github:hyprwm/Hyprland?ref=v0.57.2";

    hyprquickframe = {
      url = "github:Ronin-CK/HyprQuickFrame";
      inputs.nixpkgs.follows = "nixpkgs";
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
