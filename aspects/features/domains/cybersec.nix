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
  flake.modules = {
    nixos.cybersec = cybersec-pkgs;
    generic.finix-cybersec = cybersec-pkgs;
  };
}
