# Neovim Cheat Sheet

Default keys and commands for Neovim 0.13, with no plugins and no custom mappings. Checked against the built-in manual.

This covers everyday use and most of the rest. The complete lists ship with Neovim and always match your version:

| Command | Contents |
|---|---|
| `:help quickref` | Official cheat sheet, including all options |
| `:help index` | Every key in every mode |
| `:help ex-cmd-index` | Every `:` command |
| `:help default-mappings` | Mappings Neovim adds on top of Vim |
| `:Tutor` | Interactive lesson (about 30 minutes) |

## Notation

- `Ctrl+x`: hold Ctrl and press x. `Ctrl+w v`: press Ctrl+w, release, then press v.
- `{motion}`, `{char}`, `{pattern}`, `{file}`: replace with your own value.
- `N`: an optional number typed first, for example `5j`.
- Keys are for Normal mode unless noted. Commands starting with `:` end with Enter.
- A **word** ends at punctuation; a **WORD** ends only at whitespace.

## Survival kit

| Keys | Action |
|---|---|
| `Esc` | Back to Normal mode |
| `i` | Start typing |
| `:w` | Save |
| `:q` / `:q!` | Quit / quit and discard changes |
| `ZZ` / `ZQ` | Save and close window / close without saving |
| `u` / `Ctrl+r` | Undo / redo |
| `/text` then `n` | Search, then next match |
| `Ctrl+c` | Interrupt a running command |

## 1. Entering Insert mode

| Keys | Action |
|---|---|
| `i` / `a` | Insert before / after cursor |
| `I` / `A` | Insert at first nonblank / end of line |
| `gI` | Insert in column 1 |
| `gi` | Insert where you last stopped inserting |
| `o` / `O` | New line below / above |
| `s` / `S` | Delete character / line and insert |
| `R` / `gR` | Replace mode / virtual replace mode |

## 2. Keys in Insert mode

| Keys | Action |
|---|---|
| `Esc` or `Ctrl+[` | Return to Normal mode |
| `Ctrl+o` | Run one Normal-mode command |
| `Ctrl+w` / `Ctrl+u` | Delete previous word / entered text in line |
| `Ctrl+h` / `Ctrl+j` | Backspace / new line |
| `Ctrl+t` / `Ctrl+d` | Indent / unindent line |
| `Ctrl+r {register}` | Insert register contents (`Ctrl+r +` for the clipboard) |
| `Ctrl+a` | Insert previously inserted text |
| `Ctrl+e` / `Ctrl+y` | Copy character from line below / above |
| `Ctrl+v {char}` | Insert character literally |
| `Ctrl+k {a}{b}` | Insert special character (`:digraphs` lists them) |
| `Ctrl+s` | Show function signature (LSP) |
| `Tab` / `Shift+Tab` | Next / previous snippet field, when a snippet is active |

### Completion

| Keys | Action |
|---|---|
| `Ctrl+n` / `Ctrl+p` | Complete keyword, or next / previous match |
| `Ctrl+x Ctrl+o` | Omni completion (LSP) |
| `Ctrl+x Ctrl+f` | File names |
| `Ctrl+x Ctrl+l` | Whole lines |
| `Ctrl+x Ctrl+]` | Tags |
| `Ctrl+x Ctrl+k` | Dictionary words |
| `Ctrl+x s` | Spelling suggestions |
| `Ctrl+y` / `Ctrl+e` | Accept / cancel |

## 3. Movement

### Within a line

| Keys | Action |
|---|---|
| `h` / `l` | Left / right |
| `0` / `^` / `$` | Line start / first nonblank / line end |
| `g_` | Last nonblank character |
| `N\|` | Go to column N |
| `f{char}` / `F{char}` | To character, forward / backward |
| `t{char}` / `T{char}` | Until just before character, forward / backward |
| `;` / `,` | Repeat last `f` `t` `F` `T` / in reverse |

### By word and text

| Keys | Action |
|---|---|
| `w` / `b` / `e` / `ge` | Next word / previous word / word end / previous word end |
| `W` / `B` / `E` / `gE` | Same for WORDs |
| `(` / `)` | Previous / next sentence |
| `{` / `}` | Previous / next paragraph |
| `[[` / `]]` | Previous / next section (depends on filetype) |

