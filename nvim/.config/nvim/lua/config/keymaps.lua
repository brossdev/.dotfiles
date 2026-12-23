-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Keep one live Codex CLI per project. F7 hides it without exiting.
local function codex()
  Snacks.terminal.toggle({ "codex" }, {
    cwd = LazyVim.root(),
    win = {
      position = vim.o.columns >= 140 and "right" or "float",
      width = vim.o.columns >= 140 and 0.42 or 0.94,
      height = vim.o.columns >= 140 and 0 or 0.9,
      keys = {
        codex_hide = { "<F7>", "hide", mode = { "n", "t" }, desc = "Hide Codex" },
      },
    },
  })
end

vim.keymap.set("n", "<leader>ac", codex, { desc = "Codex CLI (project)" })
vim.keymap.set("n", "<F7>", codex, { desc = "Toggle Codex CLI" })
vim.api.nvim_create_user_command("Codex", codex, { desc = "Toggle project Codex CLI" })

require("brossdev.remap")
