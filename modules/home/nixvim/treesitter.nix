{ pkgs, ... }:

{
  programs.nixvim.plugins.treesitter = {
    enable = true;
    settings.highlight.enable = true;

    grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
      bash
      json
      lua
      make
      markdown
      nix
      python
      regex
      toml
      vim
      vimdoc
      xml
      yaml
    ];
  };
}
