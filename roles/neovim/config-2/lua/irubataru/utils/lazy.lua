local M = {}

M.is_loaded = function(plugin)
  -- Check if the plugin is installed
  if not require("lazy.core.config").plugins[plugin] then
    return false
  end

  -- Check if the plugin is loaded
  return require("lazy.core.config").plugins[plugin]._.loaded
end

M.opts = function(name)
  local plugin = require("lazy.core.config").spec.plugins[name]

  if not plugin then
    return {}
  end

  return require("lazy.core.plugin").values(plugin, "opts", false)
end

return M
