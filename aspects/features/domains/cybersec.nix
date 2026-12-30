let
  cybersec-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      binaryninja-free
      ghidra
      nmap
      tcpdump
      nettools
      wireshark
      termshark
    ];
  };
in
{
  aspects = {
    generic.features.cybersec = cybersec-pkgs;
  };
}
