# nvim
NeoVim Config

Requiere Neovim 0.12 o superior.

## Instalar dependencias:

| Dependencia | Para qué se usa |
|---|---|
| git, curl, tar, unzip | Descargar plugins, parsers y servidores LSP |
| ripgrep | Buscar texto con Telescope (`<leader>fg`, `<leader>fw`) |
| fd | Buscar archivos más rápido (opcional) |
| Compilador de C y tree-sitter-cli (0.26.1+) | Compilar los parsers de Treesitter |
| Node.js y npm | LSP de PHP, JavaScript, TypeScript, Python, HTML y CSS |
| Go | LSP de Go (gopls) |
| Rust (rustup) y rust-src | LSP de Rust (rust-analyzer) |

### Linux
```sh
sudo apt update
sudo apt install git curl tar unzip ripgrep fd-find build-essential
```

Las versiones de apt pueden ser antiguas, así que instala aparte:
- Neovim: https://github.com/neovim/neovim/releases
- Node.js: https://nodejs.org/en/download
- Go: https://go.dev/doc/install
- Rust: https://rustup.rs

Y después:
```sh
rustup component add rust-src
cargo install --locked tree-sitter-cli
```

### Mac
```sh
xcode-select --install
brew install neovim git ripgrep fd tree-sitter-cli node go
```

Instala Rust desde https://rustup.rs y después:
```sh
rustup component add rust-src
```

## Servidores LSP y parsers

Se instalan solos al abrir Neovim por primera vez. Para comprobarlos:
- `:Mason`: servidores instalados
- `:checkhealth vim.lsp`: servidores activos en el archivo actual
- `:checkhealth nvim-treesitter`: parsers instalados
