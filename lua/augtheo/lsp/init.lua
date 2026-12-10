require("augtheo.languages").setup()
require("augtheo.lsp.on_attach")
require("augtheo.lsp.diagnostic")

vim.api.nvim_create_user_command("LspInfo", "checkhealth vim.lsp", { desc = "Alias to `:checkhealth vim.lsp`" })
