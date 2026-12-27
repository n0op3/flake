{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    firefox-bin
    obsidian
  ];
}
