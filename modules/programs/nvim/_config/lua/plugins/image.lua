return {
    "3rd/image.nvim",
    cond = function()
        return not vim.g.vscode
    end,
    build = false,
    opts = {
        backend = "ueberzug",
        processor = "magick_cli",
    },
}
