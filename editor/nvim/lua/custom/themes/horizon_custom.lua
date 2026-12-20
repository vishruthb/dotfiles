-- Dark Horizon accents with a navy background matching Ghostty.
local M = vim.deepcopy(require "base46.themes.dark_horizon")

M.base_30 = vim.tbl_extend("force", M.base_30, {
  white = "#d5d8da",
  darker_black = "#090911",
  black = "#0d0d17",
  black2 = "#171824",
  one_bg = "#1c1e2e",
  one_bg2 = "#26283c",
  one_bg3 = "#2f3350",
  grey = "#55586f",
  grey_fg = "#747890",
  grey_fg2 = "#8589a1",
  light_grey = "#969ab2",
  line = "#26283c",
  red = "#e95678",
  baby_pink = "#ec6a88",
  pink = "#ee64ac",
  green = "#29d398",
  vibrant_green = "#3fdaa4",
  blue = "#26bbd9",
  nord_blue = "#3fc4de",
  yellow = "#fab795",
  sun = "#fbc3a7",
  purple = "#b877db",
  dark_purple = "#a568c6",
  teal = "#59e1e3",
  orange = "#f09483",
  cyan = "#6be4e6",
  statusline_bg = "#171824",
  lightbg = "#26283c",
  pmenu_bg = "#26bbd9",
  folder_bg = "#26bbd9",
})

M.base_16 = vim.tbl_extend("force", M.base_16, {
  base00 = "#0d0d17",
  base01 = "#171824",
  base02 = "#2f3350",
  base03 = "#747890",
  base04 = "#969ab2",
  base05 = "#d5d8da",
  base06 = "#e6e5e5",
  base07 = "#ffffff",
  base08 = "#e95678",
  base09 = "#f09483",
  base0A = "#fab795",
  base0B = "#29d398",
  base0C = "#ee64ac",
  base0D = "#26bbd9",
  base0E = "#b877db",
  base0F = "#ec6a88",
})

M.polish_hl = {
  Include = { fg = M.base_16.base0E, bold = true },
  ["@property"] = { fg = M.base_16.base08 },
  ["@tag.delimiter"] = { fg = M.base_16.base05 },
  ["@punctuation.bracket"] = { fg = "#969ab2" },
  ["@punctuation.delimiter"] = { fg = "#969ab2" },
}

return require("base46").override_theme(M, "horizon_custom")
