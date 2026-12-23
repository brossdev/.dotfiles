-- Use Tokyo Night's plugin highlights with the Lovelace terminal palette.
local palette = {
  bg = "#1d1f28", bg_dark = "#181a22", bg_float = "#242632",
  bg_highlight = "#282a36", bg_popup = "#282a36", bg_visual = "#414666",
  fg = "#fdfdfd", fg_dark = "#bebec1", fg_gutter = "#666b86",
  comment = "#9499b3", blue = "#8897f4", blue1 = "#79e6f3", blue2 = "#8897f4",
  blue5 = "#79e6f3", blue6 = "#79e6f3", cyan = "#79e6f3",
  green = "#5adecd", green1 = "#18e3c8", green2 = "#5adecd",
  red = "#f37f97", red1 = "#ff4971", orange = "#ff8037",
  yellow = "#f2a272", magenta = "#c574dd", purple = "#c574dd", teal = "#5adecd",
}
require("tokyonight").load({
  style = "night", cache = false,
  on_colors = function(c)
    for k, v in pairs(palette) do c[k] = v end
    c.error, c.warn, c.info, c.hint = c.red1, c.yellow, c.blue, c.cyan
  end,
  on_highlights = function(hl,c)
    hl.Normal = {fg=c.fg, bg=c.bg}
    hl.NormalFloat = {fg=c.fg, bg=c.bg_float}
    hl.FloatBorder = {fg=c.blue, bg=c.bg_float}
    hl.Visual = {bg=c.bg_visual}
    hl.CursorLine = {bg=c.bg_highlight}
    hl.PmenuSel = {fg=c.bg, bg=c.cyan, bold=true}
  end,
})
vim.g.colors_name = "lovelace"