### By line and file

| Keys | Action |
|---|---|
| `j` / `k` | Down / up |
| `gj` / `gk` | Down / up by screen line, when wrapped |
| `+` / `-` | First nonblank of next / previous line |
| `gg` / `G` | First / last line |
| `NG` or `:N` | Go to line N |
| `N%` | Go to N percent of the file |
| `H` / `M` / `L` | Top / middle / bottom of window |

### By code structure

| Keys | Action |
|---|---|
| `%` | Matching bracket |
| `[(` / `])` | Enclosing `(` / `)` |
| `[{` / `]}` | Enclosing `{` / `}` |
| `[m` / `]m` | Previous method start / next method end |
| `[/` / `]/` | Previous comment start / next comment end |
| `gd` / `gD` | Local / file-wide declaration (text search, not LSP) |

### Scrolling

| Keys | Action |
|---|---|
| `Ctrl+d` / `Ctrl+u` | Half page down / up |
| `Ctrl+f` / `Ctrl+b` | Page down / up |
| `Ctrl+e` / `Ctrl+y` | One line down / up |
| `zz` / `zt` / `zb` | Put cursor line at center / top / bottom |
| `zh` / `zl` | Scroll left / right, when not wrapped |
| `zH` / `zL` | Scroll half a screen left / right |

## 4. Jumps, marks and changes

| Keys | Action |
|---|---|
| `Ctrl+o` / `Ctrl+i` | Older / newer position in jump list |
| ``` `` ``` / `''` | Previous position / its line |
| `m{a-z}` | Set mark in this file |
| `m{A-Z}` | Set mark that works across files |
| `` `a `` / `'a` | Go to mark a / its line |
| `` `. `` | Last change |
| `` `[ `` / `` `] `` | Start / end of last changed or yanked text |
| `` [` `` / `` ]` `` | Previous / next lowercase mark |
| `g;` / `g,` | Older / newer change |
| `:jumps` / `:marks` / `:changes` | Show the lists |
| `:delmarks a` / `:delmarks!` | Delete mark a / all lowercase marks |

## 5. Editing grammar

Combine **operator + motion** or **operator + text object**. `dw` deletes to the next word, `ciw` changes the word, `yap` yanks a paragraph. Double the operator to act on the line: `dd`, `yy`, `>>`. Add a count: `3dd`, `d2w`.

| Operator | Action |
|---|---|
| `d` / `c` / `y` | Delete / change / yank (copy) |
| `>` / `<` | Indent / unindent |
| `=` | Auto-indent |
| `gq` / `gw` | Format text / same, keeping the cursor in place |
| `gc` | Toggle comment |
| `g~` / `gu` / `gU` | Swap case / lowercase / uppercase |
| `g?` | Rot13 |
| `!` | Filter through a shell command |
| `zf` | Create fold |

### Text objects

Use after an operator or in Visual mode. `i` means inner, `a` includes the surroundings.

| Object | Meaning |
|---|---|
| `iw` / `aw`, `iW` / `aW` | Word, WORD |
| `is` / `as`, `ip` / `ap` | Sentence, paragraph |
| `i"` `i'` `` i` `` / `a"` `a'` `` a` `` | Quoted string |
| `i(` / `a(` or `ib` / `ab` | Parentheses |
| `i{` / `a{` or `iB` / `aB` | Braces |
| `i[` / `a[`, `i<` / `a<` | Square brackets, angle brackets |
| `it` / `at` | HTML or XML tag |
| `il` | Line without surrounding whitespace |
| `al` | Entire buffer |
| `gc` | Comment block (after an operator, for example `dgc`) |
| `in` / `an` | Child / parent syntax node |
| `gn` / `gN` | Next / previous search match |

## 6. Quick edits

