let
  tui-timer =
    { pkgs, ... }:
    (pkgs.callPackage (
      {
        rustPlatform,
        fetchFromGitHub,
        pkg-config,
      }:
      rustPlatform.buildRustPackage {
        pname = "tui-timer";
        version = "0.1.0";
        src = fetchFromGitHub {
          owner = "nicbat";
          repo = "tui-timer";
          rev = "7d2dd212bb0b064e192adb1a2194c7dc89993d5a";
          hash = "sha256-LrmihbiZiWb+AeQ5wQvpYe0ynONhMBXDOcQ3u0sBlxU=";
        };
        cargoHash = "sha256-rKwe/7vHcoE8EANLt7QnuOfxr5olj7X9tr8AtXdjBsc=";
        nativeBuildInputs = [ pkg-config ];
      }
    ) { });
in
{
  flake.modules.generic.terminal = { inputs, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kitty
      starship
      jj-starship
      stow
      microfetch
      onefetch
      (tui-timer pkgs)
      file
      vim
      iw
      wget
      fzf
      ripgrep
      inputs.kawaru.packages.${pkgs.stdenv.hostPlatform.system}.default
      lsd
      zoxide
      bat
      tmux
      unzip
      duf
      gdu
      trash-cli
      usbutils
      smartmontools
      tree
      man-pages
      man-pages-posix
      tldr
      zip
      killall
      efibootmgr
      cloudflared
      fd
      russ
      tuxedo
      pamixer
      pulseaudio
    ];
  };
}
