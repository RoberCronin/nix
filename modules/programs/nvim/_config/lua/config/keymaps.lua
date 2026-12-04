vim.keymap.set("n", "<Leader>cd", vim.diagnostic.open_float, { desc = "Show diagnostic" })

vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")

vim.keymap.set("n", "<c-k>", ":wincmd k<CR>", { desc = "Move to upper window" })
vim.keymap.set("n", "<c-j>", ":wincmd j<CR>", { desc = "Move to lower window" })
vim.keymap.set("n", "<c-h>", ":wincmd h<CR>", { desc = "Move to left window" })
vim.keymap.set("n", "<c-l>", ":wincmd l<CR>", { desc = "Move to right window" })

vim.keymap.set("t", "<c-k>", ":wincmd k<CR>", { desc = "Move to upper window" })
vim.keymap.set("t", "<c-j>", ":wincmd j<CR>", { desc = "Move to lower window" })
vim.keymap.set("t", "<c-h>", ":wincmd h<CR>", { desc = "Move to left window" })
vim.keymap.set("t", "<c-l>", ":wincmd l<CR>", { desc = "Move to right window" })

vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set("v", "<leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set("n", "<leader>P", '"+P', { desc = "Paste before from system clipboard" })
vim.keymap.set("v", "<leader>P", '"+P', { desc = "Paste before from system clipboard" })
vim.keymap.set("n", "<leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+y$', { desc = "Yank to end of line to system clipboard" })

local date_utils = require("utils.date")
vim.keymap.set(
    "n",
    "<leader>d",
    date_utils.increment_date_under_cursor,
    { silent = true, desc = "Increment YYYY-MM-DD date under cursor" }
)

local vikunja = require("utils.vikunja")

vim.api.nvim_create_user_command("VikunjaSync", vikunja.sync, {})
vim.keymap.set("n", "<leader>vk", ":VikunjaSync<CR>", { silent = true, desc = "Sync assignments to Vikunja" })
