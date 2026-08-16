# Neovim Configuration

A personal Neovim config built on [lazy.nvim](https://github.com/folke/lazy.nvim),
optimized for competitive programming (C++) and everyday development
(C, C++, Go, Python, TypeScript, Lua, Bash).

## Keybindings

`<leader>` is `Space`.

### Global

| Keys | Action |
|---|---|
| `<leader>op` | Open file explorer (netrw `:Ex`) |
| `<leader>]` | Next buffer |
| `<leader>[` | Previous buffer |
| `<leader>bd` | Save + close buffer |
| `<leader>cf` | Format buffer (conform.nvim, falls back to LSP) |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move to left / down / up / right window |

### LSP

Active only in buffers with an attached LSP server.

| Keys | Action |
|---|---|
| `K` | Hover documentation |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | References |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code actions |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `gl` | Diagnostic details (float) |

### fzf-lua (file finding & search)

| Keys | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |
| `<leader>fk` | Keymaps picker |

### LeetCode

Active only inside LeetCode buffers.

| Keys | Action |
|---|---|
| `q` | Close console / panel / current menu |
| `<CR>` | Confirm / select |
| `r` | Reset test cases |
| `U` | Use selection as test case |

## Plugin default keybindings

### blink.cmp (completion, insert mode)

- `<C-space>` — show menu / toggle documentation
- `<CR>` — accept selected completion
- `<Tab>` / `<S-Tab>` — jump forward / backward in snippet
- `<C-e>` — cancel / hide menu
- `<C-n>` `<C-p>` `<Up>` `<Down>` — select next / previous item
- `<C-b>` `<C-f>` — scroll documentation up / down
- `<C-k>` — toggle signature help

### Supermaven (AI autocomplete, insert mode)

- `<Tab>` — accept full suggestion
- `<C-j>` — accept next word
- `<C-]>` — clear suggestion

> **Note:** `<Tab>` is shared between blink.cmp and Supermaven. blink's
> `fallback` behavior lets both coexist — Tab accepts a Supermaven suggestion
> when the completion menu is closed, and jumps through snippets otherwise.

## Commands

- **`:CompetiTest`** — competitive programming runner with subcommands:
  `add_testcase`, `edit_testcase`, `delete_testcase`, `convert`, `run`,
  `run_no_compile`, `show_ui`, `receive`.
  Inside the test-runner popup: `R` run again, `K` kill,
  `i`/`a`/`o`/`e` view input/output/stdout/stderr, `d` toggle diff, `q` close.
- **`:FzfLua`** — fzf-lua command (the `<leader>f*` maps above are the shortcuts).
- **leetcode.nvim** — starts with `nvim leetcode.nvim`.

## Plugins

| Plugin | Purpose |
|---|---|
| lazy.nvim | Plugin manager |
| gruvbox-material | Colorscheme |
| nvim-treesitter | Syntax highlighting |
| nvim-lspconfig + mason.nvim + mason-lspconfig | LSP servers (lua_ls, basedpyright, clangd, gopls, bashls, ts_ls) |
| mason-tool-installer | Auto-installs formatter binaries (ruff, clang-format, stylua, prettier, shfmt) |
| blink.cmp | Autocompletion |
| conform.nvim | Formatting (ruff, clang-format, stylua, prettier, gofmt) |
| fzf-lua | File finding, grep, buffers |
| lualine.nvim | Statusline |
| nvim-autopairs | Auto-pairing brackets |
| mini.indentscope | Indentation guides |
| competitest.nvim | Competitive programming test runner |
| leetcode.nvim | LeetCode inside Neovim |
| supermaven-nvim | AI code completion |
| image.nvim | Image rendering (kitty) |
| nvim-notify | Notification UI |

## Requirements

- Neovim 0.12+
- `g++` with C++20 (for competitive programming)
- `fzf` binary for fzf-lua
- `magick` (ImageMagick) for image rendering in LeetCode
- A clipboard provider (pbcopy/pbpaste, xclip/xsel, wl-copy/wl-paste, or win32yank)
