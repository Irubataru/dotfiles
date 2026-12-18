local icons = {}

icons.kinds = {
  Method = " ",
  Function = "󰡱 ",
  Constructor = " ",
  Field = " ",
  Variable = " ",
  Class = " ",
  Property = " ",
  Interface = " ",
  Enum = " ",
  EnumMember = " ",
  Reference = " ",
  Struct = " ",
  Event = " ",
  Constant = "󰏿 ",
  Keyword = " ",

  Module = "󰏗 ",
  Package = "󰏗 ",
  Namespace = "󰅩 ",

  Unit = " ",
  Value = "󰎠 ",
  String = " ",
  Number = "󰎠 ",
  Boolean = " ",
  Array = " ",
  Object = " ",
  Key = "󱕵 ",
  Null = " ",

  Text = " ",
  Snippet = " ",
  Color = "󰏘 ",
  File = "󰈮 ",
  Folder = "󰉋 ",
  Operator = " ",
  TypeParameter = " ",
  Copilot = " ",
  Cody = " ",
  Supermaven = " ",
}

icons.diagnostics = {
  errors = "󰞏", --
  warnings = "", -- "",--
  hints = "󱐌", --"󰮔", -- 󱐌
  info = "",
}
icons.diagnostics.Error = icons.diagnostics.errors
icons.diagnostics.Warn = icons.diagnostics.warnings
icons.diagnostics.Hint = icons.diagnostics.hints
icons.diagnostics.Info = icons.diagnostics.info

icons.lsp = {
  action_hint = "",
}

icons.git = {
  diff = {
    added = "",
    modified = "󰆗",
    removed = "",
  },
  signs = {
    bar = "┃",
    untracked = "•",
  },
  branch = "",
  copilot = "",
  copilot_err = "",
  copilot_warn = "",
}

icons.dap = {
  breakpoint = {
    conditional = "",
    data = "",
    func = "",
    log = "",
    unsupported = "",
  },
  action = {
    continue = "",
    coverage = "",
    disconnect = "",
    line_by_line = "",
    pause = "",
    rerun = "",
    restart = "",
    restart_frame = "",
    reverse_continue = "",
    start = "",
    step_back = "",
    step_into = "",
    step_out = "",
    step_over = "",
    stop = "",
  },
  stackframe = "",
  stackframe_active = "",
  console = "",
}

icons.actions = {
  close_hexagon = "󰅜",
  close_round = "󰅙",
  close_outline = "󰅚",
  close = "󰅖",
  close_box = "󰅗",
}

icons.menu = {
  actions = {
    outline = {
      left = "󰨂",
      right = "󰨃",
      up = "󰚷",
      down = "󰚶",
      swap = "󰩥",
      filter = "󱃦",
    },
    filled = {
      up = "󰍠",
      down = "󰍝",
      left = "󰍞",
      right = "󰍟",
      swap = "󰩤",
      filter = "󱃥",
    },
  },
  hamburger = "󰍜",
  hamburger_open = "󰮫",
}

icons.fold = {
  open = "",
  closed = "",
}

icons.separators = {
  angle_quote = {
    left = "«",
    right = "»",
  },
  chevron = {
    left = "",
    right = "",
    down = "",
  },
  circle = {
    left = "",
    right = "",
  },
  arrow = {
    left = "",
    right = "",
  },
  slant = {
    left = "",
    right = "",
  },
  bar = {
    left = "⎸",
    right = "⎹",
  },
}

icons.blocks = {
  left = {
    "▏",
    "▎",
    "▍",
    "▌",
    "▋",
    "▊",
    "▉",
    "█",
  },
  right = {
    eighth = "▕",
    half = "▐",
    full = "█",
  },
}

icons.misc = {
  datetime = "󱛡 ",
  modified = "●",
  fold = "⮓",
  newline = "",
  circle = "",
  circle_filled = "",
  circle_slash = "",
  ellipse = "…",
  ellipse_dbl = "",
  kebab = "",
  tent = "⛺",
  comma = "󰸣",
  hook = "󰛢",
  hook_disabled = "󰛣",
}

return icons
