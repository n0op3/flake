let
  document-editors = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      libreoffice
      obsidian
    ];
  };
in
{
  flake.modules.generic.document-editors = document-editors;
}
