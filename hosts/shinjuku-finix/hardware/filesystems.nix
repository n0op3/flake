{
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/5556a031-5a50-4dbb-bcb2-e962bf70bd1f";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/5CD0-70F1";
    fsType = "vfat";
    options = [ "umask=0077" ];
  };

  fileSystems."/old" = {
    device = "/dev/disk/by-uuid/67f7d058-3f62-4ae4-a24a-a3ce08489a96";
    fsType = "ext4";
  };
}
