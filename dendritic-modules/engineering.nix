let
  engineering-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kicad
      arduino-cli
    ];
  };
in
{
  flake.modules.generic.engineering = engineering-pkgs;
}
