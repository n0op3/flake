let
  nix-scripts = { lib, pkgs, ... }: with pkgs;
    [
      (writeShellScriptBin "i" ''
        if [[ $# -eq 0 ]]; then
          echo "provide a package name"
          exit
        fi

        nix profile add nixpkgs#$1
      '')
      (writeShellScriptBin "r" ''
        if [[ $# -eq 0 ]]; then
          echo "provide a package name"
          exit
        fi

        nix profile remove $1
      '')
    ];
in
{
  flake.modules = {
    nixos.shell = { lib, pkgs, ... }: {
      programs.zsh.enable = true;

      programs.neovim = {
        enable = true;
        defaultEditor = true;
      };

      environment.systemPackages = nix-scripts pkgs;
    };
    generic.finix-shell = { pkgs, ... }: {
      environment.systemPackages = nix-scripts pkgs;
    };
  };
}
