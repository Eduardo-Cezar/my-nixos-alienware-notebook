{ ... }:

{
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    # Bloqueio do driver nouveau para evitar conflitos com NVIDIA
    blacklistedKernelModules = [ "nouveau" ];
    extraModprobeConfig = "blacklist nouveau";
    kernelParams = [
      "nvidia-drm.modeset=1"
      "rd.driver.blacklist=nouveau"
    ];
  };
}
