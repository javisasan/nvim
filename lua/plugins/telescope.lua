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

            -- Para buscar también en ficheros ocultos (.env) y en los ignorados por git (vendor): { "--hidden", "--no-ignore" }
            local rg_args = {}

            -- Carpetas descartadas: añadir o quitar de la lista
            for _, dir in ipairs({ "node_modules", "vendor", "target", "__pycache__", ".git", ".venv" }) do
            --for _, dir in ipairs({ "node_modules", ".git" }) do
                vim.list_extend(rg_args, { "--glob", "!**/" .. dir .. "/**" })
            end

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

                    -- Desactivado: compara fichero a fichero y es lento en proyectos grandes
                    -- file_ignore_patterns = {
                    --     ".git/",
                    --     "node_modules/",
                    --     "vendor/",
                    --     "target/",
                    --     "__pycache__/",
                    --     ".venv/",
                    -- },
                },

                pickers = {
                    buffers = {
                        sort_mru = true,              -- El más reciente arriba
                        ignore_current_buffer = true, -- No mostrar el archivo actual
                    },
                    find_files = {
                        find_command = vim.list_extend({ "rg", "--files", "--color", "never" }, rg_args),
                    },
                    live_grep = { additional_args = rg_args },
                    grep_string = { additional_args = rg_args },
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
            vim.keymap.set("n", "<leader>fb", function()
                -- Quitar de la lista los archivos vacíos (sin nombre y sin cambios)
                for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    if vim.bo[buf].buflisted and vim.bo[buf].buftype == ""
                        and vim.api.nvim_buf_get_name(buf) == "" and not vim.bo[buf].modified then
                        vim.bo[buf].buflisted = false
                    end
                end
                builtin.buffers()
            end, { desc = "Buscar buffers" })

            -- Archivos recientes
            vim.keymap.set("n", "<leader>fr", builtin.oldfiles,
                { desc = "Archivos recientes" })

            -- Ayuda de Neovim
            vim.keymap.set("n", "<leader>fh", builtin.help_tags,
                { desc = "Buscar ayuda" })
        end,
    },
}

