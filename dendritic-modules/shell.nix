let
  aliases = {
    "gens" = "nixos-rebuild list-generations";
    "nsp" = "nom-shell -p --command zsh";

    # TODO: make these proper Nix scripts stored in the flake
    "i" = "~/.scripts/nix_install.sh";
    "r" = "~/.scripts/nix_remove.sh";

    "npl" = "nix profile list";
    "dv" = "nom develop -c $SHELL";
    "dvi" = "nom develop --impure -c $SHELL";
    "rm" = "trash";
    "del" = "/run/current-system/sw/bin/rm";
  };
in
{
  flake.modules = {
    nixos.shell = {
      programs.zsh.enable = true;

      programs.neovim = {
        enable = true;
        defaultEditor = true;
      };

      environment.shellAliases = aliases;
    };
    generic.finix-shell.environment.shellAliases = aliases;
  };
}
