do
	vim.g.mapleader		 = " "
	vim.g.maplocalleader = " "
	vim.g.have_nerd_font = true

	require("vim._core.ui2").enable({})

	vim.o.number         = true     --
	vim.o.relativenumber = true     --
	vim.o.showmode       = false    -- lualine replaces this
	vim.o.mouse          = "a"      -- mouse mode for whatever potential needs
	vim.o.undofile       = true     -- undo survives editor restart
	vim.o.ignorecase     = true     -- case-insensitive search
	vim.o.smartcase      = true     --
	vim.o.scrolloff		 = 5		-- minimal amount of lines to show below or above the cursor
	vim.o.updatecount    = 0        -- frantic :w enjoyer doesn't need swap files
	vim.o.updatetime     = 0        --

	vim.o.expandtab      = true     -- insert spaces instead of tab characters
	vim.o.shiftwidth     = 4        -- indent step
	vim.o.tabstop        = 4        -- width a real tab is displayed at
	vim.o.softtabstop    = 4        -- Tab / Backspace move by 4 spaces

	vim.o.autoread       = true     -- autoupdate on external changes	

	vim.o.signcolumn     = "yes"    -- first column always visible (git + diagnostic marks)
	vim.o.cursorline     = true
	vim.o.number         = true
	vim.o.termguicolors  = true
	vim.o.statuscolumn   = "%s%=%{v:relnum ? v:relnum : v:lnum} "

	require("core.lazy")

	vim.diagnostic.config({
		update_in_insert = false,
		severity_sort = true,
		float = { border = "rounded", source = "if_many" },
		underline = { severity = { min = vim.diagnostic.severity.WARN } },

		virtual_text = true,   -- message at the end of the line
		virtual_lines = false, -- message on its own line(s) underneath

		-- open the float automatically when jumping with [d and ]d
		jump = {
			on_jump = function(_, bufnr)
				vim.diagnostic.open_float({
					bufnr = bufnr,
					scope = "cursor",
					focus = false,
				})
			end,
		},
	})

	vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

	vim.cmd.colorscheme("gruber-darker")
	vim.lsp.enable("lua_ls")
end
