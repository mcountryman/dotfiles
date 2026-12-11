{ pkgs, ... }:
{
  stylix.targets.ghostty.enable = true;

  programs.ghostty = {
    package = pkgs.ghostty-bin;

    enable = true;
    enableFishIntegration = true;
    settings = {
      command = "${pkgs.fish}/bin/fish";
      font-thicken = true;
      adjust-cell-width = "-6%";
      background-blur = "macos-glass-clear";
      macos-titlebar-style = "hidden";
      # Keep leftover space as plain translucent background so the tmux bar
      # stays one row tall instead of stretching over it.
      window-padding-color = "background";
      window-padding-balance = false;
      window-padding-x = 0;
      window-padding-y = 0;
    };
  };
}
