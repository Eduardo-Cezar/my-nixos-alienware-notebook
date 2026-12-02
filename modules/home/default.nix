{ ... }:

{
  imports = [
    ./packages.nix
    ./shell.nix
    ./kitty.nix
    ./i3.nix
    ./nixvim
  ];

  # Não alterar após a instalação inicial
  home.stateVersion = "25.05";
}
