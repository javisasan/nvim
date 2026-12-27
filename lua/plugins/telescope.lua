return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "v0.2.2",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")

            telescope.setup({
                defaults = {
                    prompt_prefix = "  ",
                    selection_caret = "  ",
                    path_display = { "truncate" },

                    sorting_strategy = "ascending",

                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            preview_width = 0.55,
                        },
                        width = 0.87,
                        height = 0.80,
                    },

                    file_ignore_patterns = {
                        ".git/",
                        "node_modules/",
                        "vendor/",
                        "target/",
                        "__pycache__/",
                        ".venv/",
                    },
                },
            })

            -- Buscar archivos
            vim.keymap.set("n", "<leader>ff", builtin.find_files,
                { desc = "Buscar archivos" })

            -- Buscar texto dentro del proyecto
            vim.keymap.set("n", "<leader>fg", builtin.live_grep,
                { desc = "Buscar texto" })

            -- Buscar palabra bajo el cursor
            vim.keymap.set("n", "<leader>fw", builtin.grep_string,
                { desc = "Buscar palabra actual" })

            -- Listar buffers abiertos
            vim.keymap.set("n", "<leader>fb", builtin.buffers,
                { desc = "Buscar buffers" })

            -- Archivos recientes
            vim.keymap.set("n", "<leader>fr", builtin.oldfiles,
                { desc = "Archivos recientes" })

            -- Ayuda de Neovim
            vim.keymap.set("n", "<leader>fh", builtin.help_tags,
                { desc = "Buscar ayuda" })
        end,
    },
}

