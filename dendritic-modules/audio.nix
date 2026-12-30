{
  flake.modules = {
    nixos.audio = {
      services.pipewire = {
        alsa.enable = true;
        pulse.enable = true;
      };
    };
    # source: https://finix-community.github.io/finix/configuring.html#Running-pipewire-wireplumber-and-pipewire-pulse
    generic.finix-audio =
      {
        inputs,
        lib,
        config,
        ...
      }:
      {
        imports = with inputs.finix.nixosModules; [
          pipewire
          wireplumber
        ];

        finit.cgroups.cpu.system = {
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
