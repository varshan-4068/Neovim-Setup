return {
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = {
							globals = { "opts", "vim" },
						},
					},
				},
			})
			vim.lsp.config("rust_analyzer", {
				settings = {
					["rust-analyzer"] = {
						cargo = {
							allFeatures = true,
						},
						check = {
							command = "clippy",
						},
					},
				},
			})
			vim.lsp.enable({
				"lua_ls",
				"pyright",
				"cssls",
				"html",
				"bashls",
				"markdown_oxide",
				"ts_ls",
				"clangd",
				"rust_analyzer",
        "docker_language_server",
        "kotlin_lsp",
        "jsonls",
        "dockerls",
        "nginx_language_server",
        "postgres_lsp",
        "sqls",
        "stylua",
        "tailwindcss",
        "terraformls",
        "wasm_language_tools",
        "yls-yara",
        "zls",
        "golangci_lint_ls",
        "asm-lsp"
			})
			vim.diagnostic.config({
				virtual_text = true,
				signs = true,
				underline = false,
				update_in_insert = false,
			})
		end,
	},
}
