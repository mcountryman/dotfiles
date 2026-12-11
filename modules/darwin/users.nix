{ pkgs, ... }:
{
  system.primaryUser = "marvin";
  nix-homebrew.user = "marvin";

  # Register fish in /etc/shells so macOS accepts it as a login shell.
  environment.shells = [ pkgs.fish ];

  # nix-darwin only manages the login shell of users listed in knownUsers,
  # which also requires the uid to match the existing account.
  users.knownUsers = [ "marvin" ];
  users.users."marvin" = {
    home = "/Users/marvin";
    uid = 502;
    shell = pkgs.fish;
  };
}
