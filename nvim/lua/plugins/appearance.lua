return {
	{ "vague-theme/vague.nvim" },
	{ "blazkowolf/gruber-darker.nvim" },
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { 'nvim-tree/nvim-web-devicons' },
		opts = {
			options = {
				theme = 'auto', -- follow the active colorscheme
			},
		},
	},
	{
		"mawkler/modicator.nvim",
		event = "VeryLazy",
		opts = {},
	}
}
