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
| Nerd Font | Iconos de la barra de estado (lualine) |

### Linux
```sh
sudo apt update
sudo apt install git curl tar unzip ripgrep fd-find build-essential fontconfig xz-utils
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

Nerd Font (JetBrains Mono):
```sh
mkdir -p ~/.local/share/fonts
curl -fL -o /tmp/JetBrainsMono.tar.xz https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts
fc-cache -f
```

### Mac
```sh
xcode-select --install
brew install neovim git ripgrep fd tree-sitter-cli node go
brew install --cask font-jetbrains-mono-nerd-font
```

Instala Rust desde https://rustup.rs y después:
```sh
rustup component add rust-src
```

### Configurar la fuente
La terminal necesita la Nerd Font para mostrar los iconos. Si no, se verán como cuadrados o interrogantes.

En iTerm2 se puede usar solo para los iconos y mantener la fuente habitual, en Settings → Profiles → Text:
1. Deja tu fuente en "Font" (por ejemplo, Monaco).
2. Marca "Use a different font for non-ASCII text".
3. En "Non-ASCII Font", elige JetBrainsMono Nerd Font con el mismo tamaño.

Las tildes y la `ñ` también se verán con la Nerd Font, porque no son caracteres ASCII.

En otras terminales, selecciona la Nerd Font como fuente principal si no permiten usar una distinta para los símbolos.

## Servidores LSP y parsers

Se instalan solos al abrir Neovim por primera vez. Para comprobarlos:
- `:Mason`: servidores instalados
- `:checkhealth vim.lsp`: servidores activos en el archivo actual
- `:checkhealth nvim-treesitter`: parsers instalados

### Licencia de Intelephense (opcional)

El LSP de PHP funciona sin licencia. La versión de pago añade, entre otras cosas, renombrar (`grn`), ir a la implementación (`gri`), ir al tipo (`grt`) y más acciones de código (`gra`). Se compra en https://intelephense.com

La clave se guarda en `~/.config/intelephense/global/licence.txt`, fuera de este repositorio. No la añadas a git.

En Mac, con la clave copiada en el portapapeles:
```sh
mkdir -p ~/.config/intelephense/global
pbpaste > ~/.config/intelephense/global/licence.txt
chmod 600 ~/.config/intelephense/global/licence.txt
```

En Linux, crea el mismo fichero y pega la clave con un editor:
```sh
mkdir -p ~/.config/intelephense/global
nano ~/.config/intelephense/global/licence.txt
chmod 600 ~/.config/intelephense/global/licence.txt
```

Después, reinicia Neovim y abre un archivo PHP con conexión a internet para activarla.
