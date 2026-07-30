{ config, pkgs, lib, nix-colors, ... }:

{
imports = [
  nix-colors.homeManagerModules.default
  spicetify-nix.homeManagerModules.spicetify 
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
  programs.spicetify = {
  enable = true;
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

 # services.hypridle = {
 #     enable = true;
 #     settings = {
 #       general = {
 #         lock_cmd = "${pkgs.hyprlock}/bin/hyprlock";
 #         before_sleep_cmd = "loginctl lock-session";
 #         after_sleep_cmcd = "hyprctl dispatch dpms on";
 #         };
 #       
 #       listener = [
 #       {
 #         timeout = 300; # 5 minutes
 #         on-timeout = "loginctl lock-session";
 #       }
 #       {
 #         timeout = 600; # 10 minutes
 #         on-timeout = "hyprctl dispatch dpms off";
 #         on-resume = "hyprctl dispatch dpms on";
 #       }
 #     ];
 #    };
 # };
}
