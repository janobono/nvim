# nvim

Personal Neovim configuration focused on code navigation, comprehension, review and manual editing. AI-assisted development is handled separately by OpenCode.

Originally based on [Full Neovim Setup from Scratch in 2025](https://www.youtube.com/watch?v=KYDG3AHgYEs&t=168s).

## Principles

- Native Neovim functionality first.
- Minimal dependencies and maintainable Lua configuration.
- Keep only active configuration files.
- Document every custom keybinding.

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
lua/core/keymaps.lua
README.md
CHEATSHEET.md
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
require("core.keymaps")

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

Move the cursor to dismiss an unfocused hover popup. In a focused hover window, use `j` / `k` to scroll and `Ctrl+w c` to close it. Custom diagnostic mappings are listed below.

## Custom keybindings

Leader and local leader: `Space`. All mappings are in normal mode unless otherwise noted. Space itself is disabled in normal and visual modes to serve as the leader.

### Files

| Keys | Action |
| --- | --- |
| `Ctrl+s` | Save file |
| `Ctrl+q` | Quit window |
| `Space s n` | Save without autocommands |

### Editing

| Keys | Action |
| --- | --- |
| `x` | Delete character without yanking |
| `<` (visual) | Decrease indentation and retain selection |
| `>` (visual) | Increase indentation and retain selection |
| `p` (visual) | Paste without replacing register |

### Navigation and search

| Keys | Action |
| --- | --- |
| `Ctrl+d` | Scroll down and center |
| `Ctrl+u` | Scroll up and center |
| `n` | Repeat search and center |
| `N` | Repeat search in reverse and center |
| `Esc` | Clear search highlighting |

### Buffers

Use the native `]b` / `[b` for the next / previous buffer. `Tab` is left unmapped because some terminals cannot distinguish it from `Ctrl+i` (newer jump).

| Keys | Action |
| --- | --- |
| `Space x` | Close buffer (protect unsaved changes) |
| `Space b` | New empty buffer |

### Windows

| Keys | Action |
| --- | --- |
| `Space v` | Vertical split |
| `Space h` | Horizontal split |
| `Space s e` | Equalize window sizes |
| `Space s x` | Close window |
| `Ctrl+h` | Focus left window |
| `Ctrl+j` | Focus lower window |
| `Ctrl+k` | Focus upper window |
| `Ctrl+l` | Focus right window |
| `Up` | Decrease window height |
| `Down` | Increase window height |
| `Left` | Decrease window width |
| `Right` | Increase window width |

### Tabs

| Keys | Action |
| --- | --- |
| `Space t o` | Open tab |
| `Space t x` | Close tab |
| `Space t n` | Next tab |
| `Space t p` | Previous tab |

### Display and diagnostics

| Keys | Action |
| --- | --- |
| `Space l w` | Toggle line wrapping |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `Space d` | Show diagnostic details |
| `Space q` | Open diagnostics location list |

## Native Neovim cheat sheet

A quick reference for everyday use. See [CHEATSHEET.md](CHEATSHEET.md) for a more comprehensive reference and `:help` for the complete documentation.

### Modes

| Keys | Action |
| --- | --- |
| `i` / `a` | Insert before / after cursor |
| `I` / `A` | Insert at first non-blank character / end of line |
| `o` / `O` | Open line below / above |
| `v` / `V` | Visual character / line selection |
| `Ctrl+v` | Visual block selection |
| `Esc` | Return to normal mode |

### Movement

| Keys | Action |
| --- | --- |
| `h j k l` | Left, down, up, right |
| `w` / `b` / `e` | Next word / previous word start / word end |
| `0` / `^` / `$` | Line start / first non-blank / line end |
| `gg` / `G` | Start / end of file |
| `42G` | Go to line 42 |
| `%` | Matching bracket |
| `Ctrl+o` / `Ctrl+i` | Older / newer jump |
| `zz` / `zt` / `zb` | Cursor line at screen center / top / bottom |
| `gd` | Go to local declaration (native, not LSP) |
| `ma` | Set mark a |
| `` `a `` | Jump to mark a |

### Search

| Keys | Action |
| --- | --- |
| `/pattern` / `?pattern` | Search forward / backward |
| `*` / `#` | Search word under cursor forward / backward |
| `f{char}` / `F{char}` | Find character forward / backward on line |
| `;` / `,` | Repeat / reverse character search |
| `:%s/old/new/gc` | Replace throughout file with confirmation |

### Editing

| Keys | Action |
| --- | --- |
| `u` / `Ctrl+r` | Undo / redo |
| `.` | Repeat last change |
| `dd` / `yy` | Delete / yank line |
| `p` / `P` (normal) | Paste after / before cursor |
| `ciw` / `diw` / `yiw` | Change / delete / yank inner word |
| `ci"` | Change inside double quotes |
| `ci(` / `ci{` | Change inside parentheses / braces |
| `gcc` | Toggle line comment |
| `gc` (visual) | Toggle selected comments |
| `==` / `gg=G` | Reindent line / entire file |

### Files and buffers

| Command | Action |
| --- | --- |
| `:e filename` | Open file |
| `:e .` | Open directory browser |
| `:ls` | List buffers |
| `:b number` | Switch to buffer |
| `:w` / `:wa` | Save current / all modified buffers |
| `:q` / `:qa` | Quit window / Neovim |
| `:wqa` | Save all and quit |
| `:checktime` | Check for external file changes |
| `:diffthis` / `:diffoff` | Enable / disable diff in current window |

### Quickfix

| Command | Action |
| --- | --- |
| `:copen` / `:cclose` | Open / close quickfix list |
| `:cnext` / `:cprev` | Next / previous quickfix entry |

### Help

| Command | Action |
| --- | --- |
| `:help topic` | Open documentation |
| `:checkhealth` | Check environment |
| `:map` | List mappings |
| `:nmap` | List normal-mode mappings |
| `:verbose nmap` | List normal-mode mappings and sources |
| `:version` | Show Neovim version |
| `:Tutor` | Interactive Neovim tutorial |

## Maintenance

Update this README whenever configuration or keybindings change. Test changes before committing:

```sh
nvim --headless '+qa'
git diff
```

Remove unused configuration instead of commenting it out. Previous implementations remain available in Git history.
