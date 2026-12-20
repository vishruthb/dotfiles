---@type ChadrcConfig
local M = {}

M.ui = {
  theme = "horizon_custom",
  statusline = {
    theme = "vscode_colored",
  },
  tabufline = {
    enabled = true,
  },
}

M.plugins = "custom.plugins"
M.mappings = require "custom.mappings"

return M
