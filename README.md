# nvim

Personal Neovim configuration focused on code navigation, comprehension, review and manual editing. AI-assisted development is handled separately by OpenCode.

Originally based on [Full Neovim Setup from Scratch in 2025](https://www.youtube.com/watch?v=KYDG3AHgYEs&t=168s).

## Principles

- Native Neovim functionality first.
- Minimal dependencies and maintainable Lua configuration.
- Keep only active configuration files.
- Use Neovim's default keybindings; no custom mappings.

## Requirements

- Neovim 0.13
- Git
- Ripgrep
- A compatible clipboard provider for system clipboard integration
- Go and `gopls` for Go language support (optional for other languages)
- Node.js and npm for JavaScript, TypeScript, HTML, CSS and JSON language support (optional)

## Installation

```sh
git clone https://github.com/janobono/nvim.git ~/.config/nvim
```

## Configuration

```text
init.lua
lsp/gopls.lua
lsp/ts_ls.lua
lsp/html.lua
lsp/cssls.lua
lsp/jsonls.lua
lua/core/options.lua
README.md
CHEATSHEET.md
ZED.md
```

Persistent undo and automatic reloading of detected external file changes are enabled. Modified buffers are not silently reloaded.

## Go language support

Go support uses the native Neovim LSP client and `gopls`, without external Neovim plugins. OpenCode remains independent.

Install the language server into the local executable directory (ensure `~/.local/bin` is on `PATH`):

```sh
GOBIN="$HOME/.local/bin" go install golang.org/x/tools/gopls@latest
command -v gopls
gopls version
```

The server configuration is in `lsp/gopls.lua`:

```lua
return {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork" },
    root_markers = { "go.work", "go.mod", ".git" },
    settings = {
        gopls = {
            semanticTokens = true,
        },
    },
}
```

It is enabled in `init.lua` together with the other language servers (see below).

Open a Go source file inside a project and run `:checkhealth vim.lsp` to verify that `gopls` is attached. Use `:Inspect` to inspect highlighting groups, including semantic tokens.

## Web language support

JavaScript, TypeScript, JSX, TSX, HTML, CSS, SCSS, Less, JSON and JSONC use the native Neovim LSP client with external language server executables. No Neovim plugins are required.

Install the servers using the existing npm global prefix (`~/.local/opt/node` on this workstation). Ensure its `bin` directory is on `PATH`.

```sh
npm config get prefix
npm install -g typescript@latest vscode-langservers-extracted
tsc --version
command -v vscode-html-language-server
command -v vscode-css-language-server
command -v vscode-json-language-server
```

| Configuration | Executable | Languages |
| --- | --- | --- |
| `lsp/ts_ls.lua` | `tsc --lsp` (TypeScript 7 or newer) | JavaScript, TypeScript, JSX, TSX |
| `lsp/html.lua` | `vscode-html-language-server` | HTML |
| `lsp/cssls.lua` | `vscode-css-language-server` | CSS, SCSS, Less |
| `lsp/jsonls.lua` | `vscode-json-language-server` | JSON, JSONC |

All four servers use `--stdio`. The TypeScript server is built into TypeScript 7; `typescript-language-server` is not needed. The global `tsc` is used even in projects that pin an older TypeScript version. The TypeScript server uses `tsconfig.json`, `jsconfig.json`, `package.json` and `.git` as root markers; the other web servers use `package.json` and `.git`. HTML and JSON formatting capabilities are enabled, and CSS validation is enabled. Automatic formatting on save is not configured.

## Enabling language servers

The complete `init.lua`:

```lua
require("core.options")

vim.lsp.enable({
    "gopls",
    "ts_ls",
    "html",
    "cssls",
    "jsonls",
})
```

Servers attach to matching filetypes. Install the external executables for the languages you use.

### Verification

Open a relevant source file inside a project and run:

```vim
:checkhealth vim.lsp
```

Check that the expected server appears under active clients and that the project root is correct. Use `:set filetype?` to troubleshoot filetype detection and `:Inspect` to inspect highlighting. Semantic highlighting depends on server capabilities; basic syntax highlighting is built into Neovim.

Go support has been verified; web language servers should be tested individually after installation.

### Native LSP keybindings

These mappings are provided by Neovim, not by custom plugins. Availability depends on the attached server's capabilities.

| Keys | Action |
| --- | --- |
| `K` | Show hover documentation |
| `K` again | Focus the hover window |
| `Ctrl+]` | Jump to definition via LSP tag support |
| `Ctrl+o` / `Ctrl+i` | Older / newer jump |
| `grr` | Find references |
| `gri` | Find implementations |
| `grt` | Go to type definition |
| `grn` | Rename symbol |
| `gra` | Code actions |
| `gO` | Document symbols |

Move the cursor to dismiss an unfocused hover popup. In a focused hover window, use `j` / `k` to scroll and `Ctrl+w c` to close it.

## Keybindings

There are no custom keybindings: every key works as documented in the Neovim manual. See [CHEATSHEET.md](CHEATSHEET.md) for a full reference, `:help quickref` for the built-in summary and `:help index` for every key in every mode.

## Zed

See [ZED.md](ZED.md) for matching Zed editor settings.

## Maintenance

Update this README whenever the configuration changes. Test changes before committing:

```sh
nvim --headless '+qa'
git diff
```

Remove unused configuration instead of commenting it out. Previous implementations remain available in Git history.
