{
  flake.modules.generic.homes-rem = { pkgs, ... }: {
    programs.nh.flake = "/home/rem/kessho";
    hjem.users.rem.enable = true;
    users.users.rem = {
      shell = pkgs.zsh;
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "video"
        "render"
        "audio"
        "input"
        "dialout"
        "uinput"
        "libvirtd"
        "wireshark"
        "avahi"
        "networkmanager"
      ];
    };
  };
}
