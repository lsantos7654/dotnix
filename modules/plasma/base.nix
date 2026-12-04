{ ... }:
{
  flake.modules.homeManager.plasma = {
    programs.plasma.enable = true;
    programs.plasma.overrideConfig = true;
    # overrideConfig deletes plasmashellrc on every activation, but that's where
    # Plasma stores panel height/floating. Deleting it under a running
    # plasmashell drops those values (only changed keys get re-saved), so the
    # panel came back at the 30px floating defaults after a rebuild + restart.
    # The panel layout script still sets them whenever panels.nix changes.
    programs.plasma.resetFilesExclude = [ "plasmashellrc" ];
    programs.plasma.session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";
    programs.plasma.input.keyboard.layouts = [{ layout = "us"; }];
    programs.plasma.input.keyboard.options = [ "ctrl:nocaps" "altwin:swap_alt_win" ];
    programs.plasma.configFile.kwalletrc.Wallet.Enabled = false;
  };
}
