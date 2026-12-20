return {
    -- All changed files in one scrolling buffer
    {
        "martindur/zdiff.nvim",
        cmd = "Zdiff",
        keys = {
            { "<leader>zd", "<cmd>Zdiff<cr>",      desc = "[Z]diff uncommitted changes" },
            { "<leader>zD", "<cmd>Zdiff main<cr>", desc = "[Z]diff against main" },
        },
        -- zdiff ships no mappings for its diff buffer, so define them when one opens
        init = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "zdiff",
                group = vim.api.nvim_create_augroup("zdiff-keymaps", { clear = true }),
                callback = function(event)
                    local function map(keys, action, desc)
                        vim.keymap.set("n", keys, action, { buf = event.buf, silent = true, desc = desc })
                    end

                    map("<CR>", "<cmd>ZdiffOpen<cr>", "Zdiff: open source line")
                    map("<Tab>", "<cmd>ZdiffToggle<cr>", "Zdiff: expand / collapse file")
                    map("R", "<cmd>ZdiffRefresh<cr>", "Zdiff: refresh")
                    map("q", "<cmd>bdelete<cr>", "Zdiff: close")
                    map("m", function()
                        -- switch between uncommitted changes and comparison against main
                        vim.cmd(vim.b.zdiff.base == "" and "Zdiff main" or "Zdiff")
                    end, "Zdiff: toggle uncommitted / vs main")
                end,
            })
        end,
    },

    -- Review comments on code, exported for an AI assistant or a GitHub review
    {
        "smnatale/remark.nvim",
        lazy = false,
        keys = {
            { "<leader>rr", "<cmd>RemarkComment<cr>",  mode = { "n", "x" }, desc = "[R]ema[r]k comment on line / selection" },
            { "<leader>rf", "<cmd>RemarkComment!<cr>", desc = "[R]emark comment on whole [F]ile" },
            { "<leader>rv", "<cmd>RemarkView<cr>",     desc = "[R]emark [V]iew all comments" },
            { "<leader>rj", "<cmd>RemarkComments<cr>", desc = "[R]emark [J]ump to a comment" },
            { "<leader>re", "<cmd>RemarkEdit<cr>",     desc = "[R]emark [E]dit comment" },
            { "<leader>rx", "<cmd>RemarkDelete<cr>",   desc = "[R]emark delete comment" },
            { "<leader>rd", "<cmd>RemarkDone<cr>",     desc = "[R]emark [D]one: copy to clipboard" },
        },
        opts = {},
    },

    -- Hunk keys for gitsigns (the plugin and its signs are set up in git.lua; lazy merges both)
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            on_attach = function(bufnr)
                local gitsigns = require("gitsigns")
                local function map(mode, keys, action, desc)
                    vim.keymap.set(mode, keys, action, { buf = bufnr, desc = desc })
                end

                -- Navigation (falls back to the built-in keys inside a diff window)
                map("n", "]c", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ "]c", bang = true })
                    else
                        gitsigns.nav_hunk("next")
                    end
                end, "Jump to next git [c]hange")
                map("n", "[c", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ "[c", bang = true })
                    else
                        gitsigns.nav_hunk("prev")
                    end
                end, "Jump to previous git [c]hange")

                -- Hunk actions
                map("v", "<leader>gs", function() gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "git [s]tage hunk")
                map("v", "<leader>gr", function() gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "git [r]eset hunk")
                map("n", "<leader>gs", gitsigns.stage_hunk, "git [s]tage hunk")
                map("n", "<leader>gr", gitsigns.reset_hunk, "git [r]eset hunk")
                map("n", "<leader>gS", gitsigns.stage_buffer, "git [S]tage buffer")
                map("n", "<leader>gR", gitsigns.reset_buffer, "git [R]eset buffer")
                map("n", "<leader>gp", gitsigns.preview_hunk, "git [p]review hunk")
                map("n", "<leader>gi", gitsigns.preview_hunk_inline, "git preview hunk [i]nline")
                map("n", "<leader>gb", function() gitsigns.blame_line({ full = true }) end, "git [b]lame line")
                map("n", "<leader>gd", gitsigns.diffthis, "git [d]iff against index")
                map("n", "<leader>gD", function() gitsigns.diffthis("~") end, "git [D]iff against last commit")
                map("n", "<leader>gQ", function() gitsigns.setqflist("all") end, "git hunk [Q]uickfix list (all files in repo)")
                map("n", "<leader>gq", gitsigns.setqflist, "git hunk [q]uickfix list (this file)")

                -- Toggles
                map("n", "<leader>tb", gitsigns.toggle_current_line_blame, "[T]oggle git show [b]lame line")
                map("n", "<leader>tw", gitsigns.toggle_word_diff, "[T]oggle git intra-line [w]ord diff")

                -- Text object
                map({ "o", "x" }, "ih", gitsigns.select_hunk, "text object [i]nside [h]unk")
            end,
        },
    },
}
