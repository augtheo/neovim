require("lze").load({
	{
		"nvim-dap",
		keys = {
			{ "<F5>", desc = "Debug: Start/Continue" },
			{ "<F1>", desc = "Debug: Step Into" },
			{ "<F2>", desc = "Debug: Step Over" },
			{ "<F3>", desc = "Debug: Step Out" },
			{ "<F7>", desc = "Debug: Toggle UI" },
			{ "<leader>dc", desc = "Debug: Start/Continue" },
			{ "<leader>di", desc = "Debug: Step Into" },
			{ "<leader>do", desc = "Debug: Step Over" },
			{ "<leader>dO", desc = "Debug: Step Out" },
			{ "<leader>db", desc = "Debug: Toggle Breakpoint" },
			{ "<leader>dB", desc = "Debug: Conditional Breakpoint" },
			{ "<leader>dr", desc = "Debug: Open REPL" },
			{ "<leader>du", desc = "Debug: Toggle UI" },
			{ "<leader>dt", desc = "Debug: Terminate" },
		},
		load = function(name)
			vim.cmd.packadd(name)
			vim.cmd.packadd("nvim-dap-ui")
			vim.cmd.packadd("nvim-dap-virtual-text")
			if nixInfo(false, "settings", "cats", "python") then
				pcall(vim.cmd.packadd, "nvim-dap-python")
			end
		end,
		after = function(_)
			local dap = require("dap")
			local dapui = require("dapui")
			local languages = require("augtheo.languages")
			local dap_icons = require("augtheo.icons").dap

			-- Wire up the Nerd Font sign icons defined in augtheo.icons.dap
			-- (previously authored but never applied, so nvim-dap fell back
			-- to its plain-text default signs like "B").
			vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "CursorLine" })
			for name, sign in pairs(dap_icons) do
				local text, texthl, linehl = sign[1], sign[2], sign[3]
				vim.fn.sign_define("Dap" .. name, {
					text = text,
					texthl = texthl,
					linehl = linehl,
					numhl = texthl,
				})
			end

			languages.setup_dap()

			-- Universal debugging keymaps
			vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Start/Continue" })
			vim.keymap.set("n", "<F1>", dap.step_into, { desc = "Debug: Step Into" })
			vim.keymap.set("n", "<F2>", dap.step_over, { desc = "Debug: Step Over" })
			vim.keymap.set("n", "<F3>", dap.step_out, { desc = "Debug: Step Out" })
			vim.keymap.set("n", "<F7>", dapui.toggle, { desc = "Debug: Toggle UI" })

			vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Debug: Start/Continue" })
			vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Debug: Step Into" })
			vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "Debug: Step Over" })
			vim.keymap.set("n", "<leader>dO", dap.step_out, { desc = "Debug: Step Out" })
			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
			vim.keymap.set("n", "<leader>dB", function()
				dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, { desc = "Debug: Conditional Breakpoint" })
			vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Debug: Open REPL" })
			vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "Debug: Toggle UI" })
			vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "Debug: Terminate" })

			dap.listeners.after.event_initialized["dapui_config"] = dapui.open
			dap.listeners.before.event_terminated["dapui_config"] = dapui.close
			dap.listeners.before.event_exited["dapui_config"] = dapui.close

			-- Dap UI setup
			dapui.setup({
				icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
				controls = {
					icons = {
						pause = "",
						play = "",
						step_into = "",
						step_over = "",
						step_out = "",
						step_back = "",
						run_last = "",
						terminate = "",
						disconnect = "",
					},
				},
			})

			require("nvim-dap-virtual-text").setup({
				enabled = true,
				enabled_commands = true,
				highlight_changed_variables = true,
				highlight_new_as_changed = false,
				show_stop_reason = true,
				commented = false,
				only_first_definition = true,
				all_references = false,
				clear_on_continue = false,
				display_callback = function(variable, _, _, _, options)
					if options.virt_text_pos == "inline" then
						return " = " .. variable.value
					else
						return variable.name .. " = " .. variable.value
					end
				end,
				virt_text_pos = vim.fn.has("nvim-0.10") == 1 and "inline" or "eol",
				all_frames = false,
				virt_lines = false,
				virt_text_win_col = nil,
			})
		end,
	},
})