| Keys | Action |
|---|---|
| `x` / `X` | Delete character under / before cursor |
| `r{char}` | Replace one character |
| `dd` / `cc` / `yy` | Delete / change / yank line |
| `D` / `C` / `Y` | Delete / change / yank to end of line |
| `p` / `P` | Paste after / before cursor |
| `gp` / `gP` | Same, leaving the cursor after the text |
| `]p` / `[p` | Paste below / above with matching indent |
| `J` / `gJ` | Join lines with / without a space |
| `.` | Repeat last change |
| `~` | Swap case of character |
| `Ctrl+a` / `Ctrl+x` | Increase / decrease number |
| `gcc` | Toggle comment on line |
| `>>` / `<<` / `==` | Indent / unindent / auto-indent line |
| `gg=G` | Auto-indent file |
| `[Space` / `]Space` | Add empty line above / below |
| `xp` | Swap two characters |
| `ddp` | Swap two lines |
| `:m +1` / `:m -2` | Move line down / up |
| `:t.` | Duplicate line |
| `:sort` / `:sort u` | Sort lines / and remove duplicates |

### Undo

| Keys | Action |
|---|---|
| `u` / `Ctrl+r` | Undo / redo |
| `U` | Undo all latest changes on one line |
| `g-` / `g+` | Older / newer text state, across undo branches |
| `:earlier 5m` / `:later 5m` | Go back / forward in time |
| `:undolist` | List undo branches |
| `:packadd nvim.undotree` then `:Undotree` | Browse undo history |

## 7. Visual mode

| Keys | Action |
|---|---|
| `v` / `V` / `Ctrl+v` | Select characters / lines / block |
| `gv` | Reselect previous selection |
| `o` / `O` | Move to other end / other corner of block |
| `d` / `c` / `y` | Delete / change / yank |
| `p` / `P` | Replace selection / same, keeping the register |
| `>` / `<` / `=` | Indent / unindent / auto-indent |
| `u` / `U` / `~` | Lowercase / uppercase / swap case |
| `J` / `gc` / `gq` | Join / toggle comment / format |
| `r{char}` | Replace every character |
| `*` / `#` | Search for selection forward / backward |
| `:` | Run a command on the selected lines |
| `I` / `A` | In a block: insert before / after on every line (applied on Esc) |
| `$A` | In a block: append at the end of every line |
| `Ctrl+a` / `g Ctrl+a` | Increase numbers / make an increasing sequence |
| `an` / `in` | Expand / shrink selection by syntax node |
| `]n` / `[n` | Select next / previous syntax node |

## 8. Multiple cursors

New in Neovim 0.13. See `:help multicursor`.

| Keys | Action |
|---|---|
| `Q` | Add or remove a cursor here |
| `Ctrl+LeftClick` | Add or remove a cursor at the mouse |
| `zq{motion}` | Add cursors at every target of a motion |
| `zq*` | Add cursors at every match of the word under the cursor |
| `Q` (Visual) | Add a cursor on each selected line |
| `q=` | Toggle follow mode, where all cursors move together |
| `]C` / `[C` | Next / previous cursor |
| `g Ctrl+a` | Insert 1, 2, 3... at the cursors |
| `Ctrl+l` | Clear cursors |
| `gQ` | Restore cleared cursors |

Example: `zq*` then `gvc` changes every match of the word under the cursor.

## 9. Search and replace

| Keys | Action |
|---|---|
| `/{pattern}` / `?{pattern}` | Search forward / backward |
| `n` / `N` | Next / previous match |
| `*` / `#` | Search word under cursor forward / backward |
| `g*` / `g#` | Same, also matching inside longer words |
| `Ctrl+g` / `Ctrl+t` | Next / previous match while still typing the search |
| `Ctrl+l` | Clear search highlighting and redraw |
| `cgn` then `.` | Change next match, then repeat on the following one |

| Pattern | Meaning |
|---|---|
| `\c` / `\C` | Ignore / match case |
| `\<word\>` | Whole word |
| `\v` | "Very magic": fewer backslashes needed |
| `\V` | Mostly literal text |

