return {
    {
        "ellisonleao/gruvbox.nvim",
        lazy = false,
        priority = 1000, -- Cargar antes que el resto de plugins

        config = function()
            vim.o.termguicolors = true
            vim.o.background = "dark" -- o "light"

            require("gruvbox").setup({
                contrast = "normal", -- "hard", "soft" o "" (normal)
            })

            vim.cmd.colorscheme("gruvbox")
        end,
    },
}
