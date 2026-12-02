{ ... }:

{
  programs.nixvim.plugins.neo-tree = {
    enable = true;
    closeIfLastWindow = true;
    popupBorderStyle = "rounded";

    extraOptions.window = {
      position = "left";
      width = 30;
    };

    filesystem = {
      useLibuvFileWatcher = true;
      hijackNetrwBehavior = "open_default";
      filteredItems = {
        visible = true;
        hideDotfiles = false;
        hideGitignored = false;
        hideHidden = false;
      };
    };
  };
}
