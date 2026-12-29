return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        lazy = false,
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Árbol de archivos" },
        },
        opts = {
            window = {
                mappings = {
                    ["l"] = "open",       -- Abrir archivo o carpeta
                    ["h"] = "close_node", -- Cerrar carpeta
                },
            },
            filesystem = {
                follow_current_file = { enabled = true }, -- Señalar el archivo abierto
                filtered_items = {
                    visible = true, -- Mostrar atenuados los ocultos y los ignorados por git
                },
            },
        },
    },
}
