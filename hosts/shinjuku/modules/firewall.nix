{
  networking.firewall = rec {
    # Minecraft
    allowedTCPPorts = [ 25565 ];

    # Yeelight Station, Minecraft
    allowedUDPPorts = [
      1982
      25565
      4445
    ];

    allowedTCPPortRanges = [
      {
        # KDE Connect
        from = 1714;
        to = 1764;
      }
      {
        # SimpleX Chat
        from = 30000;
        to = 65535;
      }
    ];

    allowedUDPPortRanges = allowedTCPPortRanges;
  };
}
