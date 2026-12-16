vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>") -- TODO: merge this config and notify

-- [[ Basic Keymaps ]]

-- Keymaps for better default experience
-- See `:help vim.keymap.set()`

-- [[Move text up and down]]
-- These mappings use the 'move' command (:m) to shift lines in Normal (n),
-- Insert (i), and Visual (v) modes while maintaining indenting.
-- Normal Mode
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move Current Line Down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move Current Line Up" })
-- Insert Mode
vim.keymap.set("i", "<A-j>", "<Esc>:m .+1<CR>==gi", { desc = "Move Current Line Down" })
vim.keymap.set("i", "<A-k>", "<Esc>:m .-2<CR>==gi", { desc = "Move Current Line Up" })
-- Visual Mode
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move Selected Lines Down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move Selected Lines Up" })

-- [[Centered Navigation/Search]]
-- The 'zz' command is appended to common movement and search jumps
-- to ensure the cursor line is always vertically centered on the screen.
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down and Center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up and Center" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next Search Match and Center" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous Search Match and Center" })
vim.keymap.set("n", "*", "*zz", { desc = "Search Word Forward and Center" })
vim.keymap.set("n", "#", "#zz", { desc = "Search Word Backward and Center" })
vim.keymap.set("n", "g*", "g*zz", { desc = "Search Partial Word Forward and Center" })
vim.keymap.set("n", "g#", "g#zz", { desc = "Search Partial Word Backward and Center" })

-- Buffer navigation
vim.keymap.set("n", "H", "<cmd>bprev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "L", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bl", "<cmd>b#<CR>", { desc = "Last buffer" })

-- see help sticky keys on windows
vim.cmd([[command! W w]])
vim.cmd([[command! Wq wq]])
vim.cmd([[command! WQ wq]])
vim.cmd([[command! Q q]])

-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Diagnostic keymaps (`[d` and `]d` are built-in defaults in Neovim 0.10+)
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

vim.keymap.set(
	"x",
	"<leader>P",
	'"_dP',
	{ noremap = true, silent = true, desc = "Paste over selection without erasing unnamed register" }
)
