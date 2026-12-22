vim.loader.enable() -- <- bytecode caching
require("augtheo.nix")

require("augtheo.autocommands")
require("augtheo.options")
require("augtheo.keymaps")

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("augtheo.plugins")

require("augtheo.lsp")
require("augtheo.lsp.format")
require("augtheo.lsp.lint")
require("augtheo.lsp.debug")
require("augtheo.lsp.testing")
