# Neovim setup

This is a compact Neovim configuration built around `lazy.nvim`. The leader key is Space (`<leader>` means Space below), and local leader is also Space.

## The shortcuts worth remembering

### Code navigation (LSP)

These mappings are created when a language server attaches to the current buffer:

| Key | Action |
| --- | --- |
| `K` | Show hover documentation/type information in a popup |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | Find references |
| `gi` | Go to implementation |
| `<leader>rn` | Rename the symbol under the cursor |
| `<leader>ca` | Show available code actions |
| `<leader>e` | Show diagnostics at the cursor in a popup |

The configured language servers are:

- `lua_ls` for Lua
- `rust_analyzer` for Rust
- `expert` for Elixir

If `K` or `gd` does nothing, first check that the expected language server is installed and attached to the buffer. Mason manages the LSP installations; `:Mason` opens its interface.

### Finding files and text

Telescope provides the main search interface:

| Key | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `Cmd-P` | Find files on macOS |
| `<leader>fg` | Search text across the project (live grep) |
| `<leader>fb` | Switch between open buffers |
| `<leader>fh` | Search Neovim help tags |

Telescope ignores `.git`, `node_modules`, `_build`, `deps`, and `target` directories. It uses the native FZF extension when available.

### Files and directories

| Key | Action |
| --- | --- |
| `-` | Open Oil in the parent directory |

Oil is also the default file explorer and shows hidden files. In an Oil buffer, edit the directory listing like a normal buffer, then save to apply the changes.

### General

| Key | Action |
| --- | --- |
| `Esc` | Clear search highlighting |
| `<Tab>` | Accept the selected completion item, or fall back to the normal Tab behavior |

## Completion and diagnostics

`blink.cmp` combines completion from:

- the active LSP
- file paths
- the current buffer

Completion documentation opens automatically. Diagnostics use virtual text, signs, underlines, and severity sorting; they do not update while typing in insert mode.

## Formatting

Files are formatted automatically on save, with a one-second timeout. Configured formatters are:

- JavaScript, TypeScript, JSX/TSX, JSON, HTML, and CSS: `prettier`
- Rust: `rustfmt`
- Elixir, EEx, and HEEx: `mix`

When a configured formatter is unavailable, formatting falls back to the LSP when possible.

## Editing defaults

- Relative and absolute line numbers
- Mouse support and system clipboard integration
- Two-space indentation, spaces instead of tabs
- No line wrapping
- Cursor line highlighting
- Splits open to the right and below
- Eight lines of scroll context
- Case-insensitive search that becomes case-sensitive when uppercase letters are used
- Catppuccin colorscheme

## Plugin and configuration layout

```text
init.lua                  Entry point
lua/config/options.lua    Editor options and leader keys
lua/config/keymaps.lua    General keymaps
lua/config/lazy.lua       lazy.nvim bootstrap and plugin loading
lua/plugins/              Plugin specifications and configuration
lazy-lock.json            Locked plugin revisions
```

The plugin files are split by responsibility:

- `lsp.lua` — Mason, LSP servers, diagnostics, and completion
- `telescope.lua` — file/text/buffer/help finding
- `oil.lua` — file explorer
- `treesitter.lua` — syntax parsing and indentation
- `conform.lua` — format-on-save
- `colorscheme.lua` — Catppuccin

Useful maintenance commands include `:Lazy` for plugins and `:Mason` for language servers. After changing Lua config, restart Neovim or source the relevant file to apply it.
