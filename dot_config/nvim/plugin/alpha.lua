local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

local timer
local step = 1
local interval = 500

local frames = {
	{
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⠙⠲⡆⠀⠀⢠⠖⢦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡶⠚⢷⣤⡀⠀⠀⠀⠀⠀⣠⡶⠛⠻⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣏⠀⣰⠁⠀⡴⠁⠀⣠⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡿⠁⠀⠀⠙⣷⣄⠀⢀⣴⡟⠁⠀⠀⢷⢹⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣀⣀⣀⡈⠉⠙⠋⠀⠮⣄⢀⠜⠁⢀⠔⠙⢦⡀⠀⠀⠀⠀⠀⠀⣾⠃⠀⠠⠶⠚⠛⠛⠛⠛⠋⠀⠀⣀⡀⢸⠈⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣶⡿⠿⠛⠛⠛⠛⠛⠛⠻⠿⣶⣦⣄⡀⠈⠉⣠⠔⠁⠀⣠⠖⠁⠀⠀⠀⠀⠀⢸⣏⡔⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠚⠉⠉⣿⠀⢹⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⡿⠟⠋⠁⣠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢍⠛⢿⣶⣄⠘⢢⣤⣾⠅⠊⠳⣄⠀⠀⠀⠀⢾⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⣠⣾⡿⠋⠀⠀⢠⡾⠁⠀⣀⠀⠀⠀⠀⠀⠀⠰⡄⠀⠑⣄⠙⠻⣷⣄⠈⠣⢀⣠⠔⠋⠀⠀⠀⢠⣿⢠⣶⡆⠀⠀⠀⠀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⣴⡿⠋⠀⠀⠀⢀⡿⠁⡄⠀⣿⠀⠀⠀⠀⠀⡀⠀⣷⡀⠀⠙⣧⡀⠘⢻⣧⡀⠉⠁⠀⠀⠀⠀⢒⡾⠁⠘⠟⠁⠀⠀⠀⠀⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⣼⣿⣡⠀⠀⠀⠀⣼⠃⢰⡇⠀⣿⠀⠀⠀⠀⠀⡇⠀⣿⢿⡤⠤⣿⣷⠊⠉⢻⣷⣀⠀⠀⠀⠀⠀⠉⣧⠀⠀⠀⠀⠃⠀⠀⠀⠈⠉⠠⣍⠀⠀⠀⠀⠀⠀⣸⡇⢀⣤⠶⠛⠛⠻⢦⣄]],
		[[⠀⠀⠀⠀⢠⣿⣿⠏⠀⠀⠀⢰⡿⢠⣾⣇⣠⣿⣶⡇⠀⠀⢉⡧⣷⣯⣈⣿⡄⢻⣿⡇⠀⠀⣙⠻⣷⣦⣄⣀⣀⠀⠸⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⡟⣴⠟⠁⠀⠀⠀⠀⠀⢻]],
		[[⠀⢀⣀⣠⣼⡿⢋⠀⠀⠀⠀⣼⣇⡿⠹⣿⣿⣿⣼⠀⠀⠀⣼⣃⣼⠋⠉⠉⢿⣾⠏⣿⠀⠀⠹⣶⣤⣽⣿⣿⡿⠀⠀⠀⠛⣷⡦⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣤⡴⠞⠋⢠⡟⠀⠀⠀⠀⠀⠀⢀⡾]],
		[[⠐⣿⣿⣿⣿⡶⣾⠀⠀⠀⠀⣿⣿⣁⣀⠙⠁⠛⠛⠛⠛⠛⠛⠋⠹⢖⣫⣤⣼⠿⠂⣿⢰⠀⠀⣿⢿⣏⠉⠁⠀⠀⠀⠀⢰⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠳⣤⡀⢸⠃⠀⠀⠀⠀⢠⡶⠟⠁]],
		[[⠀⠀⠉⢉⣿⠀⣿⠀⢈⠀⠀⣿⡟⠛⠛⢛⣻⣿⡶⠀⠀⠀⠀⠀⠾⠿⠿⠷⢤⣤⠄⣿⠀⢰⠀⢻⡿⣿⠀⠀⠀⠀⠀⠀⣸⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢷⣹⡄⠀⠀⠀⠀⣼⠀⠀⠀]],
		[[⠀⠀⠀⠈⣿⡀⣿⠀⠀⡆⠀⣿⠱⠶⠛⠛⠉⠁⠀⣤⠴⠶⠶⢤⡄⠀⠀⠀⠀⠀⠀⠙⣧⢹⠀⢸⡇⣿⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣇⠀⠀⠀⠀⢹⡄⠀⠀]],
		[[⠀⠀⠀⠀⣿⡇⢹⡄⠀⢱⡀⢻⡇⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⣼⡇⠀⠀⠀⠀⠀⠀⣠⡟⡘⠀⣿⣷⣿⠀⠀⠀⠀⠀⠀⢸⡀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣿⡄⠀⠀⠀⠈⣧⠀⠀]],
		[[⠀⠀⠀⠀⠸⣿⣼⣷⡀⡜⢷⡸⣷⣄⡀⠀⠀⠀⠀⣿⠀⠀⠀⡿⠀⠀⢀⣀⣤⣶⣿⡏⢠⡇⢠⣿⣿⠏⠀⠀⠀⠀⠀⠀⢸⡇⠘⡇⠀⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⢸⣿⠀⠀⠀⠀⢹⡇⠀]],
		[[⠀⠀⠀⠀⠀⠙⠛⢿⣷⡁⠈⣷⣿⣿⡻⠿⠷⣶⣶⣿⣷⣶⣾⡷⠾⠿⠟⠛⠋⠁⣾⣷⣿⣧⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠙⠀⠀⠀⠀⠀⢠⠞⠁⠀⠀⠀⠀⠀⠀⠀⣿⠇⠀⠀⠀⢸⡇⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣦⣿⣿⠿⠷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠛⠛⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⢸⡆⠀⠀⠀⠀⣟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠛⠀⠀⠀⠀⣸⠇⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠛⠛⠀⠀                          ⠀⠀⠀⢸⣿⠀⠀⡇⠀⠀⠀⠀⣿⡀⠀⠀⠀⠀⠀⠀⠀⢀⡇⠀⠀⢀⣴⡟⠁⠀]],
		[[                                         ⠀⠀⠀⠘⠿⠶⢶⢧⣦⣦⡴⢾⣥⣽⣤⣤⣤⣤⣤⣤⡴⣯⡤⠴⠶⠛⠋⠀⠀⠀]],
	},
	{
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀                  ⠀⠀⠀⠀⢠⡶⠚⢷⣤⡀⠀⠀⠀⠀⠀⣠⡶⠛⠻⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀                  ⠀⠀⠀⢠⡿⠁⠀⠀⠙⣷⣄⠀⢀⣴⡟⠁⠀⠀⢷⢹⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣀⣀⣀⡀                 ⠀⠀⠀⣾⠃⠀⠠⠶⠚⠛⠛⠛⠛⠋⠀⠀⣀⡀⢸⠈⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣶⡿⠿⠛⠛⠛⠛⠛⠛⠻⠿⣶⣦⣄⡀            ⠀⠀⢸⣏⡔⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠚⠉⠉⣿⠀⢹⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⡿⠟⠋⠁⣠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢍⠛⢿⣶⣄         ⠀⠀⠀⢾⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⣠⣾⡿⠋⠀⠀⢠⡾⠁⠀⣀⠀⠀⠀⠀⠀⠀⠰⡄⠀⠑⣄⠙⠻⣷⣄      ⠀⠀⠀⢠⣿⢠⣶⡆⠀⠀⠀⠀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⠀⣴⡿⠋⠀⠀⠀⢀⡿⠁⡄⠀⣿⠀⠀⠀⠀⠀⡀⠀⣷⡀⠀⠙⣧⡀⠘⢻⣧⡀  ⠀⠀⠀⠀⢒⡾⠁⠘⠟⠁⠀⠀⠀⠀⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀]],
		[[⠀⠀⠀⠀⠀⣼⣿⣡⠀⠀⠀⠀⣼⠃⢰⡇⠀⣿⠀⠀⠀⠀⠀⡇⠀⣿⢿⡤⠤⣿⣷⠊⠉⢻⣷⣀⠀⠀⠀⠀⠀⠉⣧⠀⠀⠀⠀⠃⠀⠀⠀⠈⠉⠠⣍⠀⠀⠀⠀⠀⠀⣸⡇⢀⣤⠶⠛⠛⠻⢦⣄]],
		[[⠀⠀⠀⠀⢠⣿⣿⠏⠀⠀⠀⢰⡿⢠⣾⣇⣠⣿⣶⡇⠀⠀⢉⡧⣷⣯⣈⣿⡄⢻⣿⡇⠀⠀⣙⠻⣷⣦⣄⣀⣀⠀⠸⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⡟⣴⠟⠁⠀⠀⠀⠀⠀⢻]],
		[[⠀⢀⣀⣠⣼⡿⢋⠀⠀⠀⠀⣼⣇⡿⠹⣿⣿⣿⣼⠀⠀⠀⣼⣃⣼⠋⠉⠉⢿⣾⠏⣿⠀⠀⠹⣶⣤⣽⣿⣿⡿⠀⠀⠀⠛⣷⡦⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣤⡴⠞⠋⢠⡟⠀⠀⠀⠀⠀⠀⢀⡾]],
		[[⠐⣿⣿⣿⣿⡶⣾⠀⠀⠀⠀⣿⣿⣁⣀⠙⠁⠛⠛⠛⠛⠛⠛⠋⠹⢖⣫⣤⣼⠿⠂⣿⢰⠀⠀⣿⢿⣏⠉⠁⠀⠀⠀⠀⢰⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠳⣤⡀⢸⠃⠀⠀⠀⠀⢠⡶⠟⠁]],
		[[⠀⠀⠉⢉⣿⠀⣿⠀⢈⠀⠀⣿⡟⠛⠛⢛⣻⣿⡶⠀⠀⠀⠀⠀⠾⠿⠿⠷⢤⣤⠄⣿⠀⢰⠀⢻⡿⣿⠀⠀⠀⠀⠀⠀⣸⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢷⣹⡄⠀⠀⠀⠀⣼⠀⠀⠀]],
		[[⠀⠀⠀⠈⣿⡀⣿⠀⠀⡆⠀⣿⠱⠶⠛⠛⠉⠁⠀⣤⠴⠶⠶⢤⡄⠀⠀⠀⠀⠀⠀⠙⣧⢹⠀⢸⡇⣿⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣇⠀⠀⠀⠀⢹⡄⠀⠀]],
		[[⠀⠀⠀⠀⣿⡇⢹⡄⠀⢱⡀⢻⡇⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⣼⡇⠀⠀⠀⠀⠀⠀⣠⡟⡘⠀⣿⣷⣿⠀⠀⠀⠀⠀⠀⢸⡀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣿⡄⠀⠀⠀⠈⣧⠀⠀]],
		[[⠀⠀⠀⠀⠸⣿⣼⣷⡀⡜⢷⡸⣷⣄⡀⠀⠀⠀⠀⣿⠀⠀⠀⡿⠀⠀⢀⣀⣤⣶⣿⡏⢠⡇⢠⣿⣿⠏⠀⠀⠀⠀⠀⠀⢸⡇⠘⡇⠀⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⢸⣿⠀⠀⠀⠀⢹⡇⠀]],
		[[⠀⠀⠀⠀⠀⠙⠛⢿⣷⡁⠈⣷⣿⣿⡻⠿⠷⣶⣶⣿⣷⣶⣾⡷⠾⠿⠟⠛⠋⠁⣾⣷⣿⣧⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠙⠀⠀⠀⠀⠀⢠⠞⠁⠀⠀⠀⠀⠀⠀⠀⣿⠇⠀⠀⠀⢸⡇⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣦⣿⣿⠿⠷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠛⠛⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⢸⡆⠀⠀⠀⠀⣟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠛⠀⠀⠀⠀⣸⠇⠀]],
		[[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠛⠛⠀⠀                          ⠀⠀⠀⢸⣿⠀⠀⡇⠀⠀⠀⠀⣿⡀⠀⠀⠀⠀⠀⠀⠀⢀⡇⠀⠀⢀⣴⡟⠁⠀]],
		[[                                         ⠀⠀⠀⠘⠿⠶⢶⢧⣦⣦⡴⢾⣥⣽⣤⣤⣤⣤⣤⣤⡴⣯⡤⠴⠶⠛⠋⠀⠀⠀]],
	},
}
local art = {
	type = "text",
	val = frames[step],
	opts = { position = "center", hl = "Type" },
}

