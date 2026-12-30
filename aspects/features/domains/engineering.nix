let
  engineering-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kicad
      arduino-cli
    ];
  };
in
{
  aspects.generic.features.engineering = engineering-pkgs;
}
