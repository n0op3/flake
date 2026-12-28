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
  aliases = {
    "gens" = "nixos-rebuild list-generations";
    "nsp" = "nom-shell -p --command zsh";
    # HACK: this prevents shells from overwriting it with the built-in command
    "r" = "command r";
    "npl" = "nix profile list";
    "dv" = "nom develop -c $SHELL";
    "dvi" = "nom develop --impure -c $SHELL";
    "rm" = "trash";
    "del" = "/run/current-system/sw/bin/rm";
  };
in
{
  flake.modules = {
    nixos.shell = { lib, pkgs, ... }: {
      programs.zsh.enable = true;

      programs.neovim = {
        enable = true;
        defaultEditor = true;
      };

      environment.shellAliases = aliases;
      environment.systemPackages = nix-scripts pkgs;
    };
    generic.finix-shell = { pkgs, ... }: {
      environment.shellAliases = aliases;
      environment.systemPackages = nix-scripts pkgs;
    };
  };
}
