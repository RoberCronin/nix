return {
    "akinsho/toggleterm.nvim",
    enabled = false,
    cond = function()
        return not vim.g.vscode
    end,
    event = "VeryLazy",
    version = "*",
    opts = {
        open_mapping = "<leader>tt",
        insert_mappings = false,
    },
    keys = {
        {
            "<leader>V",
            ":ToggleTerm size=70 direction=vertical<CR>",
            desc = "Toggle vertical terminal",
        },
        {
            "<leader>H",
            ":ToggleTerm size=25 direction=horizontal<CR>",
            desc = "Toggle horizontal terminal",
        },
    },
}
