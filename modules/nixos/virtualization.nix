{ pkgs, ... }:

{
  virtualisation = {
    docker = {
      enable = true;
      daemon.settings = {
        runtimes.nvidia.path = "${pkgs.nvidia-container-toolkit}/bin/nvidia-container-runtime";
      };
    };

    waydroid.enable = true;
  };
}
