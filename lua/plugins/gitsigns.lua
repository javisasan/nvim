return {
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            on_attach = function(bufnr)
                local gs = require("gitsigns")
                local function map(mode, keys, action, desc)
                    vim.keymap.set(mode, keys, action, { buffer = bufnr, desc = desc })
                end

                -- Moverse entre cambios (en modo diff, se mantiene el atajo de Vim)
                map("n", "]c", function()
                    if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
                end, "Cambio siguiente")
                map("n", "[c", function()
                    if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
                end, "Cambio anterior")

                -- Ver
                map("n", "<leader>gp", gs.preview_hunk, "Ver el cambio")
                map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Quién cambió la línea")
                map("n", "<leader>gd", gs.diffthis, "Comparar el archivo")

                -- Preparar (git add) o deshacer
                map("n", "<leader>gs", gs.stage_hunk, "Preparar o quitar el cambio")
                map("n", "<leader>gr", gs.reset_hunk, "Deshacer el cambio")
                map("x", "<leader>gs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end,
                    "Preparar las líneas seleccionadas")
                map("x", "<leader>gr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end,
                    "Deshacer las líneas seleccionadas")
            end,
        },
    },
}
