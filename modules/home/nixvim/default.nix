{ ... }:

{
  imports = [
    ./ui.nix
    ./neo-tree.nix
    ./treesitter.nix
    ./copilot.nix
  ];

  home.file.".config/nvim/colors/indicium.lua".source = ../../dotfiles/nvim/colors/indicium.lua;

  programs.nixvim = {
    enable = true;
    colorscheme = "indicium";

    opts = {
      number = true;
      relativenumber = true;
      splitright = true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>cc";
        action = "<cmd>CopilotChat<cr>";
        options.desc = "Abrir painel do Copilot Chat";
      }
      {
        mode = "v";
        key = "<leader>ca";
        action = "<cmd>CopilotChatAsk<cr>";
        options.desc = "Perguntar ao Copilot (Visual)";
      }
    ];
  };
}