| Command | Action |
|---|---|
| `:s/old/new/g` | Replace in line |
| `:%s/old/new/g` | Replace in file |
| `:%s/old/new/gc` | Replace with confirmation |
| `:'<,'>s/old/new/g` | Replace in selected lines (`:` in Visual mode adds the range) |
| `:%s/old//gn` | Count matches only |
| `&` / `g&` | Repeat last replacement on line / file |
| `:g/{pattern}/d` | Delete matching lines |
| `:v/{pattern}/d` | Delete lines that do not match |
| `:g/{pattern}/normal {keys}` | Run Normal-mode keys on matching lines |

## 10. Registers and macros

| Keys | Action |
|---|---|
| `"{register}` | Use a register for the next yank, delete or paste |
| `"ayy` / `"Ayy` / `"ap` | Yank line to a / append to a / paste a |
| `"+y` / `"+p` | Copy to / paste from system clipboard |
| `"0p` | Paste last yank, unaffected by deletes |
| `"_d` | Delete without saving to a register |
| `:registers` | Show registers |
| `q{a-z}` ... `q` | Record macro |
| `@{a-z}` / `@@` | Run macro / repeat it |
| `N@a` | Run macro N times |
| `@:` | Repeat last `:` command |

This configuration sets `clipboard=unnamedplus`, so plain `y`, `d`, `c`, `x` and `p` already use the system clipboard.

| Register | Contents |
|---|---|
| `"` | Last delete or yank |
| `0` | Last yank |
| `1` to `9` | Recent deletes, newest first |
| `-` | Last delete smaller than a line |
| `+` / `*` | System clipboard / primary selection |
| `%` / `#` | Current / alternate file name |
| `/` / `:` / `.` | Last search / command / inserted text |
| `=` | Result of an expression |

## 11. Files

| Command | Action |
|---|---|
| `:e {file}` | Open file |
| `:e!` | Reload file and discard changes |
| `:w` / `:w {file}` / `:wa` | Save / save a copy / save all |
| `:saveas {file}` | Save under a new name and switch to it |
| `:up` | Save only if changed |
| `:wq` or `:x` / `:wqa` | Save and quit / save all and quit |
| `:q` / `:qa` / `:qa!` | Quit window / everything / everything, discarding changes |
| `:find **/*part*` then Tab | Find file by part of its name |
| `:e %:h/` then Tab | Open a file next to the current one |
| `:r {file}` / `:r !{cmd}` | Insert file / command output |
| `:oldfiles` / `:browse oldfiles` | List recent files / choose one |
| `:checktime` | Check for changes made outside Neovim |
| `gf` / `gF` | Open file under cursor / at its line number |
| `gx` | Open link or file with the system app |
| `Ctrl+g` | Show file name and position |
| `:pwd` / `:cd {dir}` / `:lcd {dir}` | Show / change directory / for this window only |

### Directory browser

`nvim .`, `:e .` or `:e %:h` opens a directory. It only lists files; use the shell to create, rename or delete them.

| Keys | Action |
|---|---|
| `Enter` | Open |
| `a` / `o` | Open in vertical / horizontal split |
| `-` | Parent directory |
| `R` | Reload |
| `Ctrl+^` | Back to the previous file |

The older netrw browser is still available with `:Explore`, `:Sexplore` and `:Vexplore`. There, `%` creates a file, `d` creates a directory, `R` renames and `D` deletes.

## 12. Buffers, windows and tabs

A buffer is an open file, a window shows a buffer, and a tab is a layout of windows.

### Buffers

| Keys | Action |
|---|---|
| `:ls` | List buffers |
| `]b` / `[b` | Next / previous buffer |
| `]B` / `[B` | Last / first buffer |
| `Ctrl+^` | Switch to the alternate (previous) file |
| `:b {number}` / `:b {name}` | Go to buffer; part of the name is enough |
| `:bd` | Close buffer and its windows |
| `:enew` | New empty buffer |
| `:bufdo {cmd}` | Run command in every buffer |

### Windows

