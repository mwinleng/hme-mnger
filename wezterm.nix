{ config, lib, ...}:
{
    programs.wezterm = {
	enable = true;
	settings = {
		hide_tab_bar_if_only_one_tab = true;
		window_padding = {
		left = 0;
		right = 0;
		top = 0;
		bottom = 0;
	    };
	 };
	extraConfig = ''
		return {
		font = wezterm.font("JetbrainsMono"),
		font_size = 16.0,
		color_scheme = 'Black Metal (Dark Funeral) (base16)',  
		text_background_opacity = 0.3,
		initial_cols = 120,
		initial_rows = 28,
		}
	    '';
	};
}
