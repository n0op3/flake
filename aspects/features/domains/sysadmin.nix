let
  sysadmin-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      stow
      iw
      vim
      duf
      gdu
      usbutils
      smartmontools
      man-pages
      man-pages-posix
      killall
      efibootmgr
    ];
  };
in
{
  flake.modules.generic.sysadmin.imports = [ sysadmin-pkgs ];
}
