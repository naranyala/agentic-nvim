# File Explorer Configuration

## ✅ Enabled: oil.nvim

**Location**: `lua/plugins/oil.lua`

oil.nvim is the **ONLY** file explorer enabled in this configuration.

### Configuration

```lua
-- lua/plugins/oil.lua
local oil = require("oil")

oil.setup({
  default_file_explorer = true,  -- Takes over directory buffers
  skip_confirm_for_default_explorer = true,
  -- ... more config
})
```

### Keymaps

| Key | Action |
|-----|--------|
| `<leader>e` | Open file explorer |
| `<leader>E` | Open explorer for current directory |
| `<leader>eh` | Toggle hidden files |
| `<CR>` | Select/open file |
| `<C-s>` | Open in vertical split |
| `<C-h>` | Open in horizontal split |
| `<C-t>` | Open in new tab |
| `<C-p>` | Preview file |
| `<C-c>` | Close oil |
| `-` | Go to parent directory |
| `g?` | Show help |
| `g.` | Toggle hidden files |
| `gx` | Open with external app |

---

## ❌ Disabled: mini.files

mini.files is **NOT loaded** in this configuration.

**Verification**:
```bash
grep -r "mini.files" lua/
# Only finds comments mentioning it's disabled
```

---

## ❌ Disabled: netrw (Default Neovim Explorer)

netrw is explicitly disabled in `lua/config/options.lua`:

```lua
-- Disable netrw file explorer
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
```

---

## How It Works

1. **On Startup**: netrw is disabled via `vim.g.loaded_netrw`
2. **Directory Buffers**: oil.nvim automatically handles `:e directory/`
3. **Keymaps**: `<leader>e` opens oil.nvim
4. **No Conflicts**: Only one file explorer active

---

## Testing

### Verify oil.nvim is Working

```bash
nvim
# Then press: <leader>e
# Should open oil.nvim file explorer
```

### Verify netrw is Disabled

```bash
nvim
:Echo g:loaded_netrw
# Should return: 1 (meaning disabled)
```

### Verify mini.files is Not Loaded

```bash
nvim
:lua print(pcall(require, "mini.files"))
# Should return: false nil (not loaded)
```

---

## Summary

| Explorer | Status | Notes |
|----------|--------|-------|
| **oil.nvim** | ✅ Enabled | Default file explorer |
| mini.files | ❌ Disabled | Not loaded |
| netrw | ❌ Disabled | Explicitly disabled |

**Result**: Only oil.nvim handles file exploration! 🎉
