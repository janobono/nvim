# Neovim Cheat Sheet

A practical native Neovim reference for daily development, code reading and review. No plugins required unless explicitly noted. Custom mappings refer to the proposed janobono/nvim configuration; see README.md for the authoritative configuration reference.

## Notation

`Ctrl+x` means hold Ctrl and press x; `Space x` means press Space then x. `{char}`, `{file}`, `{pattern}` and `{count}` are placeholders. Commands beginning with `:` are entered in command-line mode and executed with Enter. Unless noted, keys are for Normal mode. Press `Esc` to return from Insert or Visual mode.

## 1. Modes

| Keys | Action |
|---|---|
| `Esc` | Return to Normal mode |
| `i` / `a` | Insert before / after cursor |
| `I` / `A` | Insert at first nonblank / end of line |
| `o` / `O` | Open line below / above and insert |
| `v` / `V` | Visual character / line selection |
| `Ctrl+v` | Visual block selection |
| `R` | Replace mode |
| `:` | Command-line mode |
| `Ctrl+o` (Insert) | Execute one Normal-mode command |
| `Ctrl+[` | Alternative to Escape |

## 2. Open files and explore projects

| Command | Action |
|---|---|
| `nvim .` (shell) | Open current directory |
| `nvim file.go` (shell) | Open file |
| `nvim a.go b.go` (shell) | Open multiple files as buffers |
| `nvim -d a.go b.go` (shell) | Compare files |
| `:e file.go` | Open file in current window |
| `:e .` | Browse current directory |
| `:Explore` | Browse directory of current file |
| `:Sexplore` / `:Vexplore` | Browse in horizontal / vertical split |
| `:find file.go` | Find file using the `path` option |
| `:set path+=**` | Add recursive search to path (session only) |
| `:pwd` | Show working directory |
| `:cd directory` | Change working directory globally |
| `:lcd directory` | Change working directory for window |
| `gf` | Open filename under cursor using path |
| `Ctrl+w f` | Open filename under cursor in split |
| `:e %:h/` then Tab | Complete path relative to current file directory |

In the built-in netrw explorer: `j/k` move, Enter opens, `-` goes to parent, `R` renames, `D` deletes (use with care), `%` creates a file, `d` creates a directory, `?` opens help. Explorer-specific mappings may override global mappings.

## 3. Buffers, windows and tabs

A buffer is a loaded file or other text. A window is a view of a buffer. A tab page is a collection of windows. Opening another file does not normally delete the previous buffer.

### Buffers

| Native command / key | Action | Custom shortcut |
|---|---|---|
| `:ls` | List buffers | |
| `:bnext` | Next buffer | `Tab` |
| `:bprevious` | Previous buffer | `Shift+Tab` |
| `:b 2` | Select buffer number 2 | |
| `:b partial-name` | Select matching buffer | |
| `Ctrl+^` or `Ctrl+6` | Alternate buffer | |
| `:bfirst` / `:blast` | First / last buffer | |
| `:bdelete` | Delete buffer (protects unsaved changes) | `Space x` |
| `:enew` | New empty buffer | `Space b` |
| `:bufdo command` | Execute command in listed buffers | |

### Windows

| Native command / key | Action | Custom shortcut |
|---|---|---|
| `:split file` | Horizontal split | `Space h` (current buffer) |
| `:vsplit file` | Vertical split | `Space v` (current buffer) |
| `Ctrl+w h/j/k/l` | Focus left/down/up/right | `Ctrl+h/j/k/l` |
| `Ctrl+w w` | Cycle windows | |
| `Ctrl+w p` | Previous window | |
| `Ctrl+w =` | Equalize sizes | `Space s e` |
| `Ctrl+w +` / `-` | Change height | `Down` / `Up` |
| `Ctrl+w >` / `<` | Change width | `Right` / `Left` |
| `Ctrl+w H/J/K/L` | Move window to edge | |
| `:close` | Close current window | `Space x s` |
| `:only` | Close other windows | |

### Tabs

