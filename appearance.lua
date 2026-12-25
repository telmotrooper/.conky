local conky_version_at_least = require('conky_version')

local function configure_appearance(config)
	-- Before 1.23, window transparency uses separate ARGB settings.
	if conky_version_at_least(1, 23, 0) then
		config.own_window_color = '#00000000'
	else
		config.own_window_transparent = true
		config.own_window_argb_visual = true
		config.own_window_argb_value = 0
	end

	local text_opacity = 0.1
	-- Before 1.24.3, X11 and Wayland use different text opacity keys.
	if conky_version_at_least(1, 24, 3) then
		config.text_alpha = text_opacity
	elseif os.getenv('XDG_SESSION_TYPE') == 'wayland' then
		config.textalpha = text_opacity
	else
		config.xftalpha = text_opacity
	end
end

return configure_appearance
