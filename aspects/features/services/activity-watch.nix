let
  activity-watch = { lib, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      aw-qt
      awatcher
    ];

    systemd.user.targets.activitywatch = {
      description = "ActivityWatch server";
      wantedBy = [ "default.target" ];
    };

    systemd.user.services = {
      activitywatch = {
        description = "ActivityWatch time tracker server";
        bindsTo = [ "activitywatch.target" ];
        wantedBy = [ "activitywatch.target" ];
        serviceConfig = {
          ExecStart = "${lib.getExe' pkgs.activitywatch "aw-server"}";
          Restart = "on-failure";
          LockPersonality = true;
          NoNewPrivileges = true;
          RestrictNamespaces = true;
        };
      };

      "activitywatch-watcher-awatcher" = {
        description = "ActivityWatch watcher 'awatcher'";
        after = [ "activitywatch.service" ];
        bindsTo = [ "activitywatch.target" ];
        wantedBy = [ "activitywatch.target" ];
        serviceConfig = {
          ExecStart = "${lib.getExe' pkgs.awatcher "awatcher"}";
          LockPersonality = true;
          NoNewPrivileges = true;
          RestrictNamespaces = true;
        };
      };
    };
  };
in
{
  aspects.nixos.features.activity-watch = activity-watch;
}
