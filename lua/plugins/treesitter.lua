return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",

        config = function()
            -- Instala los parsers que falten (necesita el CLI de tree-sitter)
            if vim.fn.executable("tree-sitter") == 1 then
                require("nvim-treesitter").install({
                    "php", "phpdoc",
                    "javascript", "jsdoc", "typescript", "tsx",
                    "python",
                    "go", "gomod",
                    "rust",
                    "html", "css",
                    "json", "yaml", "bash",
                })
            else
                vim.notify("Falta tree-sitter-cli: consulta el README", vim.log.levels.WARN)
            end

            -- Activa el resaltado en los archivos que tengan parser
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("javisasan_treesitter", { clear = true }),
                callback = function(ev)
                    pcall(vim.treesitter.start, ev.buf)

                    -- El sangrado de PHP necesita la sintaxis clásica, que Treesitter desactiva
                    if vim.bo[ev.buf].filetype == "php" then
                        vim.bo[ev.buf].syntax = "php"
                    end
                end,
            })
        end,
    },
}
