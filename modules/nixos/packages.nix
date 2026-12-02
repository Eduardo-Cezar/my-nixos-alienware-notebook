{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Utilitários básicos e rede
    wget
    git
    sshfs
    btop
    tty-clock

    # Xorg / Áudio / Brilho
    xorg.xinit
    xorg.xf86inputlibinput
    pamixer
    brightnessctl

    # Compilação e hardware
    gnumake
    gcc
    nvidia-container-toolkit
    config.hardware.nvidia.package

    # IDEs e desenvolvimento
    arduino-ide
    (vscode-with-extensions.override {
      vscode = vscode.fhs;
      vscodeExtensions = with vscode-extensions; [
        github.copilot
        github.copilot-chat
      ];
    })
  ];
}
