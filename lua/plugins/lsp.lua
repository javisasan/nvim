return {
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} }, -- Instala los servidores
            "neovim/nvim-lspconfig",               -- Configuración de cada servidor
        },

        config = function()
            -- Reconocer el global `vim` al editar esta configuración
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                    },
                },
            })

            -- Mostrar los errores al final de la línea
            vim.diagnostic.config({ virtual_text = true })

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("javisasan_lsp", { clear = true }),
                callback = function(ev)
                    -- Atajos: lua/javisasan/lsp_remap.lua
                    require("javisasan.lsp_remap").setup(ev.buf)

                    -- Autocompletado nativo (sustituido por blink.cmp)
                    -- local client = vim.lsp.get_client_by_id(ev.data.client_id)
                    -- if client and client:supports_method("textDocument/completion") then
                    --     vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
                    -- end
                end,
            })

            -- Instala los servidores que falten y los activa
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "intelephense",  -- PHP
                    "ts_ls",         -- JavaScript y TypeScript
                    "pyright",       -- Python
                    "gopls",         -- Go
                    "rust_analyzer", -- Rust
                    "html",          -- HTML
                    "cssls",         -- CSS
                    "lua_ls",        -- Lua (esta configuración)
                },
            })
        end,
    },
}
