let
  common-networking = {
    # Monitoring
    services.vnstat.enable = true;
  };
  nameservers = [
    "1.1.1.1"
    "1.0.0.1"
    "8.8.8.8"
  ];
in
{
  aspects = {
    nixos.features.network = {
      imports = [ common-networking ];

      boot.extraModprobeConfig = ''
        options iwlwifi power_save=0 power_level=0
        options iwlmvm power_scheme=1
        options iwlmvm bt_coex_active=1
      '';

      systemd.services.NetworkManager-wait-online.enable = false;
      networking = {
        inherit nameservers;

        networkmanager = {
          enable = true;
          dns = "none";
          ethernet.macAddress = "permanent";
          wifi = {
            macAddress = "permanent";
            scanRandMacAddress = false;
          };
        };
      };
    };
    finix.features.network = { inputs, config, ... }: {
      imports = with inputs.finix.nixosModules; [
        vnstat
        networkmanager
        common-networking
      ];

      services.polkit.extraConfig = ''
          polkit.addRule(function(action, subject) {
          if (subject.isInGroup("networkmanager") &&
              action.id.indexOf("org.freedesktop.NetworkManager.") === 0) {
              return polkit.Result.YES;
          }
        });
      '';

      services = {
        networkmanager.enable = true;
        dhcpcd.enable = true;
        dhcpcd.extraArgs = [ "--noipv6rs" ];
      };

      programs.resolvconf = {
        enable = true;
        settings = {
          name_servers_append = nameservers;
          resolv_conf_options = [
            "timeout:2"
            "attempts:2"
          ];
          libc_restart = "true";
        };
      };
    };
  };
}
