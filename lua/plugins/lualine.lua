return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" }, -- Iconos

        config = function()
            vim.o.showmode = false -- lualine ya muestra el modo

            require("lualine").setup({
                options = {
                    theme = "gruvbox",
                    globalstatus = true, -- Una sola barra para todas las ventanas
                },
                sections = {
                    lualine_c = { { "filename", path = 1 } }, -- Ruta relativa
                    lualine_x = { "lsp_status", "filetype" }, -- Servidor LSP activo
                },
            })
        end,
    },
}
