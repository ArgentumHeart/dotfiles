return {
	-- Formatting: <leader>f formats the file in normal mode, the selection in visual mode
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

	-- Split a one-line block into indented lines, or join it back into one line
	{
		"Wansmer/treesj",
		keys = {
			{ "<leader>m", function() require("treesj").toggle() end, desc = "Split / join block" },
		},
		opts = { use_default_keymaps = false },
	},

	-- Match the indentation a file already uses
	{ "NMAC427/guess-indent.nvim", opts = {} },
}
