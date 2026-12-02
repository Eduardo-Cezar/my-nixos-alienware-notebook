{ ... }:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "FiraCode Nerd Font";
      size = 12;
    };

    settings = {
      background_opacity = "0.85";

      # Paleta de cores baseada no brand book da Indicium
      background = "#0a1f2c"; # Deep Navy
      foreground = "#e5e5e5"; # Light Gray
      cursor     = "#4cdc55"; # Vibrant Green

      # Cores básicas (0-7)
      color0 = "#2b2b2b"; # Charcoal
      color1 = "#e06c75";
      color2 = "#4cdc55"; # Vibrant Green
      color3 = "#e5c07b";
      color4 = "#00c8b4"; # Aqua
      color5 = "#c678dd";
      color6 = "#00c8b4"; # Aqua
      color7 = "#e5e5e5"; # Light Gray

      # Cores brilhantes (8-15)
      color8  = "#343434"; # Ash Gray
      color9  = "#e06c75";
      color10 = "#4cdc55";
      color11 = "#e5c07b";
      color12 = "#00c8b4";
      color13 = "#c678dd";
      color14 = "#00c8b4";
      color15 = "#ffffff";
    };
  };
}