| Keys | Action |
|---|---|
| `Ctrl+w s` / `Ctrl+w v` | Split horizontally / vertically |
| `:sp {file}` / `:vs {file}` | Open file in a split |
| `Ctrl+w h` `j` `k` `l` | Go left / down / up / right |
| `Ctrl+w w` / `Ctrl+w p` | Next / last used window |
| `Ctrl+w t` / `Ctrl+w b` | Top / bottom window |
| `Ctrl+w c` / `Ctrl+w q` | Close window / quit window |
| `Ctrl+w o` | Close all other windows |
| `Ctrl+w =` | Make all windows equal |
| `Ctrl+w +` / `-` | Taller / shorter (`5 Ctrl+w +` for five lines) |
| `Ctrl+w >` / `<` | Wider / narrower |
| `Ctrl+w _` / `Ctrl+w \|` | Maximum height / width |
| `Ctrl+w H` `J` `K` `L` | Move window to the left / bottom / top / right |
| `Ctrl+w x` / `Ctrl+w r` | Exchange / rotate windows |
| `Ctrl+w T` | Move window to a new tab |
| `Ctrl+w f` | Open file under cursor in a split |
| `Ctrl+w ]` | Open definition in a split |

### Tabs

| Keys | Action |
|---|---|
| `:tabnew {file}` | New tab |
| `gt` / `gT` | Next / previous tab |
| `Ngt` | Go to tab N |
| `g Tab` | Last used tab |
| `Ctrl+w gf` | Open file under cursor in a new tab |
| `:tabc` / `:tabo` | Close tab / close other tabs |
| `:tabs` / `:tabm {N}` | List tabs / move tab |

## 13. Project search and lists

`:grep` uses ripgrep and fills the quickfix list, a list of locations you can step through.

| Command | Action |
|---|---|
| `:grep! {pattern}` | Search project without jumping to the first match |
| `:grep! "two words"` | Quote patterns with spaces or shell characters |
| `:grep! {pattern} -g '*.go'` | Search only Go files |
| `:vimgrep /{pattern}/ **/*.go` | Search with Vim patterns |
| `:make` | Run the build and collect errors |
| `:cdo {cmd}` / `:cfdo {cmd}` | Run command on every entry / file in the list |

By default `:grep` also searches hidden and ignored files, such as `node_modules`. To respect `.gitignore` for the current session, run `:set grepprg=rg\ --vimgrep`. Inside the pattern, put a backslash before `|`, `#` and `%`.

| Quickfix | Location list | Action |
|---|---|---|
| `:copen` / `:cclose` | `:lopen` / `:lclose` | Open / close |
| `]q` / `[q` | `]l` / `[l` | Next / previous entry |
| `]Q` / `[Q` | `]L` / `[L` | Last / first entry |
| `]Ctrl+q` / `[Ctrl+q` | `]Ctrl+l` / `[Ctrl+l` | Next / previous file |
| `:colder` / `:cnewer` | `:lolder` / `:lnewer` | Older / newer list |

The quickfix list is shared by all windows; each window has its own location list.

## 14. Code: LSP and diagnostics

These need a running language server.

| Keys | Action |
|---|---|
| `Ctrl+]` / `Ctrl+t` | Go to definition / go back |
| `K` | Documentation (press again to enter the popup) |
| `grr` | References |
| `gri` | Implementations |
| `grt` | Type definition |
| `grn` | Rename |
| `gra` | Code action |
| `grx` | Run code lens |
| `gO` | Symbols in this file |
| `Ctrl+s` (Insert) | Function signature |
| `Ctrl+x Ctrl+o` (Insert) | Completion |
| `gq{motion}` | Format, if the server supports it |
| `:lua vim.lsp.buf.format()` | Format file |

| Keys | Action |
|---|---|
| `]d` / `[d` | Next / previous diagnostic |
| `]D` / `[D` | Last / first diagnostic |
| `Ctrl+w d` | Show diagnostic under cursor |
| `:lua vim.diagnostic.setloclist()` | List diagnostics of this file |
| `:lua vim.diagnostic.setqflist()` | List all diagnostics |
| `:checkhealth vim.lsp` | Check language servers |

### Tags

| Keys | Action |
|---|---|
| `g]` / `g Ctrl+]` | Choose from matching tags / jump if there is only one |
| `]t` / `[t` | Next / previous matching tag |
| `:tags` | Show tag stack |