local function button(sc, txt, keybind, keybind_opts)
	local opts = {
		position = "center",
		shortcut = sc,
		cursor = 30,
		width = 30,
		align_shortcut = "right",
		hl_shortcut = "Keyword",
	}
	if keybind then
		keybind_opts = vim.F.if_nil(keybind_opts, { noremap = true, silent = true, nowait = true })
		opts.keymap = { "n", sc, keybind, keybind_opts }
	end

	local function on_press()
		local key = vim.api.nvim_replace_termcodes(keybind or sc .. "<Ignore>", true, false, true)
		vim.api.nvim_feedkeys(key, "t", false)
	end

	return { type = "button", val = txt, on_press = on_press, opts = opts }
end

dashboard.config.layout = {
	{
		type = "group",
		val = {
			art,
			{ type = "padding", val = 2 },
			button("e", "New file", ":enew<CR>"),
			button("f", "Find file", ":Telescope find_files<CR>"),
			button("r", "Recently opened files", ":Telescope oldfiles<CR>"),
			button("g", "Find grep", ":Telescope live_grep<CR>"),
			button("m", "Jump to marks", ":Telescope marks<CR>"),
			{ type = "padding", val = 1 },
			button("q", "Quit", ":q<CR>"),
		},
		opts = { position = "v_center" },
	},
}
dashboard.config.opts = { noautocmd = false, position = "v_center" }

alpha.setup(dashboard.config)

local function stop_timer()
	if not timer then
		return
	end
	if timer and not timer:is_closing() then
		timer:stop()
		timer:close()
	end
	timer = nil
end
local function start_timer()
	if vim.bo.filetype ~= "alpha" then
		return
	end
	stop_timer()
	timer = vim.uv.new_timer()
	if not timer then
		return
	end
	timer:start(
		0,
		interval,
		vim.schedule_wrap(function()
			if vim.bo.filetype ~= "alpha" then
				stop_timer()
				return
			end
			step = step % #frames + 1
			art.val = frames[step]
			pcall(alpha.redraw)
		end)
	)
end

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "VimEnter" }, {
	callback = start_timer,
})
vim.api.nvim_create_autocmd({ "BufLeave" }, {
	callback = stop_timer,
})
vim.api.nvim_create_autocmd({ "FileType" }, {
	callback = function()
		if vim.bo.filetype == "alpha" then
			start_timer()
		end
	end,
})