| Native command / key | Action | Custom shortcut |
|---|---|---|
| `:tabnew file` | New tab page | `Space t o` (empty) |
| `gt` / `gT` | Next / previous tab | `Space t n` / `Space t p` |
| `3gt` | Go to tab 3 | |
| `:tabs` | List tabs | |
| `:tabclose` | Close tab | `Space t x` |
| `:tabonly` | Close other tabs | |

## 4. Movement and code reading

| Keys | Action |
|---|---|
| `h j k l` | Left, down, up, right |
| `w` / `b` / `e` | Next word start / previous start / word end |
| `W` / `B` / `E` | Same using whitespace-delimited WORDs |
| `ge` | Previous word end |
| `0` / `^` / `$` | Line start / first nonblank / line end |
| `g_` | Last nonblank character |
| `gg` / `G` | First / last line |
| `42G` or `:42` | Go to line 42 |
| `5j` | Move down five lines |
| `f{char}` / `F{char}` | Find character forward / backward on line |
| `t{char}` / `T{char}` | Move just before / after character |
| `;` / `,` | Repeat / reverse character search |
| `%` | Matching bracket or supported matching construct |
| `{` / `}` | Previous / next paragraph |
| `(` / `)` | Previous / next sentence |
| `[[` / `]]` | Previous / next section (filetype dependent) |
| `H` / `M` / `L` | Top / middle / bottom of visible window |
| `Ctrl+d` / `Ctrl+u` | Half-page down / up (custom: centered) |
| `Ctrl+f` / `Ctrl+b` | Page down / up |
| `Ctrl+e` / `Ctrl+y` | Scroll one line down / up |
| `zz` / `zt` / `zb` | Cursor line at center / top / bottom |
| `gj` / `gk` | Move by displayed line when wrapped |
| `:setlocal wrap!` | Toggle wrapping (custom: `Space l w`) |

## 5. Jumps, marks and changes

| Keys / command | Action |
|---|---|
| `Ctrl+o` / `Ctrl+i` | Older / newer jump |
| `:jumps` | Show jump list |
| `ma` | Set local mark a |
| `'a` | Jump to mark line |
| `` `a `` | Jump to exact mark position |
| `mA` | Set global mark A (across files) |
| `:marks` | List marks |
| `''` | Previous jump line |
| `g;` / `g,` | Older / newer change position |
| `:changes` | List changes |
| `gi` | Resume insertion at last Insert-mode position |

Note: Some terminals encode Ctrl+i and Tab identically. If the custom Tab mapping intercepts jump-forward, use `:jumps` to inspect history and revisit the mapping if needed.

## 6. Search and replace

| Keys / command | Action |
|---|---|
| `/pattern` / `?pattern` | Search forward / backward |
| `n` / `N` | Repeat / reverse search (custom: centered) |
| `*` / `#` | Search word under cursor forward / backward |
| `g*` / `g#` | Search without whole-word restriction |
| `/pattern\c` / `/pattern\C` | Force case-insensitive / sensitive search |
| `/\Vliteral` | Very nomagic search (mostly literal) |
| `:nohlsearch` | Clear search highlight (custom: Esc) |
| `:s/old/new/g` | Replace all matches on current line |
| `:%s/old/new/g` | Replace all matches in file |
| `:%s/old/new/gc` | Replace with confirmation |
| `:10,20s/old/new/g` | Replace in lines 10–20 |
| `:'<,'>s/old/new/g` | Replace in selected line range |
| `:%s/old//gn` | Count matches without changing text |

### Project-wide search

```vim
:set grepprg=rg\ --vimgrep\ --smart-case
:set grepformat=%f:%l:%c:%m
:grep SomeClass .
:copen
```

These settings are session-local unless added to configuration. Ripgrep respects ignore files by default. For native Vim-regex search use `:vimgrep /pattern/j **/*.go` (may include ignored files and be slow).

| Command | Action |
|---|---|
| `:copen` / `:cclose` | Open / close quickfix list |
| `:cnext` / `:cprev` | Next / previous result |
| `:cfirst` / `:clast` | First / last result |
| `:colder` / `:cnewer` | Older / newer quickfix list |
| `:lopen` / `:lclose` | Open / close window-local location list |
| `:lnext` / `:lprev` | Next / previous location entry |

