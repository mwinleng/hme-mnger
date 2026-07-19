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
   waybar
   brave
   kakoune
   nasm
   hyprlock
   hyprpaper
   hyprpolkitagent
   hyprshade
   swaybg
   grim
   slurp
  ];

  home.file = {
  };

  home.sessionVariables = {
     EDITOR = "helix";
  };

  programs.home-manager.enable = true;

  xdg.configFile."niri/config.kdl".source = ./config.kdl;
  programs.alacritty.enable = true; # Super+T in the default setting (terminal)
programs.fuzzel.enable = true; # Super+D in the default setting (app launcher)
programs.swaylock.enable = true; # Super+Alt+L in the default setting (screen locker)
programs.waybar.enable = true; # launch on startup in the default setting (bar)
services.mako.enable = true; # notification daemon
services.swayidle.enable = true; # idle management daemon
services.polkit-gnome.enable = true; # polkit
  
  programs.helix = {
      enable = true;
      settings = {
        theme = "ataraxia";
      };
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
