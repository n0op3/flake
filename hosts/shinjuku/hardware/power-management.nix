{ pkgs, ... }: {
  powerManagement = {
    enable = true;
  };

  systemd.services.set-platform-profile = {
    description = "Set ACPI platform profile to quiet on boot";
    wantedBy = [ "multi-user.target" ];
    after = [
      "tlp.service"
      "multi-user.target"
    ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'echo low-power > /sys/firmware/acpi/platform_profile'";
    };
  };

  # NOTE: allow executing gamemoderun commands without sudo prompt
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.policykit.exec" &&
          subject.isInGroup("wheel")) {
        var program = action.lookupString("program");
        if (program && (program.match(/cpugovctl$/) || program.match(/procsysctl$/))) {
          return polkit.Result.YES;
        }
      }
    });
  '';
}
