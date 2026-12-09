# Fix helix build failure.
#
# Helix fetches every tree-sitter grammar live (builtins.fetchTree, no hash)
# from the source pinned in its languages.toml. The `gotmpl` grammar points at
# `dannylongeuay/tree-sitter-go-template`, whose repo has been deleted from
# GitHub, so the fetch 404s and the whole build fails (even on 25.07.1).
#
# `ngalaiko/tree-sitter-go-template` is a fork with the identical commit, so we
# override just that one grammar's source to point at it.
_final: prev: {
  helix = prev.helix.override {
    grammarOverlays = [
      (_gfinal: gprev: {
        gotmpl = gprev.gotmpl.overrideAttrs (_: {
          src = builtins.fetchTree {
            type = "github";
            owner = "ngalaiko";
            repo = "tree-sitter-go-template";
            rev = "395a33e08e69f4155156f0b90138a6c86764c979";
          };
        });
      })
    ];
  };
}
