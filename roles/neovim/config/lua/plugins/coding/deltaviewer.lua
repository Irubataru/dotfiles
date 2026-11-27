return {
  {
    "kokusenz/deltaview.nvim",
    opts = {
      keyconfig = {
        -- global keybind to toggle DeltaMenu
        dm_toggle_keybind = nil,

        -- global keybind to toggle DeltaView (and exit diff if open)
        dv_toggle_keybind = nil,

        -- global keybind to toggle Delta (and exit diff if open)
        d_toggle_keybind = nil,

        -- navigate between hunks in a diff
        next_hunk = "]c",
        prev_hunk = "[c",
      },
    },
    cmd = { "DeltaView" },
  },
}
