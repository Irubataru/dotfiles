local wk = require("which-key")

wk.add({
  -- Better up/down
  { "j", "v:count == 0 ? 'gj' : 'j'", desc = "Down", mode = { "n", "x" }, expr = true },
  { "<Down>", "v:count == 0 ? 'gj' : 'j'", desc = "Down", mode = { "n", "x" }, expr = true },
  { "k", "v:count == 0 ? 'gk' : 'k'", desc = "Up", mode = { "n", "x" }, expr = true },
  { "<Up>", "v:count == 0 ? 'gk' : 'k'", desc = "Up", mode = { "n", "x" }, expr = true },

  {
    "<leader>w",
    group = "window",
    {
      -- Move to window using <ctrl> hjkl keys
      {
        "<C-h>",
        function()
          require("smart-splits").move_cursor_left()
        end,
        desc = "Go to left window",
        remap = true,
      },
      {
        "<C-j>",
        function()
          require("smart-splits").move_cursor_down()
        end,
        desc = "Go to lower window",
        remap = true,
      },
      {
        "<C-k>",
        function()
          require("smart-splits").move_cursor_up()
        end,
        desc = "Go to upper window",
        remap = true,
      },
      {
        "<C-l>",
        function()
          require("smart-splits").move_cursor_right()
        end,
        desc = "Go to right window",
        remap = true,
      },

      -- Resize window using <ctrl> arrow keys
      {
        "<C-Up>",
        function()
          require("smart-splits").resize_up()
        end,
        desc = "Resize up",
        remap = true,
      },
      {
        "<C-Down>",
        function()
          require("smart-splits").resize_down()
        end,
        desc = "Resize down",
        remap = true,
      },
      {
        "<C-Left>",
        function()
          require("smart-splits").resize_left()
        end,
        desc = "Resize left",
        remap = true,
      },
      {
        "<C-Right>",
        function()
          require("smart-splits").resize_right()
        end,
        desc = "Resize right",
        remap = true,
      },
    },
  },
  {
    "<leader>b",
    group = "buffer",
    {
      { "]b", "<cmd>bnext<cr>", desc = "Next buffer" },
      { "[b", "<cmd>bprevious<cr>", desc = "Previous buffer" },
      { "<leader>bb", "<cmd>e #<cr>", desc = "Switch to other buffer" },
      {
        "<leader>bd",
        function()
          require("snacks").bufdelete.delete(vim.v.count)
        end,
        desc = "Delete buffer",
      },
      {
        "<leader>bo",
        function()
          require("snacks").bufdelete.other()
        end,
        desc = "Delete other buffers",
      },
    },
  },
  {
    "<leader>u",
    group = "toggle",
    {
      {
        "<leader>ur",
        "<cmd>nohlsearch<bar>diffupdate<bar>normal! <C-L><cr>",
        desc = "Redraw / clear hlsearch / diff update",
      },
    },
  },
  {
    "]",
    group = "next",
    {
      {
        "]d",
        function()
          vim.diagnostic.jump({ count = vim.v.count1 })
        end,
        desc = "Goto next diagnostic",
      },
      {
        "]e",
        function()
          vim.diagnostic.jump({
            severity = vim.diagnostic.severity.ERROR,
            count = vim.v.count1,
          })
        end,
        desc = "Goto next error",
      },
      {
        "]w",
        function()
          vim.diagnostic.jump({
            severity = vim.diagnostic.severity.WARN,
            count = vim.v.count1,
          })
        end,
        desc = "Goto next warning",
      },
    },
  },
  {
    "[",
    group = "previous",
    {
      {
        "[d",
        function()
          vim.diagnostic.jump({ count = -vim.v.count1 })
        end,
        desc = "Goto previous diagnostic",
      },
      {
        "[e",
        function()
          vim.diagnostic.jump({
            severity = vim.diagnostic.severity.ERROR,
            count = -vim.v.count1,
          })
        end,
        desc = "Goto previous error",
      },
      {
        "[w",
        function()
          vim.diagnostic.jump({
            severity = vim.diagnostic.severity.WARN,
            count = -vim.v.count1,
          })
        end,
        desc = "Goto previous warning",
      },
    },
  },
  {
    "<leader>f",
    group = "find",
    {
      {
        "<leader>fi",
      },
    },
  },
})

