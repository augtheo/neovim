return {
	{
		"claudecode-nvim",
		for_cat = "ai",
		cmd = {
			"ClaudeCode",
			"ClaudeCodeFocus",
			"ClaudeCodeSelectModel",
			"ClaudeCodeAdd",
			"ClaudeCodeSend",
			"ClaudeCodeTreeAdd",
			"ClaudeCodeStatus",
			"ClaudeCodeStart",
			"ClaudeCodeStop",
			"ClaudeCodeOpen",
			"ClaudeCodeClose",
			"ClaudeCodeDiffAccept",
			"ClaudeCodeDiffDeny",
			"ClaudeCodeCloseAllDiffs",
		},
		keys = {
			{ "<leader>acc", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
			{ "<leader>acf", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
			{ "<leader>acr", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
			{ "<leader>acC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
			{ "<leader>acm", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select model" },
			{ "<leader>acb", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add buffer" },
			{ "<leader>acs", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection" },
			{ "<leader>aca", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
			{ "<leader>acd", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
		},
		after = function()
			require("claudecode").setup()
			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
				callback = function(ev)
					vim.keymap.set("n", "<leader>acs", "<cmd>ClaudeCodeTreeAdd<cr>", {
						buffer = ev.buf,
						desc = "Add file to Claude",
					})
				end,
			})
		end,
	},
	{
		"opencode-nvim",
		for_cat = "ai",
		keys = {
			{ "<leader>aoa", mode = { "n", "x" }, desc = "Ask OpenCode" },
			{ "<leader>aos", mode = { "n", "x" }, desc = "Select OpenCode" },
			{ "<leader>aot", mode = "n", desc = "Toggle OpenCode" },
			{ "<C-.>", mode = { "n", "t" }, desc = "Toggle OpenCode" },
			{ "go", mode = { "n", "x" }, desc = "Append to OpenCode" },
			{ "goo", mode = "n", desc = "Append line to OpenCode" },
		},
		after = function()
			vim.g.opencode_opts = {}
			vim.o.autoread = true
			vim.keymap.set({ "n", "x" }, "<leader>aoa", function()
				require("opencode").ask("@this: ")
			end, { desc = "Ask OpenCode" })
			vim.keymap.set({ "n", "x" }, "<leader>aos", function()
				require("opencode").select()
			end, { desc = "Select OpenCode" })
			vim.keymap.set("n", "<leader>aot", function()
				require("opencode").toggle()
			end, { desc = "Toggle OpenCode" })
			vim.keymap.set({ "n", "t" }, "<C-.>", function()
				require("opencode").toggle()
			end, { desc = "Toggle OpenCode" })
			vim.keymap.set({ "n", "x" }, "go", function()
				return require("opencode").operator("@this ")
			end, { desc = "Append to OpenCode", expr = true })
			vim.keymap.set("n", "goo", function()
				return require("opencode").operator("@this ") .. "_"
			end, { desc = "Append line to OpenCode", expr = true })
			vim.keymap.set("n", "<S-C-u>", function()
				require("opencode").command("session.half.page.up")
			end, { desc = "Scroll OpenCode up" })
			vim.keymap.set("n", "<S-C-d>", function()
				require("opencode").command("session.half.page.down")
			end, { desc = "Scroll OpenCode down" })
		end,
	},
}
