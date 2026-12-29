{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    binaryninja-free
    ghidra
    nmap
    tcpdump
    nettools
    wireshark
    termshark
  ];
}
