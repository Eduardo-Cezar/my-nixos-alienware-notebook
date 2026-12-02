{ pkgs, ... }:

{
  programs.nixvim.plugins = {
    copilot-lua = {
      enable = true;
      settings = {
        copilot_node_command = "${pkgs.nodejs}/bin/node";
        suggestion.enabled = false;
        panel.enabled = false;
      };
    };

    copilot-chat = {
      enable = true;
      settings = {
        model = "gpt-5.1";
        question_header = "## User ";
        answer_header = "## Copilot ";
        error_header = "## Error ";
        auto_follow_cursor = false;
        show_help = false;

        window = {
          layout = "vertical";
          width = 0.4;
          relative = "editor";
        };

        mappings = {
          close = {
            insert = "<C-c>";
            normal = "q";
          };
          complete = {
            detail = "Use @<Tab> or /<Tab> for options.";
            insert = "<Tab>";
          };
        };

        prompts = {
          Explain = "Please explain how the following code works.";
          Review = "Please review the following code and provide suggestions for improvement.";
          Tests = "Please explain how the selected code works, then generate unit tests for it.";
        };
      };
    };
  };
}
