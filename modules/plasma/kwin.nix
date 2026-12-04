{ ... }:
let
  inputactions-kwin-pkg = { stdenv
  , cmake
  , extra-cmake-modules
  , fetchFromGitHub
  , kglobalacceld
  , kwin
  , libevdev
  , pkg-config
  , qttools
  , wrapQtAppsHook
  , yaml-cpp
  }:
  stdenv.mkDerivation {
    pname = "inputactions-kwin";
    version = "0.9.2.1";

    src = fetchFromGitHub {
      owner = "InputActions";
      repo = "kwin";
      rev = "f61770a60682d1ffb31010f210457cf4ff5228a0"; # v0.9.2.1
      hash = "sha256-lejHS6jhWqnUXjiGmd4jFQNduXrcsFcErT/fridt0uc=";
      fetchSubmodules = true;
    };

    nativeBuildInputs = [
      cmake
      extra-cmake-modules
      wrapQtAppsHook
    ];

    buildInputs = [
      kwin
      qttools
      libevdev
      kglobalacceld
      pkg-config
      yaml-cpp
    ];

    postInstall = "";  # keep in effects/plugins/ — this is a KWin Effect, not a Plugin
  };
in
{
  flake.modules.nixos.kwin = {
    nixpkgs.overlays = [(final: prev: {
      kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
        inputactions-kwin = kfinal.callPackage inputactions-kwin-pkg { };
      });
    })];
  };

  flake.modules.homeManager.plasma = { pkgs, ... }:
  let
    kwin-geometry-change = pkgs.fetchFromGitHub {
      owner = "peterfajdiga";
      repo = "kwin4_effect_geometry_change";
      rev = "v1.5";
      hash = "sha256-p4FpqagR8Dxi+r9A8W5rGM5ybaBXP0gRKAuzigZ1lyA=";
    };
  in
  {
    xdg.dataFile."kwin/effects/kwin4_effect_geometry_change" = {
      source = "${kwin-geometry-change}/package";
      recursive = true;
    };

    programs.plasma.kwin = {
      borderlessMaximizedWindows = true;

      effects = {
        blur.enable = false;
        translucency.enable = true;
        desktopSwitching.animation = "off";
        desktopSwitching.navigationWrapping = true;
        windowOpenClose.animation = "glide";
        minimization.animation = "magiclamp";
        dimInactive.enable = true;
      };

      virtualDesktops = {
        names = [ "1" "2" "3" "4" "5" "6" "7" "8" "9" "10" ];
        rows = 1;
      };

      nightLight = {
        enable = true;
        temperature.night = 6000;
      };
    };

    programs.plasma.configFile.kwinrc = {
      Windows.FocusPolicy = "FocusFollowsMouse";
      # Plasma 6.7+: switch virtual desktops independently on each screen
      Windows.PerOutputVirtualDesktops = true;
      "Effect-diminactive".Strength = 40;
      Plugins.kwin4_effect_geometry_changeEnabled = true;
      Plugins.kwin_gesturesEnabled = true;
      "Effect-overview".BorderActivate = 9;
    };
  };
}