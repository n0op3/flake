{
  flake.modules.generic.homes-rem = { pkgs, ... }: {
    users.users.rem = {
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
      shell = pkgs.zsh;
    };

    hjem.users.rem.enable = true;
  };
}
