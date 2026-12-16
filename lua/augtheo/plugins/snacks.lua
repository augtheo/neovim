return {
	"snacks.nvim",
	after = function()
		require("snacks").setup({
			bigfile = { enabled = true },
			dashboard = { enabled = true },
			indent = { enabled = true },
			input = { enabled = true },
			lazygit = { enabled = true },
			notifier = { enabled = true, style = "compact" },
			picker = { enabled = true },
			quickfile = { enabled = true },
			scratch = { enabled = true },
			toggle = { enabled = true },
			words = { enabled = true },
			zen = { enabled = true },
			styles = {
				notification = {
					border = "single",
				},
			},
		})

		-- Toggles
		Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
		Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
		Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
		Snacks.toggle.diagnostics():map("<leader>ud")
		Snacks.toggle.line_number():map("<leader>ul")
		Snacks.toggle
			.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
			:map("<leader>uc")
		Snacks.toggle.treesitter():map("<leader>uT")
		Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
		Snacks.toggle.inlay_hints():map("<leader>uh")
		Snacks.toggle.indent():map("<leader>ug")
		Snacks.toggle.dim():map("<leader>uD")
		Snacks.toggle.zen():map("<leader>uz")
		Snacks.toggle({
			name = "Autoformat (Global)",
			get = function()
				return not vim.g.disable_autoformat
			end,
			set = function(state)
				vim.g.disable_autoformat = not state
			end,
		}):map("<leader>uf")
		Snacks.toggle({
			name = "Autoformat (Buffer)",
			get = function()
				return not vim.b.disable_autoformat
			end,
			set = function(state)
				vim.b.disable_autoformat = not state
			end,
		}):map("<leader>uF")

		-- Picker & Buffers
		vim.keymap.set("n", "<leader><leader>", function()
			Snacks.picker.smart()
		end, { desc = "Smart Find Files" })
		vim.keymap.set("n", "<leader>,", function()
			Snacks.picker.buffers()
		end, { desc = "Buffers" })
		vim.keymap.set("n", "<leader>bb", function()
			Snacks.picker.buffers()
		end, { desc = "Switch Buffer" })
		vim.keymap.set("n", "<leader>bd", function()
			Snacks.bufdelete()
		end, { desc = "Delete Buffer" })
		vim.keymap.set("n", "<leader>sf", function()
			Snacks.picker.files()
		end, { desc = "[S]earch [F]iles" })
		vim.keymap.set("n", "<leader>sg", function()
			Snacks.picker.grep()
		end, { desc = "[S]earch by [G]rep" })
		vim.keymap.set({ "n", "x" }, "<leader>sw", function()
			Snacks.picker.grep_word()
		end, { desc = "[S]earch current [W]ord" })
		vim.keymap.set("n", "<leader>sp", function()
			Snacks.picker.git_grep()
		end, { desc = "[S]earch git [P]roject root" })
		vim.keymap.set("n", "<leader>/", function()
			Snacks.picker.lines()
		end, { desc = "[/] Fuzzily search in current buffer" })
		vim.keymap.set("n", "<leader>s/", function()
			Snacks.picker.grep_buffers()
		end, { desc = "[S]earch [/] in Open Files" })
		vim.keymap.set("n", "<leader>s.", function()
			Snacks.picker.recent()
		end, { desc = '[S]earch Recent Files ("." for repeat)' })
		vim.keymap.set("n", "<leader>sr", function()
			Snacks.picker.resume()
		end, { desc = "[S]earch [R]esume" })
		vim.keymap.set("n", "<leader>sd", function()
			Snacks.picker.diagnostics()
		end, { desc = "[S]earch [D]iagnostics" })
		vim.keymap.set("n", "<leader>sk", function()
			Snacks.picker.keymaps()
		end, { desc = "[S]earch [K]eymaps" })
		vim.keymap.set("n", "<leader>sh", function()
			Snacks.picker.help()
		end, { desc = "[S]earch [H]elp" })
		vim.keymap.set("n", "<leader>sM", function()
			Snacks.picker.notifications()
		end, { desc = "[S]earch [M]essage" })
		vim.keymap.set("n", "<leader>sP", function()
			Snacks.picker()
		end, { desc = "[S]earch [P]ickers" })
		vim.keymap.set("n", "<leader>su", function()
			Snacks.picker.undo()
		end, { desc = "[S]earch [U]ndo History" })

		-- Lazygit, Scratch, Words
		vim.keymap.set("n", "<leader>gg", function()
			Snacks.lazygit()
		end, { desc = "Lazygit" })
		vim.keymap.set("n", "<leader>.", function()
			Snacks.scratch()
		end, { desc = "Toggle Scratch Buffer" })
		vim.keymap.set("n", "<leader>S", function()
			Snacks.scratch.select()
		end, { desc = "Select Scratch Buffer" })
		vim.keymap.set({ "n", "t" }, "]]", function()
			Snacks.words.jump(vim.v.count1)
		end, { desc = "Next Reference" })
		vim.keymap.set({ "n", "t" }, "[[", function()
			Snacks.words.jump(-vim.v.count1)
		end, { desc = "Prev Reference" })
	end,
}
