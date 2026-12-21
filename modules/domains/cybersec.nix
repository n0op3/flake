{
  config,
  lib,
  pkgs,
  settings,
  ...
}:
{
  config = lib.mkIf config.nihonConfig.cybersec.enable {
    environment.systemPackages = with pkgs; [
      binaryninja-free
      tor-browser
      ghidra
      nmap
      tcpdump
      nettools
      wireshark
      termshark
    ];
  };
}
