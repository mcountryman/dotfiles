{ pkgs, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  home-manager.users.marvin.imports = [ ./users/marvin ];

  services.openssh = {
    enable = true;
  };

  # Random stuff I want on foldy-arm
  environment.systemPackages = with pkgs; [
    mumble

    dotnet-sdk_10
    omnisharp-roslyn
  ];

  homebrew = {
    casks = [
      "steam"
      "firefox"
      "orbstack"
      "bitwarden"
    ];
  };

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
