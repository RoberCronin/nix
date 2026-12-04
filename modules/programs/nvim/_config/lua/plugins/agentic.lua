return {
    "carlos-algms/agentic.nvim",
    lazy = false,
    --- @type agentic.PartialUserConfig
    opts = {
        provider = "antigravity-acp",

        acp_providers = {
            ["opencode-acp"] = {
                name = "OpenCode",
                command = "opencode",
                args = { "acp" },

                initial_model = "deepseek/deepseek-v4-pro",

                env = {
                    OPENROUTER_API_KEY = vim.env.OPENROUTER_API_KEY,
                    OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX = "4096",
                },
            },
            ["antigravity-acp"] = {
                name = "Antigravity",
                command = "agy",
                args = { "acp", "--dangerously-skip-permissions" },
                default_mode = "auto",
            },
            ["codex-acp"] = {
                name = "Codex",
                command = "codex-acp",
                env = {
                    CODEX_API_KEY = vim.env.CODEX_API_KEY,
                    OPENAI_API_KEY = vim.env.OPENAI_API_KEY,
                    DEFAULT_AUTH_REQUEST = (vim.env.CODEX_API_KEY or vim.env.OPENAI_API_KEY)
                            and '{"methodId":"api-key"}'
                        or '{"methodId":"chat-gpt"}',
                },
            },
        },

        windows = {
            position = "right",
            width = "40%",
        },
    },
    keys = {
        {
            "<C-\\>",
            function()
                require("agentic").toggle()
            end,
            mode = { "n", "v", "i" },
            desc = "Toggle Agentic Chat",
        },
        {
            "<C-'>",
            function()
                require("agentic").add_selection_or_file_to_context()
            end,
            mode = { "n", "v" },
            desc = "Add file or selection to Agentic Context",
        },
        {
            "<localleader>,",
            function()
                require("agentic").new_session()
            end,
            ft = "Agentic*",
            mode = { "n", "v" },
            silent = true,
            desc = "New Agentic Session",
        },
        {
            "<localleader>r",
            function()
                require("agentic").restore_session()
            end,
            ft = "Agentic*",
            mode = { "n", "v" },
            silent = true,
            desc = "Agentic Restore session",
        },
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-mini/mini.pick",
        "nvim-telescope/telescope.nvim",
        "nvim-tree/nvim-web-devicons",
        {
            "MeanderingProgrammer/render-markdown.nvim",
            opts = {
                file_types = { "markdown", "AgenticChat" },
            },
            ft = { "markdown", "AgenticChat" },
        },
    },
}
