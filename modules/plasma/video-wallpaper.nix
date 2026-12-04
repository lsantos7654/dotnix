{ ... }:
{
  flake.modules.nixos.video-wallpaper = { pkgs, ... }: {
    environment.systemPackages = [
      (pkgs.runCommand "smart-video-wallpaper" {} ''
        mkdir -p $out/share/plasma/wallpapers
        cp -r ${pkgs.fetchFromGitHub {
          owner = "luisbocanegra";
          repo = "plasma-smart-video-wallpaper-reborn";
          rev = "74f6fd5eb8f98aeacfe8bbf5ad3b3b1f1ba74021"; # v2.17.0
          hash = "sha256-ACMu7/5IrF4+uLyE7AbIlicUWTuKpZAVz9B2VwXnxl0=";
        }}/package $out/share/plasma/wallpapers/luisbocanegra.smart.video.wallpaper.reborn
      '')
      pkgs.qt6.qtmultimedia
    ];
  };
}
