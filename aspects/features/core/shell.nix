let
  nix-scripts = { lib, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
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
  };
  common-pkgs = { inputs, pkgs, ... }: {
    imports = [ nix-scripts ];
    environment.systemPackages = with pkgs; [
      starship
      jj-starship
      microfetch
      onefetch
      file
      wget
      fzf
      ripgrep
      inputs.kawaru.packages.${pkgs.stdenv.hostPlatform.system}.default
      lsd
      zoxide
      bat
      tmux
      unzip
      trash-cli
      tree
      tldr
      zip
      fd
    ];
  };
in
{
  aspects = {
    nixos.features.shell = {
      imports = [ common-pkgs ];

      programs.zsh.enable = true;

      programs.neovim = {
        enable = true;
        defaultEditor = true;
      };
    };
    finix.features.shell.imports = [ common-pkgs ];
  };
}
