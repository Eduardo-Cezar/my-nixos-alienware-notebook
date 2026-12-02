{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # CLI e utilitários
    ripgrep
    fd
    lazygit
    ranger
    fastfetch
    unzip
    zip
    peaclock
    scrot
    xclip
    antigravity-cli

    # Desenvolvimento e Cloud
    python3
    nodejs
    awscli2
    kind
    kubectl
    github-cli
    github-copilot-cli
    distrobox
    openscad
    dbeaver-bin
    gitkraken
    antigravity-ide-fhs

    # Desktop / Window Manager
    polybar
    rofi
    dunst
    picom
    feh
    flameshot
    pritunl-client

    # Navegadores e mídia
    google-chrome
    qutebrowser
    kdePackages.konqueror
    cool-retro-term
    obs-studio
    mpv
  ];
}
