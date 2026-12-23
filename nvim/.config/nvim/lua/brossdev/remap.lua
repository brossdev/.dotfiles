-- Shared by the original config and LazyVim's config/keymaps.lua.
vim.g.mapleader = " "
-- WSL has clip.exe but no native Linux clipboard provider on a minimal install.
if
	vim.env.WSL_DISTRO_NAME
	and not vim.g.clipboard
	and vim.fn.executable("clip.exe") == 1
	and vim.fn.executable("powershell.exe") == 1
then
	local copy = { "sh", "-c", "iconv -f UTF-8 -t UTF-16LE | clip.exe" }
	local paste = {
		"powershell.exe",
		"-NoProfile",
		"-NonInteractive",
		"-Command",
		"[Console]::OutputEncoding=[Text.UTF8Encoding]::new(); [Console]::Write((Get-Clipboard -Raw) -replace [char]13,'')",
	}
	vim.g.clipboard = {
		name = "WSL Windows clipboard",
		copy = { ["+"] = copy, ["*"] = copy },
		paste = { ["+"] = paste, ["*"] = paste },
		cache_enabled = 0,
	}
	if vim.g.loaded_clipboard_provider ~= nil then
		vim.g.loaded_clipboard_provider = nil
		vim.cmd("runtime autoload/provider/clipboard.vim")
	end
end

local function map(mode, lhs, rhs, desc, opts)
	vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { desc = desc, silent = true }, opts or {}))
end

map("x", "J", ":m '>+1<CR>gv=gv", "Move selection down")
map("x", "K", ":m '<-2<CR>gv=gv", "Move selection up")
map("n", "J", "mzJ`z", "Join without moving cursor")
map("n", "<C-d>", "<C-d>zz", "Scroll down and center")
map("n", "<C-u>", "<C-u>zz", "Scroll up and center")
map("n", "n", "'Nn'[v:searchforward].'zzzv'", "Next match and center", { expr = true })
map("n", "N", "'nN'[v:searchforward].'zzzv'", "Previous match and center", { expr = true })
map("x", "<leader>p", "P", "Paste and preserve register")
map({ "n", "x" }, "<leader>y", [["+y]], "Yank to clipboard")
map("n", "<leader>Y", [["+yy]], "Yank line to clipboard")
map("n", "<leader>o", ":e %:p:h/", "Open sibling file", { silent = false })
map("n", "<leader>k", "<cmd>lnext<CR>zz", "Next location")
map(
	"n",
	"<leader>r",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	"Replace word in file",
	{ silent = false }
)
map("n", "<leader>pv", function()
	if _G.Snacks then
		Snacks.explorer({ cwd = vim.fn.expand("%:p:h") })
	else
		vim.cmd.Ex()
	end
end, "Browse file directory")
