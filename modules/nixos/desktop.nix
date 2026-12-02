{ pkgs, ... }:

{
  environment.pathsToLink = [ "/libexec" ];

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };

  hardware.bluetooth.enable = true;

  programs = {
    dconf.enable = true;
    zsh.enable = true;
    i3lock.enable = true;
  };

  services = {
    logind = {
      lidSwitch = "ignore";
      lidSwitchExternalPower = "ignore";
    };

    xserver = {
      enable = true;
      libinput.enable = true;
      dpi = 144;
      desktopManager.xterm.enable = false;
      displayManager.defaultSession = "none+i3";

      windowManager.i3 = {
        enable = true;
        extraPackages = with pkgs; [
          dmenu
          i3status
          i3blocks
        ];
      };
    };

    gvfs.enable = true;
    blueman.enable = true;
    autorandr.enable = true;

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
  };
}
