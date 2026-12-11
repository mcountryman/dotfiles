{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    nerd-fonts.hack

    nerd-fonts.iosevka
    nerd-fonts.iosevka-term
    nerd-fonts.iosevka-term-slab

    nerd-fonts.proggy-clean-tt

    nerd-fonts.departure-mono

    nerd-fonts.space-mono

    # -
  ];
}
