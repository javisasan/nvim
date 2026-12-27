local M = {}

-- Atajos que se activan solo en archivos con un servidor LSP
function M.setup(bufnr)
    local function map(mode, keys, action, desc)
        vim.keymap.set(mode, keys, action, { buffer = bufnr, desc = desc })
    end

    -- Navegación
    map("n", "gd", vim.lsp.buf.definition, "Ir a la definición")
    --map("n", "grr", vim.lsp.buf.references, "Ver referencias")
    map("n", "grr", function() require("telescope.builtin").lsp_references() end, "Ver referencias")
    --map("n", "gri", vim.lsp.buf.implementation, "Ir a la implementación")
    map("n", "gri", function() require("telescope.builtin").lsp_implementations() end, "Ir a la implementación")
    map("n", "grt", vim.lsp.buf.type_definition, "Ir a la definición del tipo")
    --map("n", "gO", vim.lsp.buf.document_symbol, "Símbolos del archivo")
    map("n", "gO", function() require("telescope.builtin").lsp_document_symbols() end, "Símbolos del archivo")

    -- Información
    map("n", "K", vim.lsp.buf.hover, "Ver documentación")
    map("i", "<C-s>", vim.lsp.buf.signature_help, "Ver parámetros")

    -- Cambios
    map("n", "grn", vim.lsp.buf.rename, "Renombrar")
    map({ "n", "x" }, "gra", vim.lsp.buf.code_action, "Acciones de código")
end

return M
