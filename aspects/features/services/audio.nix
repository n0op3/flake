let
  common-pkgs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      wireplumber
      pamixer
      pulseaudio
    ];
  };
in
{
  aspects = {
    nixos.features.audio = {
      imports = [ common-pkgs ];
      services.pipewire = {
        alsa.enable = true;
        pulse.enable = true;
      };
    };
    # source: https://finix-community.github.io/finix/configuring.html#Running-pipewire-wireplumber-and-pipewire-pulse
    finix.features.audio =
      {
        inputs,
        lib,
        config,
        ...
      }:
      {
        imports = with inputs.finix.nixosModules; [
          common-pkgs
          pipewire
          wireplumber
          rtkit
        ];

        services.rtkit.enable = true;

        users.groups.audio.gid = config.ids.gids.audio;

        finit.cgroups.system = {
          "cpu.weight" = 100;
        };

        programs.pipewire = {
          enable = true;
          alsa.enable = true;
          jack.enable = true;
          settings = {
            "context.exec" = [
              { path = lib.getExe' config.programs.wireplumber.package "wireplumber"; }
              { path = lib.getExe' config.programs.pipewire.package "pipewire-pulse"; }
            ];
            "10-low-latency" = {
              "context.properties" = {
                "default.clock.rate" = 48000;
                "default.clock.quantum" = 800;
                "default.clock.min-quantum" = 512;
                "default.clock.max-quantum" = 1024;
              };
            };
          };
          pulse.settings = {
            "pulse.rules" = [
              {
                matches = [
                  {
                    "application.process.binary" = "electron";
                    "application.name" = "vesktop";
                  }
                ];
                actions.quirks = [ "block-source-volume" ];
              }
              {
                matches = [
                  {
                    "application.process.binary" = "electron";
                    "application.name" = "Element";
                  }
                ];
                actions.quirks = [ "block-source-volume" ];
              }
            ];
          };
          jack.settings = {
            "12-jack-low-latency" = {
              "jack.properties" = {
                "node.latency" = "512/48000";
              };
            };
          };
        };
      };
  };
}
