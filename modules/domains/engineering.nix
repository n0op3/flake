{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    kicad
    arduino-cli
  ];
}
