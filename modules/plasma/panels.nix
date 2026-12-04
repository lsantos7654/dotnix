{ ... }:
{
  flake.modules.homeManager.plasma = {
    programs.plasma.panels = [
      {
        location = "top";
        screen = 0;
        height = 40;
        floating = false;
        alignment = "center";
        hiding = "normalpanel";
        widgets = [
          {
            pager = {
              general = {
                showOnlyCurrentScreen = true;
                showApplicationIconsOnWindowOutlines = true;
                navigationWrapsAround = true;
              };
            };
          }
          {
            iconTasks = {
              launchers = [];
              behavior.grouping.method = "none";
            };
          }
          "org.kde.plasma.panelspacer"
          {
            # Generic widget form (not plasmusicToolbar = ...) because only it
            # passes extraConfig through. extraConfig runs against the widget in
            # the panel layout script, so the global shortcut survives panel
            # recreation instead of being tied to a changing applet ID.
            name = "plasmusic-toolbar";
            config.General = {
              iconInPanel = false;
              playPauseControlInPanel = false;
              skipBackwardControlInPanel = false;
              skipForwardControlInPanel = false;
            };
            # Super+\ toggles the popup (JS string "Meta+\\" = Meta+Backslash)
            extraConfig = ''(widget) => { widget.globalShortcut = "Meta+\\"; }'';
          }
          {
            digitalClock = {
              date.enable = true;
              time.format = "12h";
            };
          }
          {
            systemTray = {
              items.shown = [
                "org.kde.plasma.volume"
                "org.kde.plasma.networkmanagement"
                "org.kde.plasma.bluetooth"
                "org.kde.plasma.battery"
                "org.kde.plasma.clipboard"
              ];
              items.hidden = [
                "org.kde.plasma.notifications"
                "org.kde.plasma.mediacontroller"
                "org.kde.plasma.printmanager"
                "org.kde.plasma.devicenotifier"
              ];
            };
          }
        ];
      }
    ];
  };
}
