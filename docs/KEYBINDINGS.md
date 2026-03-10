# Keybindings Reference

## Leader Key

The leader key is set to `<Space>` for all configs.

---

## File Explorer (Oil.nvim)

| Key | Action |
|-----|--------|
| `<leader>e` | Open/close file explorer |

### Inside Oil.nvim

| Key | Action |
|-----|--------|
| `<CR>` | Open file/folder |
| `-` | Parent directory |
| `~` | Home directory |
| `H` | Hidden files toggle |
| `g?` | Help |
| `q` | Quit |

---

## Telescope (Fuzzy Finder)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |
| `<leader>fs` | LSP symbols |
| `<leader>fh` | Help tags |

### Inside Telescope

| Key | Action |
|-----|--------|
| `<C-n>` | Next item |
| `<C-p>` | Previous item |
| `<CR>` | Select |
| `<C-x>` | Open in horizontal split |
| `<C-v>` | Open in vertical split |
| `<Esc>` | Close |

---

## LSP (Language Server Protocol)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover documentation |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |

---

## Git (Gitsigns)

| Key | Action |
|-----|--------|
| `[h` | Previous hunk |
| `]h` | Next hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |

---

## Comments and Surround

| Key | Action |
|-----|--------|
| `gc` + motion | Toggle comment |
| `gcc` | Toggle comment line |
| `ys` + motion + char | Add surround |
| `ds` + char | Delete surround |
| `cs` + old + new | Change surround |

**Examples:**
- `ysiw"` - surround word with double quotes
- `ds"` - delete surrounding double quotes
- `cs"'` - change double quotes to single quotes

---

## Auto Pairs

Auto-closes:
- `(` + `)` becomes `()`
- `[` + `]` becomes `[]`
- `{` + `}` becomes `{}`
- `"` + `"` becomes `""`
- `'` + `'` becomes `''`

---

## Buffer Navigation

| Key | Action |
|-----|--------|
| `<C-h>` | Window left |
| `<C-j>` | Window down |
| `<C-k>` | Window up |
| `<C-l>` | Window right |

---

## Bookmarks (nvim-bookmark)

| Key | Action |
|-----|--------|
| `ma` | Add bookmark at current line |
| `md` | Remove bookmark |
| `ml` | List all bookmarks |
| `ms` | Search bookmarks |
| `mj` | Jump to bookmark |

### Bookmark CLI Usage

```bash
# Add bookmark at line 42
nvim-bookmark add src/main.zig 42 "important function"

# List all bookmarks
nvim-bookmark list

# Search bookmarks
nvim-bookmark search main

# Show bookmarks for a file
nvim-bookmark file src/main.zig

# Remove bookmark by ID
nvim-bookmark remove 1

# Clear all bookmarks
nvim-bookmark clear
```

---

## Plugin-Specific (IDE config)

### Which-key
- Press any key and wait to see available mappings

### Bufferline
| Key | Action |
|-----|--------|
| `<leader>bp` | Toggle pin |
| `<leader>bn` | Next buffer |
| `<leader>b` | Buffer picker |
