local icons = require("irubataru.ui.icons")

vim.o.cmdheight = 0
vim.o.scrolloff = 16

vim.o.shell = "fish"

vim.o.termguicolors = true

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "auto"

vim.o.shortmess = "filnxoOCFIsw"
vim.o.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode

vim.o.wrap = false -- Disable line wrap
vim.o.autoread = true -- Read files again when changed outside neovim
vim.o.showtabline = 2 -- Always show tabpage labels
vim.o.laststatus = 3 -- global statusline

vim.o.swapfile = true
vim.o.backup = false
vim.o.undofile = true

vim.o.hlsearch = false
vim.o.incsearch = true
vim.o.cursorline = true -- Enable highlighting of the current line
vim.o.cursorlineopt = "number"

vim.o.modeline = false

vim.o.timeout = true
vim.o.timeoutlen = 250

vim.o.updatetime = 500
vim.o.mousemodel = "extend"
vim.o.mousetime = 200
vim.o.mousemoveevent = true

vim.o.conceallevel = 3
vim.o.confirm = true

vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.o.foldopen = "block,mark,percent,quickfix,search,tag,undo"
vim.o.foldmethod = "expr"

vim.o.foldtext = ""

-- vim.api.nvim_create_autocmd("User", {
--   once = true,
--   pattern = "VeryLazy",
--   callback = function()
--     -- just to keep treesitter lazy-loaded
--     vim.o.foldexpr = "v:lua.require'willothy.ui.foldexpr'()"
--   end,
-- })

vim.o.syntax = "off"

vim.o.splitkeep = "screen"

-- Pcall to avoid errors on older versions of nvim
vim.o.smoothscroll = true

vim.o.mousescroll = "ver:1,hor:6"

vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = true

vim.o.winborder = "none"

vim.opt.fillchars = {
  horiz = "─",
  horizup = "┴",
  horizdown = "┬",
  vert = "│",
  vertleft = "┤",
  vertright = "├",
  verthoriz = "┼",
  fold = "⠀",
  eob = " ",
  diff = "┃",
  msgsep = " ",
  foldsep = " ",
  foldclose = icons.fold.closed,
  foldopen = icons.fold.open,
}

vim.o.clipboard = "unnamedplus"

-- Locally, nvim picks wl-copy or pbcopy itself. Over ssh, copy with OSC 52
-- but paste from the unnamed register: an OSC 52 paste waits on a terminal
-- round-trip (yanky reads the clipboard at startup), and not every terminal
-- answers. yanky recognises this provider by its name.
if vim.env.SSH_TTY then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function paste()
    return {
      vim.fn.split(vim.fn.getreg(""), "\n"),
      vim.fn.getregtype(""),
    }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