## 15. Diff

| Keys | Action |
|---|---|
| `nvim -d {a} {b}` (shell) | Compare files |
| `:diffthis` / `:diffoff!` | Add window to diff / turn diff off |
| `]c` / `[c` | Next / previous change |
| `do` / `dp` | Get change from / put change into the other window |
| `:diffupdate` | Refresh |
| `:packadd nvim.difftool` then `:DiffTool {a} {b}` | Compare directories |

## 16. Folds

| Keys | Action |
|---|---|
| `za` / `zA` | Toggle fold / recursively |
| `zo` / `zc` | Open / close fold |
| `zO` / `zC` | Open / close recursively |
| `zR` / `zM` | Open / close all |
| `zr` / `zm` | Open / close one more level |
| `zj` / `zk` | Next fold start / previous fold end |
| `[z` / `]z` | Start / end of the open fold |
| `zf{motion}` / `zd` / `zE` | Create fold / delete fold / delete all |
| `zi` | Turn folding on or off |
| `:set foldmethod=indent` | Fold by indentation |

## 17. Spelling

| Keys | Action |
|---|---|
| `:set spell` / `:set nospell` | Turn on / off |
| `]s` / `[s` | Next / previous misspelled word |
| `z=` | Suggestions |
| `zg` / `zw` | Mark word as correct / wrong |
| `zug` / `zuw` | Undo that |

## 18. Command line

| Keys | Action |
|---|---|
| `Tab` / `Shift+Tab` | Complete / previous match |
| `Ctrl+d` | List completions |
| `Up` / `Down` | History entries starting with the typed text |
| `Ctrl+p` / `Ctrl+n` | Previous / next history entry |
| `Ctrl+b` / `Ctrl+e` | Start / end of line |
| `Ctrl+w` / `Ctrl+u` | Delete word / to start of line |
| `Ctrl+r {register}` | Insert register |
| `Ctrl+r Ctrl+w` | Insert word under cursor |
| `Ctrl+f` | Edit the command in a window |
| `q:` / `q/` | Open command / search history |

| Range | Lines |
|---|---|
| `:10,20` | 10 to 20 |
| `:.` / `:$` / `:%` | Current / last / all |
| `:.,+5` | Current and next five |
| `:'<,'>` | Selection |

## 19. Terminal and shell

| Keys | Action |
|---|---|
| `:!{cmd}` | Run shell command |
| `:!git diff %` | `%` stands for the current file |
| `!!{cmd}` | Replace line with command output |
| `:%!{cmd}` | Filter whole file, for example `:%!gofmt` |
| `:term` | Open terminal (press `i` to type in it) |
| `Ctrl+\ Ctrl+n` | Leave terminal input |
| `Ctrl+z` | Suspend Neovim; return with `fg` |

## 20. Help and troubleshooting

| Command | Action |
|---|---|
| `:help {topic}` | Open help |
| `:help i_CTRL-W` | Help for a key; prefix `i_` Insert, `v_` Visual, `c_` command line |
| `:help 'wrap'` | Help for an option |
| `Ctrl+]` / `Ctrl+t` | Follow help link / go back |
| `:helpgrep {pattern}` | Search all help text |
| `:map` / `:verbose nmap {key}` | List mappings / show where one was set |
| `:set {option}?` / `:set {option}&` | Show value / reset to default |
| `:messages` / `g<` | Message history / last command output |
| `:checkhealth` | Check the installation |
| `:Inspect` | Show highlighting under cursor |
| `:restart` | Restart Neovim and restore the session |
| `ga` | Show character code |
| `nvim --clean` (shell) | Start without configuration |

## Learn it in this order

1. Run `:Tutor` once.
2. Move with `w`, `b`, `f{char}`, `Ctrl+d`, `Ctrl+u` and `/`.
3. Edit with `ciw`, `ci"`, `dd`, `p` and `.`.
4. Navigate code with `Ctrl+]`, `Ctrl+t`, `grr`, `K` and `Ctrl+o`.
5. Add windows (`Ctrl+w`), then registers and macros when you need them.
