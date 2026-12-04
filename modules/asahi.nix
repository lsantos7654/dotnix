{ inputs, ... }:
{
  # Peripheral firmware is loaded from the ESP (/boot/vendorfw) at boot time,
  # so no --impure is needed:
  #   sudo nixos-rebuild switch --flake .#asahi
  flake.modules.nixos.asahi = { pkgs, ... }: {
    imports = [ inputs.apple-silicon.nixosModules.apple-silicon-support ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = false;
    boot.kernelParams = [ "appledrm.show_notch=1" ];

    zramSwap.enable = true;
    zramSwap.memoryPercent = 50;

    hardware.asahi.enable = true;

    services.envfs.enable = true;

    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
      ];
    };
  };
}
