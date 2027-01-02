let
  sysadmin-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      shadow
      openssh
      stow
      iw
      neovim
      duf
      gdu
      usbutils
      smartmontools
      man-db
      man-pages
      man-pages-posix
      killall
      efibootmgr
    ];
  };
in
{
  aspects.generic.features.sysadmin.imports = [ sysadmin-pkgs ];
}
