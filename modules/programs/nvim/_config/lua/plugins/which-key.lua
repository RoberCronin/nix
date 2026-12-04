return {
    "folke/which-key.nvim",
    cond = function()
        return not vim.g.vscode
    end,
    event = "VeryLazy",
    opts = {
        preset = "modern",
        spec = {
            { "<leader>c", group = "code / lsp" },
            { "<leader>f", group = "find (telescope)" },
            { "<leader>h", group = "harpoon" },
            { "<leader>l", group = "lazygit" },
            { "<leader>r", group = "rename" },
            { "<leader>s", group = "switch" },
            { "<leader>t", group = "terminal / typst" },
            { "<leader>v", group = "vikunja" },
        },
    },
    keys = {
        {
            "<leader>?",
            function()
                require("which-key").show({ global = true })
            end,
            desc = "Show all keymaps (which-key)",
        },
    },
}
