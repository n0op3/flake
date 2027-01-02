let
  sysadmin-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      shadow
      openssh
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
  aspects.generic.features.sysadmin.imports = [ sysadmin-pkgs ];
}
