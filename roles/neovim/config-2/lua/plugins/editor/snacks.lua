return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      local snacks = require("snacks")

      snacks.setup({
        bufdelete = { enabled = true },
        dashboard = {
          enabled = true,
        },
        profiler = { enabled = true },
        toggle = { enabled = true },
      })
    end,
  },
}
