{ ... }:

{
  programs.nixvim = {
    colorschemes.catppuccin.enable = true;

    plugins = {
      nui.enable = true;
      web-devicons.enable = true;
      lualine.enable = true;

      dressing = {
        enable = true;
        settings.select.backend = [ "builtin" ];
      };

      indent-blankline = {
        enable = true;
        settings = {
          exclude = {
            buftypes = [
              "terminal"
              "quickfix"
            ];
            filetypes = [
              ""
              "checkhealth"
              "help"
              "lspinfo"
              "packer"
              "TelescopePrompt"
              "TelescopeResults"
              "yaml"
            ];
          };
          indent.char = "│";
          scope = {
            show_end = false;
            show_exact_scope = true;
            show_start = false;
          };
        };
      };
    };
  };
}
