{ pkgs, ... }: {
  # imports = [ ../home-manager.nix ];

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

  # TODO: make properly dendritic, currently borked on finix
  # home-manager.users.n0op3 = {
  #   home.stateVersion = "25.11";
  #
  #   imports = [
  #     ../../modules/domains/home.nix
  #     ../../modules/desktop/home.nix
  #   ];
  #
  #   manual = {
  #     manpages.enable = false;
  #     html.enable = false;
  #     json.enable = false;
  #   };
  # };
}
