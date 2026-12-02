{ pkgs, username, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/nvidia.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/virtualization.nix
    ../../modules/nixos/packages.nix
  ];

  # Fuso horário e idioma
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";

  # Flakes e pacotes não-livres
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # Segurança e permissões
  security.polkit.enable = true;

  # Usuário principal
  users = {
    users.${username} = {
      isNormalUser = true;
      description = username;
      extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" "dialout" ];
      group = username;
      shell = pkgs.zsh;
    };
    groups.${username} = { };
  };

  # Não alterar após a instalação inicial
  system.stateVersion = "25.05";
}
