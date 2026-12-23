{ pkgs, ... }: {
  imports = [ ../hjem.nix ];

  users.users.n0op3 = {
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

  hjem.users.n0op3.enable = true;
}
