return {
	"stevearc/conform.nvim",
	config = function()
		require("conform").setup({
			formatters_by_ft = {
        c = { "clang-format" },
        java = { "clang-format" },
				lua = { "stylua" },
				python = { "black" },
				javascript = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				typescript = { "prettier" },
				cpp = { "clang-format" },
				bash = { "shfmt" },
				rust = { "rustfmt" },
        ruby = { "rubyfmt" },
        sql = { "sqlfmt" },
        webassembly = { "wasm_language_tools" },
				s = { "asmfmt" },
 				asm  = { "asmfmt" },
 				nasm  = { "asmfmt" },
        xml = { "xmlformatter" }
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>f", function()
			require("conform").format({
				lsp_fallback = true,
				async = true,
			})
		end)
	end
}
