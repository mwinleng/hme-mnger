{ config, pkgs, lib, nix-colors, ... }:

{
imports = [
  nix-colors.homeManagerModules.default
];
  home.username = "tuxi";
  home.homeDirectory = "/home/tuxi";

  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
   hypridle
   cbonsai
   brave
   kakoune
   nasm
   hyprlock
   hyprpaper
   hyprpolkitagent
   hyprshade
   grim
   slurp
   gsettings-desktop-schemas
   gnome-themes-extra
   papirus-icon-theme
   bibata-cursors
   nwg-look
   qt6Packages.qt6ct
  ];

  home.file = {
  };

  home.sessionVariables = {
     EDITOR = "helix";
  };

  programs.home-manager.enable = true;

programs.fuzzel.enable = true; # Super+D in the default setting (app launcher)
services.mako.enable = true; # notification daemon
services.polkit-gnome.enable = true; # polkit

qt = {
  enable = true;
  platformTheme.name = "qtct";
  style = {
    name = "kvantum";
  };
};

xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
    [General]
    theme=Catppuccin-Mocha-Blue # Replace with your installed Kvantum theme name
  '';

gtk = {
  enable = true;

  theme = {
    name = "Adwaita-dark";
    package = pkgs.gnome-themes-extra;
  };

  iconTheme = {
    name = "Papirus-Dark";
    package = pkgs.papirus-icon-theme;
  };

  font = {
    name = "Inter";
    size = 11;
  };
};

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package =pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  home.sessionVariables = {
    GTK_THEME = "Adwaita:dark";
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
    QT_STYLE_OVERRIDE = "kvantum";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
  };
  
  programs.helix = {
      enable = true;
  };
  
  programs.git = {
      enable = true;
       settings = {
        user = {
            name = "mwinleng";
            email = "mwindaacelengwe@gmail.com";
          };
    };
  };

  services.hypridle = {
      enable = true;
      settings = {
        general = {
          lock_cmd = "${pkgs.hyprlock}/bin/hyprlock";
          before_sleep_cmd = "loginctl lock-session";
          after_sleep_cmcd = "hyprctl dispatch dpms on";
          };
        
        listener = [
        {
          timeout = 300; # 5 minutes
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 600; # 10 minutes
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
     };
  };
}
