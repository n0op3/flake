{ pkgs, ... }: {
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
}
