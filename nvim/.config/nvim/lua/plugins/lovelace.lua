return {
  { "folke/tokyonight.nvim", lazy = false, priority = 1000 },
  { "LazyVim/LazyVim", opts = { colorscheme = "lovelace" } },
  { "saghen/blink.cmp", opts = {
    completion = { menu = { auto_show = true }, documentation = { auto_show = true, auto_show_delay_ms = 250 } },
  } },
}
