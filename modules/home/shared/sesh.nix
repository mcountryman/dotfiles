{ pkgs, ... }:
let
  # Default layout for every new sesh session. Runs inside the session's
  # first pane, so it ends by launching helix there.
  #   1: edit   — helix on top (70%), shell below (30%)
  #   2: claude — claude code
  #   3: misc   — empty shell
  devLayout = pkgs.writeShellScript "sesh-dev-layout" /* bash */ ''
    pane="$TMUX_PANE"
    dir=$(tmux display-message -p -t "$pane" '#{pane_current_path}')

    tmux rename-window -t "$pane" edit
    tmux split-window -v -d -l 30% -t "$pane" -c "$dir"

    claude_pane=$(tmux new-window -d -P -F '#{pane_id}' -n claude -c "$dir")
    tmux send-keys -t "$claude_pane" claude Enter

    tmux new-window -d -n misc -c "$dir"

    nix run github:helix-editor/helix -- .
  '';
in
{
  home.packages = with pkgs; [ sesh ];

  xdg.configFile."sesh/sesh.toml".text = /* toml */ ''
    [default_session]
    startup_command = "${devLayout}"
  '';
}
