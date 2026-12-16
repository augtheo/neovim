vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
	callback = function(args)
		local bufnr = args.buf

		-- we create a function that lets us more easily define mappings specific
		-- for LSP related items. It sets the mode, buffer and description for us each time.
		local nmap = function(keys, func, desc)
			if desc then
				desc = "LSP: " .. desc
			end
			vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
		end

		vim.keymap.set("n", "<leader>cr", function()
			return ":IncRename " .. vim.fn.expand("<cword>")
		end, { buffer = bufnr, expr = true, desc = "LSP: [C]ode [R]ename" })
		nmap("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction")

		nmap("gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
		nmap("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
		nmap("gy", vim.lsp.buf.type_definition, "[G]oto T[y]pe Definition")
		nmap("K", vim.lsp.buf.hover, "Hover Documentation")

		nmap("gr", function()
			Snacks.picker.lsp_references()
		end, "[G]oto [R]eferences")
		nmap("gI", function()
			Snacks.picker.lsp_implementations()
		end, "[G]oto [I]mplementation")
		nmap("<leader>ss", function()
			Snacks.picker.lsp_symbols()
		end, "[S]earch Document [S]ymbols")
		nmap("<leader>sS", function()
			Snacks.picker.lsp_workspace_symbols()
		end, "[S]earch Workspace [S]ymbols")

		-- See `:help K` for why this keymap

		-- Lesser used LSP functionality
		nmap("<leader>wa", vim.lsp.buf.add_workspace_folder, "[W]orkspace [A]dd Folder")
		nmap("<leader>wr", vim.lsp.buf.remove_workspace_folder, "[W]orkspace [R]emove Folder")
		nmap("<leader>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, "[W]orkspace [L]ist Folders")

		-- Create a command `:Format` local to the LSP buffer
		vim.api.nvim_buf_create_user_command(bufnr, "Format", function(_)
			vim.lsp.buf.format()
		end, { desc = "Format current buffer with LSP" })
	end,
})
