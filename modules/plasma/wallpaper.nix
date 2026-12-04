{ ... }:
{
  flake.modules.homeManager.plasma = { config, pkgs, ... }:
  let
    wallpaperDir = "${config.home.homeDirectory}/wallpapers";
    videoPlugin = "luisbocanegra.smart.video.wallpaper.reborn";
    activeVideo = "forest"; # change to "milky-way" to switch
    # VP9: hardware-decoded by Asahi AVD
    videoEntry = {
      filename = "file://${wallpaperDir}/videos/${activeVideo}.webm";
      enabled = true;
      loop = true;
    };
    videoPluginConfig = {
      General = {
        # Same video listed twice on purpose: with a single video the plugin
        # falls back to Qt's built-in loop, which flashes black on every
        # restart. Two entries make it a slideshow, so it crossfades the
        # clip's end into its own start (CrossfadeDuration) instead.
        VideoUrls = builtins.toJSON [ videoEntry videoEntry ];
        Volume = 0.0;
        ResumeLastVideo = false;
        CrossfadeEnabled = true;
        CrossfadeDuration = 3000;
      };
    };
  in
  {
    home.file."wallpapers/left.jpg".source = ../../wallpapers/left.jpg;
    home.file."wallpapers/center.jpg".source = ../../wallpapers/center.jpg;
    home.file."wallpapers/right.jpg".source = ../../wallpapers/right.jpg;
    home.file."wallpapers/videos/forest.webm".source = ../../wallpapers/videos/forest.webm;
    home.file."wallpapers/videos/milky-way.webm".source = ../../wallpapers/videos/milky-way.webm;
    home.file."wallpapers/videos/forest-preview.jpg".source = ../../wallpapers/videos/forest-preview.jpg;
    home.file."wallpapers/videos/milky-way-preview.jpg".source = ../../wallpapers/videos/milky-way-preview.jpg;

    programs.plasma = pkgs.lib.mkMerge [
      (pkgs.lib.mkIf pkgs.stdenv.hostPlatform.isx86_64 {
        workspace.wallpaper = [
          "${wallpaperDir}/center.jpg"
          "${wallpaperDir}/right.jpg"
          "${wallpaperDir}/left.jpg"
        ];
      })
      (pkgs.lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 {
        workspace.wallpaperCustomPlugin = {
          plugin = videoPlugin;
          config = videoPluginConfig;
        };
        # Static frame of the active video so the lock screen matches the desktop
        kscreenlocker.appearance.wallpaper = "${wallpaperDir}/videos/${activeVideo}-preview.jpg";
      })
    ];
  };
}
