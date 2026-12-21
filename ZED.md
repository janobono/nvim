# Zed

[Zed](https://zed.dev) settings that match this Neovim configuration. Zed cannot load Neovim's Lua files, but its Vim mode supports most of the default keys in [CHEATSHEET.md](CHEATSHEET.md).

Written for Zed 1.33. Put this in `~/.config/zed/settings.json`:

```json
{
  "vim_mode": true,
  "relative_line_numbers": "enabled",
  "vertical_scroll_margin": 4,
  "horizontal_scroll_margin": 8,
  "use_smartcase_search": true,
  "semantic_tokens": "combined",
  "project_panel": {
    "dock": "left"
  },
  "ui_font_size": 16,
  "buffer_font_size": 15,
  "theme": {
    "mode": "system",
    "light": "One Light",
    "dark": "One Dark"
  }
}
```

The first six settings match Neovim; the rest are personal appearance choices. Indentation, line wrapping, split direction and the system clipboard already match by default.

## Differences from Neovim

| Keys | Neovim 0.13 | Zed |
| --- | --- | --- |
| `gd` | Text search for the declaration | Go to definition (LSP) |
| `Ctrl+w d` | Show diagnostic | Open definition in a split |
| `Q` | Add or remove a cursor | Replay last recorded macro |
| `]c` / `[c` | Next / previous change in diff mode | Next / previous Git change |

Zed manages its own language servers, so the files in `lsp/` are not used. It also formats Go files on save by default.
