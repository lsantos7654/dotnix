{ inputs, ... }:
{
  # Claude Code from nixos-unstable (the pinned nixpkgs lags far behind).
  # Update with: nix flake lock --update-input nixpkgs-unstable
  flake.modules.nixos.claude-code = { pkgs, ... }:
  let
    unstable = import inputs.nixpkgs-unstable {
      inherit (pkgs.stdenv.hostPlatform) system;
      config.allowUnfree = true;
    };
  in
  {
    environment.systemPackages = [ unstable.claude-code ];
  };
}
