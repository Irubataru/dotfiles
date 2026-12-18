return {
  {
    "nvim-mini/mini.surround",
    opts = {
      mappings = {
        add = "S",
        delete = "ds",
        replace = "cs",
      },
    },
    keys = {
      { "S", desc = "Add surrounding", mode = { "n", "x" } },
      { "ds", desc = "Delete surrounding" },
      { "cs", desc = "Replace surrounding" },
    },
  },
}