## 7. Editing grammar

Combine an operator with a motion or text object: `d` + `w` = delete to next word; `c` + `iw` = change inner word; `y` + `ap` = yank a paragraph. Counts multiply: `3dw` deletes across three word motions.

| Operator | Action |
|---|---|
| `d` / `c` / `y` | Delete / change / yank |
| `>` / `<` | Indent / unindent |
| `=` | Reindent |
| `g~` / `gu` / `gU` | Toggle case / lowercase / uppercase |
| `gc` | Toggle comments (native in modern Neovim) |

| Text object | Meaning |
|---|---|
| `iw` / `aw` | Inner / around word |
| `iW` / `aW` | Inner / around WORD |
| `i"` / `a"` | Inside / including double quotes |
| `i'` / `a'` | Inside / including single quotes |
| `i(` / `a(` | Inside / including parentheses |
| `i[` / `a[` | Inside / including square brackets |
| `i{` / `a{` | Inside / including braces |
| `it` / `at` | Inside / including tag |
| `ip` / `ap` | Inner / around paragraph |

| Keys | Action |
|---|---|
| `dd` / `yy` / `cc` | Delete / yank / change line |
| `D` / `C` | Delete / change to end of line |
| `x` / `X` | Delete character under / before cursor (custom x uses black-hole register) |
| `r{char}` | Replace one character |
| `s` | Delete character and enter Insert mode |
| `p` / `P` | Paste after / before cursor |
| `J` / `gJ` | Join lines with / without inserted space |
| `u` / `Ctrl+r` | Undo / redo |
| `.` | Repeat last change |
| `~` | Toggle character case |
| `Ctrl+a` / `Ctrl+x` | Increment / decrement number |
| `gcc` | Toggle current line comment |
| `==` / `gg=G` | Reindent line / entire file |

## 8. Visual selection

| Keys | Action |
|---|---|
| `v` / `V` / `Ctrl+v` | Character / line / block selection |
| `o` | Switch active selection endpoint |
| `gv` | Restore previous selection |
| `viw` / `vi{` | Select inner word / brace contents |
| `y` / `d` / `c` | Yank / delete / change selection |
| `>` / `<` | Indent / unindent (custom: retain selection) |
| `p` | Replace selection (custom: preserve yank register) |
| `gc` | Toggle comments in selection |
| `I` / `A` (block) | Insert before / append after block; Esc applies to lines |

## 9. Registers and macros

| Keys / command | Action |
|---|---|
| `:registers` | Show registers |
| `"ayy` / `"ap` | Yank line to register a / paste register a |
| `"0p` | Paste last yank |
| `"_dd` | Delete without storing text |
| `"+y` / `"+p` | System clipboard yank / paste (provider required) |
| `Ctrl+r a` (Insert) | Insert register a |
| `qa` | Record macro in register a |
| `q` | Stop recording |
| `@a` / `@@` | Execute macro a / repeat last macro |
| `10@a` | Execute macro ten times |

## 10. Saving, quitting and external changes

| Command | Action | Custom shortcut |
|---|---|---|
| `:w` | Save file | `Ctrl+s` |
| `:wa` | Save all modified buffers | |
| `:noautocmd w` | Save without autocommands | `Space s n` |
| `:w newfile` | Write contents to another file | |
| `:saveas newfile` | Save and switch to new filename | |
| `:q` | Quit window | `Ctrl+q` |
| `:qa` | Quit all windows | |
| `:wq` / `:wqa` | Save and quit window / all | |
| `:q!` | Quit without saving current changes (careful) | |
| `:e!` | Reload and discard unsaved buffer changes (careful) | |
| `:checktime` | Check external file changes | |
| `:undolist` | List undo branches | |
| `:earlier 5m` / `:later 5m` | Navigate undo history by time | |

With `autoread`, externally changed files can reload when Neovim detects the change, provided there are no unsaved local edits. Persistent undo is enabled in the proposed configuration.

