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
      zsh
      starship
      jj-starship
      microfetch
      onefetch
      file
      wget
      curl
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
    finix.features.shell = { inputs, ... }: {
      imports = [
        inputs.finix.nixosModules.bash
        common-pkgs
      ];
      # fallback
      programs.bash.enable = true;

      environment.etc."zshenv".text = ''
        if [ -z "$__ETC_PROFILE_SOURCED" ]; then
            export __ETC_PROFILE_SOURCED=1
            emulate sh -c '. /etc/profile'
        fi
      '';
    };
  };
}
