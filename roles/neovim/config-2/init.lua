vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

local lazy_path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

vim.opt.rtp:prepend(lazy_path)

require("lazy").setup({
  {
    "settings",
    virtual = true,
    lazy = false,
    config = function()
      require("irubataru.settings")
    end,
  },
  {
    "autocmds",
    lazy = false,
    virtual = true,
    config = function()
      require("irubataru.autocmds")
    end,
  },
  {
    "keymaps",
    event = "VeryLazy",
    virtual = true,
    config = function()
      require("irubataru.keymaps")
    end,
  },
  { import = "plugins.editor" },
  { import = "plugins.ui" },
}, {
  defaults = {
    lazy = true,
    version = false,
  },
  install = {
    colorscheme = { "kanagawa", "tokyonight" },
  },
  checker = {
    enabled = true,
    notify = false,
  },
  -- diff = {
  --   cmd = "diffview.nvim",
  -- },
  ui = {
    border = "rounded",
  },
  performance = {
    rtp = {
      -- disable some rtp plugins
      disabled_plugins = {
        "gzip",
        "matchit",
        "matchparen",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
        "man",
        "spellfile",
      },
    },
  },
})
