{ config, pkgs, lib, nix-colors, ... }:

{
imports = [
  nix-colors.homeManagerModules.default
  ./wezterm.nix
];
  home.username = "tuxi";
  home.homeDirectory = "/home/tuxi";

  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
   swaylock
   hypridle
   swaybg
   cbonsai
   brave
   kakoune
   nasm
   hyprlock
   hyprlauncher
   hyprpaper
   hyprpolkitagent
   hyprshade
   grim
   slurp
   gsettings-desktop-schemas
   gnome-themes-extra
   phinger-cursors
   nwg-look
   qt6Packages.qt6ct
  ];

  home.file = {
  };

  home.sessionVariables = {
     EDITOR = "nvim";
  };

  programs.home-manager.enable = true;
 
    programs.fuzzel = {
	enable = true;
	settings = {
	    main = {
		font = "FiraCode Nerd Font:size=18";
		lines = 5;
		auto-select = true;
	    };
	    colors = {
		background = "14161Be5";
		text = "F5F5F5FF";
		selection-match = "A2D6F9ff";
		match = "A2D6F9ff";
		selection = "4F5258ff";
		selection-text = "F5F5F5FF";
		border = "A1A1A1FF";
	    };
	    border = {
		radius = 0;
		width = 1;
	    };
	};
    };
    services.mako.enable = true; # notification daemon
    services.polkit-gnome.enable = true; # polkit

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package =pkgs.phinger-cursors;
    name = "Phinger";
    size = 24;
  };

  home.sessionVariables = {
    XCURSOR_THEME = "Phinger";
    XCURSOR_SIZE = "24";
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

}
