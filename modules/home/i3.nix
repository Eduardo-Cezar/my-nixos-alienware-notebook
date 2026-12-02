{ lib, ... }:

{
  xsession = {
    enable = true;
    windowManager.i3.enable = true;
  };

  xdg.configFile."i3/config".source = lib.mkForce ../../dotfiles/i3config;
}
