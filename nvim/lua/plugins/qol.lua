return {
    {
        "folke/which-key.nvim",
        lazy = false,
        keys = {
            { "<leader>?", function() require("which-key").show() end, desc = "Show all keymaps" },
        },
        opts = {
            -- Delay between pressing a key and opening which-key (milliseconds)
            delay = 200,
            icons = { mappings = vim.g.have_nerd_font },
            -- Document existing key chains
            spec = {
                { '<leader>s', group = '[S]earch',    mode = { 'n', 'v' } },
                { '<leader>t', group = '[T]oggle' },
                { '<leader>r', group = '[R]emark',    mode = { 'n', 'v' } },
                { '<leader>g', group = '[G]it',       mode = { 'n', 'v' } },
                { '<leader>z', group = '[Z]diff' },
                { 'gr',        group = 'LSP Actions', mode = { 'n' } },
            },
        }
    },
    { "j-hui/fidget.nvim",       opts = {} },
    -- { "nvim-mini/mini.ai", version = false, opts = {} },
    { "nvim-mini/mini.pairs",    version = false, opts = {} },
    { "nvim-mini/mini.surround", version = false, opts = {} },
    { "nvim-mini/mini.jump",     version = false, opts = {} },
}
