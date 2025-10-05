{
  pkgs,
  ...
}: {
  # hydroxide and pywal15 service
  systemd.user.services = {
    hydroxide = {
      Unit = {
        Description = "Hydroxide Mail Sync Service";
        After = ["network-online.target"];
        Wants = ["network-online.target"];
      };
      Service = {
        ExecStart = "${pkgs.hydroxide}/bin/hydroxide serve";
        Restart = "on-failure";
        RestartSec = 10;
      };
      Install = {
        WantedBy = ["default.target"];
      };
    };
    pywal16 = {
      Unit = {
        Description = "Restore pywal16 colorscheme on login";
        After = ["graphical-session.target"];
        Wants = ["graphical-session.target"];
      };
      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.pywal16}/bin/wal -R";
        RemainAfterExit = true;
      };
      Install = {
        WantedBy = ["default.target"];
      };
    };
  };
}