local snacks = Snacks

snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
snacks.toggle
  .option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
  :map("<leader>uc")
snacks.toggle.diagnostics():map("<leader>ud")
snacks.toggle.inlay_hints():map("<leader>uh")
snacks.toggle.indent():map("<leader>ui")
snacks.toggle.dim():map("<leader>uD")
snacks.toggle.zoom():map("<leader>uz")
snacks.toggle.scroll():map("<leader>uS")
snacks.toggle.profiler():map("<leader>uP")
snacks.toggle.profiler_highlights():map("<leader>up")

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    for k, v in pairs({
      print = function(...)
        Snacks.debug.inspect(...)
        return ...
      end,
    }) do
      vim[k] = v
    end
  end,
})

-- Clear search and stop snippet on escape
-- vim.keymap.set({ "i", "n", "s" }, "<esc>", function()
--   vim.cmd("noh")
--   LazyVim.cmp.actions.snippet_stop()
--   return "<esc>"
-- end, { expr = true, desc = "Escape and Clear hlsearch" })

-- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
-- vim.keymap.set("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
-- vim.keymap.set("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
-- vim.keymap.set("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
-- vim.keymap.set("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
-- vim.keymap.set("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
-- vim.keymap.set("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- Add undo break-points:
-- vim.keymap.set("i", ",", ",<c-g>u")
-- vim.keymap.set("i", ".", ".<c-g>u")
-- vim.keymap.set("i", ";", ";<c-g>u")

--keywordprg
-- vim.keymap.set("n", "<leader>K", "<cmd>norm! K<cr>", { desc = "Keywordprg" })

-- better indenting
-- vim.keymap.set("x", "<", "<gv")
-- vim.keymap.set("x", ">", ">gv")

-- Autocomplete
vim.keymap.set("i", "<C-T>", function()
  vim.print("Mis-click")
end)

-- commenting
vim.keymap.set("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Below" })
vim.keymap.set("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Above" })

-- lazy
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- new file
vim.keymap.set("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

-- location list
vim.keymap.set("n", "<leader>xl", function()
  local success, err = pcall(vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 and vim.cmd.lclose or vim.cmd.lopen)
  if not success and err then
    vim.notify(err, vim.log.levels.ERROR)
  end
end, { desc = "Location List" })

-- quickfix list
vim.keymap.set("n", "<leader>xq", function()
  local success, err = pcall(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and vim.cmd.cclose or vim.cmd.copen)
  if not success and err then
    vim.notify(err, vim.log.levels.ERROR)
  end
end, { desc = "Quickfix List" })

vim.keymap.set("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
vim.keymap.set("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })

-- formatting
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  -- TODO: formatting
end, { desc = "Format" })

-- diagnostic
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

-- stylua: ignore start

-- toggle options
-- LazyVim.format.snacks_toggle():map("<leader>uf")
-- LazyVim.format.snacks_toggle(true):map("<leader>uF")

if vim.lsp.inlay_hint then
  Snacks.toggle.inlay_hints():map("<leader>uh")
end

wk.add({{"<leader>g", group = "git"}})
vim.keymap.set("n", "<leader>gL", function() Snacks.picker.git_log() end, { desc = "Git Log (cwd)" })
vim.keymap.set("n", "<leader>gb", function() Snacks.picker.git_log_line() end, { desc = "Git Blame Line" })
vim.keymap.set("n", "<leader>gf", function() Snacks.picker.git_log_file() end, { desc = "Git Current File History" })
vim.keymap.set("n", "<leader>gl", function() Snacks.picker.git_log({ cwd = LazyVim.root.git() }) end, { desc = "Git Log" })
vim.keymap.set({ "n", "x" }, "<leader>gB", function() Snacks.gitbrowse() end, { desc = "Git Browse (open)" })
vim.keymap.set({"n", "x" }, "<leader>gY", function()
  Snacks.gitbrowse({ open = function(url) vim.fn.setreg("+", url) end, notify = false })
end, { desc = "Git Browse (copy)" })


-- highlights under cursor
vim.keymap.set("n", "<leader>ui", vim.show_pos, { desc = "Inspect Pos" })
vim.keymap.set("n", "<leader>uI", function() vim.treesitter.inspect_tree() vim.api.nvim_input("I") end, { desc = "Inspect Tree" })

-- LazyVim Changelog
vim.keymap.set("n", "<leader>L", function() LazyVim.news.changelog() end, { desc = "LazyVim Changelog" })

-- floating terminal
vim.keymap.set("n", "<leader>fT", function() Snacks.terminal() end, { desc = "Terminal (cwd)" })
vim.keymap.set("n", "<leader>ft", function() Snacks.terminal(nil, { cwd = LazyVim.root() }) end, { desc = "Terminal (Root Dir)" })
vim.keymap.set("n", "<c-/>",      function() Snacks.terminal(nil, { cwd = LazyVim.root() }) end, { desc = "Terminal (Root Dir)" })
vim.keymap.set("n", "<c-_>",      function() Snacks.terminal(nil, { cwd = LazyVim.root() }) end, { desc = "which_key_ignore" })

-- Terminal Mappings
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Enter Normal Mode" })
vim.keymap.set("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Go to Left Window" })
vim.keymap.set("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Go to Lower Window" })
vim.keymap.set("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Go to Upper Window" })
vim.keymap.set("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Go to Right Window" })
vim.keymap.set("t", "<C-/>", "<cmd>close<cr>", { desc = "Hide Terminal" })
vim.keymap.set("t", "<c-_>", "<cmd>close<cr>", { desc = "which_key_ignore" })

-- windows
vim.keymap.set("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
vim.keymap.set("n", "<leader>|", "<C-W>v", { desc = "Split Window Right", remap = true })
vim.keymap.set("n", "<leader>wd", "<C-W>c", { desc = "Delete Window", remap = true })
Snacks.toggle.zoom():map("<leader>wm"):map("<leader>uZ")
Snacks.toggle.zen():map("<leader>uz")

-- tabs
vim.keymap.set("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
vim.keymap.set("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
vim.keymap.set("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
vim.keymap.set("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
vim.keymap.set("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
vim.keymap.set("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
vim.keymap.set("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- lua
-- vim.keymap.set({"n", "x"}, "<localleader>r", function() Snacks.debug.run() end, { desc = "Run Lua", ft = "lua" })

-- folds
vim.keymap.set("n", "<leader>zc", "<cmd>set foldlevel=0<cr>", {desc = "Close all folds"})
vim.keymap.set("n", "<leader>zo", "<cmd>set foldlevel=99<cr>", {desc = "Open all folds"})

-- unimpaired
vim.keymap.set("n", "[<space>", function()
  local repeated = vim.fn["repeat"]({ "" }, vim.v.count1)
  local line = vim.api.nvim_win_get_cursor(0)[1]
  vim.api.nvim_buf_set_lines(0, line - 1, line - 1, true, repeated)
end, {desc ="Insert blank lines above"})

vim.keymap.set("n", "]<space>", function()
    local repeated = vim.fn["repeat"]({ "" }, vim.v.count1)
    local line = vim.api.nvim_win_get_cursor(0)[1]
    vim.api.nvim_buf_set_lines(0, line, line, true, repeated)
end, {desc = "Insrt blank lines below"})
