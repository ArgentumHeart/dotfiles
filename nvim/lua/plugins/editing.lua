return {
	{
		"stevearc/conform.nvim",
		cmd = "ConformInfo",
		keys = {
			{
				"<leader>f",
				function() require("conform").format({ async = true }) end,
				mode = { "n", "v" },
				desc = "[F]ormat file / selection",
			},
		},
		opts = {
			notify_on_error = true,
			-- no formatter listed for a filetype -> ask its language server instead
			default_format_opts = { lsp_format = "fallback" },
			formatters_by_ft = {
				rust = { "rustfmt" },
			},
		},
	},
	{
		"Wansmer/treesj",
		keys = {
			{ "<leader>m", function() require("treesj").toggle() end, desc = "Split / join block" },
		},
		opts = { use_default_keymaps = false },
	},
	{ "NMAC427/guess-indent.nvim", opts = {} },
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local parsers = {
				"bash",
				"c",
				"html",
				"javascript",
				"rust",
				"tsx",
				"typescript",
				"zig",
			}
			require("nvim-treesitter").install(parsers)
			-- turn on treesitter highlighting wherever a parser exists
			vim.api.nvim_create_autocmd("FileType", {
				callback = function() pcall(vim.treesitter.start) end,
			})
		end,
	},
}
