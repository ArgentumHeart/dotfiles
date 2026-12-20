vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("appearance-tweaks", { clear = true }),
	callback = function()
		vim.api.nvim_set_hl(0, "WinBar", { link = "Normal" })
		vim.api.nvim_set_hl(0, "WinBarNC", { link = "Normal" })
	end,
})

-- One-letter mode indicator for lualine
-- taken from: 
-- https://github.com/nvim-lualine/lualine.nvim/blob/master/examples/cosmicink.lua
local function mode()
	local mode_map = {
		n = 'N', -- Normal mode
		i = 'I', -- Insert mode
		v = 'V', -- Visual mode
		['\22'] = 'V', -- Visual block mode (CTRL-V)
		V = 'V', -- Visual line mode
		c = 'C', -- Command-line mode
		no = 'N', -- Operator-pending mode
		s = 'S', -- Select mode
		S = 'S', -- Select line mode
		ic = 'I', -- Insert mode (completion)
		R = 'R', -- Replace mode
		Rv = 'R', -- Virtual Replace mode
		cv = 'C', -- Command-line mode
		ce = 'C', -- Ex mode
		r = 'R', -- Prompt mode
		rm = 'M', -- More mode
		['r?'] = '?', -- Confirm mode
		['!'] = '!', -- Shell mode
		t = 'T', -- Terminal mode
	}
	local current = vim.api.nvim_get_mode().mode
	-- exact match first, then the mode's first character (e.g. "niI" -> "n"), then the raw code
	return mode_map[current] or mode_map[current:sub(1, 1)] or current
end

return {
	{ "vague-theme/vague.nvim" },
	{ "blazkowolf/gruber-darker.nvim" },
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { 'nvim-tree/nvim-web-devicons' },
		opts = {
			options = {
				theme = 'auto', -- follow the active colorscheme
				globalstatus = true, -- one statusline for the whole screen, not one per window
				component_separators = "│",
				section_separators = "",    -- no arrow shapes between coloured sections
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = mode,
						padding = { left = 0, right = 1 },
					},
				},
				lualine_z = {
					{
						function() return "%l:%v" end,
						padding = { left = 1, right = 0 },
					},
				},
			}
		},
	},
	{
		"mawkler/modicator.nvim",
		event = "VeryLazy",
		opts = {},
	}
}
