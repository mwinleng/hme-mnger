{ config, lib, ...}:
{
    programs.wezterm = {
	enable = true;
	settings = {
		color_scheme = "Aco (Gogh)";
		font_size = 13;
		hide_tab_bar_if_only_one_tab = true;
		window_padding = {
		left = 0;
		right = 0;
		top = 0;
		bottom = 0;
	    };
        font = lib.generators.mkLuaInline ''wezterm.font("JetBrains Mono")'';
	};
    };
}
