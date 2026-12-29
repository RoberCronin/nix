return {
    "kawre/leetcode.nvim",
    cond = function()
        return not vim.g.vscode
    end,
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-telescope/telescope.nvim",
        "nvim-tree/nvim-web-devicons",
        "3rd/image.nvim",
    },
    opts = {
        plugins = {
            non_standalone = true,
        },
        picker = {
            provider = "telescope",
        },
        image_support = true,
    },
}
