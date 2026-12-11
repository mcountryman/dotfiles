{ pkgs, ... }:
{
  programs.helix.languages = {
    language = [
      {
        name = "c-sharp";

        auto-format = true;
        formatter = {
          command = "${pkgs.csharpier}";
          args = [ "format" ];
        };

        language-servers = [
          "spellcheck"
          "omnisharp"
        ];
      }
    ];
  };
}
