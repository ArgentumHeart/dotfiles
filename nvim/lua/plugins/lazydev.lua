return {
  "folke/lazydev.nvim",
  ft = "lua", -- load only when a Lua file is opened
  opts = {
    library = {
      -- add vim.uv types only in files that mention vim.uv
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    },
  },
}

