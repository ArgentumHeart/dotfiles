return {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
        columns = {
            'permissions',
            { 'mtime', format = '%d %b %y  %R' },
            'size',
        },
        win_options = {
            cursorline = true,
            winbar = '%!v:lua.get_oil_winbar()',
        },
        constrain_cursor = "name",
        watch_for_changes = true,

    },
    keys = {
        { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
    },
    init = function()
        function _G.get_oil_winbar()
            local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
            local dir = require("oil").get_current_dir(bufnr)
            local path_offset = 5
            return string.rep(' ', path_offset) .. (dir and vim.fn.fnamemodify(dir, ":~") or vim.api.nvim_buf_get_name(bufnr))
        end
    end,
    -- Optional dependencies
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
}
