{ pkgs, ... }:
{
  home.packages = with pkgs; [
    clippy

    wgsl-analyzer
  ];

  programs.helix.languages = {
    language = [
      {
        name = "wgsl";
        auto-format = true;
        indent = {
          tab-width = 2;
          unit = " ";
        };
        language-servers = [

          "spellcheck"
          "wgsl-analyzer"
        ];
      }
      {
        name = "wesl";
        auto-format = true;
        indent = {
          tab-width = 2;
          unit = " ";
        };

        grammar = "wesl";
        language-servers = [

          "spellcheck"
          "wgsl-analyzer"
        ];
      }
    ];

    grammar = [
      {
        name = "wesl";
        source = {
          git = "https://github.com/webgpu-tools/tree-sitter-wesl";
          rev = "3fa2b96bf5c217dae9bf663e2051fcdad0762c19";
        };
      }
    ];
    #     [[grammar]]
    # name = "wesl"
    # source = { git = "https://github.com/wgsl-tooling-wg/tree-sitter-wesl", rev = "94ee6122680ef8ce2173853ca7c99f7aaeeda8ce" }
  };
}
