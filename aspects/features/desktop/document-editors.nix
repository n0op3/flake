let
  document-editors = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      libreoffice
      obsidian
    ];
  };
in
{
  aspects.generic.features.document-editors = document-editors;
}