## 11. Diff and Git review

| Command / keys | Action |
|---|---|
| `:diffthis` | Enable diff in current window (repeat in other window) |
| `:diffoff!` | Disable diff in all windows of tab |
| `:diffupdate` | Refresh diff |
| `]c` / `[c` | Next / previous difference in diff mode |
| `do` / `dp` | Obtain / put difference (modifies buffer) |
| `:!git status -sb` | Run Git status |
| `:!git diff` | Run Git diff |
| `:!git diff --staged` | Review staged changes |

## 12. Terminal and external tools

| Command / keys | Action |
|---|---|
| `:!command` | Run shell command |
| `:terminal` | Open terminal buffer |
| `i` (terminal Normal mode) | Enter terminal input mode |
| `Ctrl+\\` then `Ctrl+n` | Leave terminal input mode |
| `:read !command` | Insert command output below cursor |
| `:%!gofmt` | Filter whole buffer through gofmt (review result; undo if needed) |
| `:make` | Run configured makeprg and populate quickfix |

For Go, run `go test ./...`, `go vet ./...` and `git diff` in your separate shell. OpenCode remains independent.

## 13. Diagnostics and LSP

LSP navigation requires a configured, attached language server; installing Neovim alone does not provide one. Diagnostics require a diagnostic producer.

| Keys / command | Action |
|---|---|
| `[d` / `]d` | Previous / next diagnostic (custom: floating details) |
| `Space d` | Show diagnostic details (custom) |
| `Space q` | Diagnostics location list (custom) |
| `K` | Hover documentation when LSP mapping is active |
| `grr` | References (modern default LSP mapping) |
| `gri` | Implementations (modern default LSP mapping) |
| `grn` | Rename symbol (modern default LSP mapping) |
| `gra` | Code actions (modern default LSP mapping) |
| `grt` | Type definition (modern default LSP mapping) |
| `:lua vim.lsp.buf.definition()` | Go to definition |
| `:lua vim.lsp.buf.format()` | Request formatting |
| `:checkhealth vim.lsp` | Inspect LSP health |

## 14. Folds and display

| Keys / command | Action |
|---|---|
| `za` / `zo` / `zc` | Toggle / open / close fold |
| `zR` / `zM` | Open / close all folds |
| `zf` + motion | Create manual fold (manual fold method) |
| `:set foldmethod?` | Inspect fold method |
| `:setlocal number!` | Toggle line numbers |
| `:setlocal relativenumber!` | Toggle relative numbers |
| `:colorscheme` | Show active colorscheme |
| `:colorscheme` then Space and Tab | Complete available colorschemes |

## 15. Help and troubleshooting

| Command | Action |
|---|---|
| `:help` | Open built-in manual |
| `:help {topic}` | Search help, e.g. `:help buffers` |
| `:helpgrep pattern` | Search help text into quickfix |
| `:Tutor` | Interactive Vim tutorial |
| `:checkhealth` | Environment health |
| `:messages` | Previous messages and errors |
| `:version` | Version and build |
| `:set option?` | Show option value |
| `:verbose set option?` | Show value and where last set |
| `:nmap` / `:xmap` | List Normal / Visual mappings |
| `:verbose nmap <Tab>` | Inspect mapping and its source |
| `:lua print(vim.fn.stdpath("config"))` | Show configuration directory |
| `nvim --clean` (shell) | Start without user configuration |
| `nvim --headless '+qa'` (shell) | Smoke-test startup |

## 16. Daily practice: start here

1. Open a project with `nvim .`, choose a file and read it.
2. Open another file with `:Explore` or `:e path`.
3. Switch buffers with Tab, Shift+Tab and Ctrl+^; inspect `:ls`.
4. Split with Space v and navigate with Ctrl+h/l.
5. Search with `/`, move with `n/N`, and practice `Ctrl+o`.
6. Make a small edit with `ciw`, save with Ctrl+s and undo with `u`.
7. Review changes in your separate shell using `git diff`.

Learn commands as you need them. Keep this reference in a buffer or a separate terminal; there is no need to memorize everything at once.
