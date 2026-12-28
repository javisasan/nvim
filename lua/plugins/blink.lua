return {
    {
        "saghen/blink.cmp",
        version = "1.*", -- Versión estable, con el binario ya compilado
        dependencies = { "rafamadriz/friendly-snippets" }, -- Snippets para muchos lenguajes

        opts = {
            keymap = { preset = "enter" }, -- Enter acepta la sugerencia
            completion = {
                list = { selection = { preselect = false } }, -- No elegir nada por defecto
                documentation = { auto_show = true },         -- Mostrar la documentación
            },
            sources = { default = { "lsp", "path", "snippets", "buffer" } },
        },
    },
}
