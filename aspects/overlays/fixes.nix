{ inputs, ... }: {
  aspects.overlays = [
    (final: prev: {
      # TODO: remove once nixpkgs adds libgpg-error to vial's extraPkgs
      vial = final.callPackage ./_pkgs/vial.nix { };

      sone = inputs.sone.packages.${prev.stdenv.hostPlatform.system}.sone;
    })
  ];
}
