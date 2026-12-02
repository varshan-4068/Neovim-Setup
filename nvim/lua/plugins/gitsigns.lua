return {
    "lewis6991/gitsigns.nvim",
    config = function()
        require("gitsigns").setup({})

        vim.keymap.set("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", {
            desc = "Preview Git hunk",
        })

        vim.keymap.set("n", "<leader>gtc", "<cmd>Gitsigns toggle_current_line_blame<CR>", {
            desc = "Toggle current-line blame",
        })
    end,
}
