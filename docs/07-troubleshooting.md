# 07 - Troubleshooting

Common issues and solutions.

## Installation Issues

### mini.nvim Not Found

**Problem**: `module 'mini.nvim' not found`

**Solution**:
```bash
git clone --filter=blob:none --branch stable \
  https://github.com/echasnovski/mini.nvim \
  ~/.local/share/nvim/site/pack/deps/start/mini.nvim
```

### Symlink Creation Fails

**Problem**: Can't create symlink

**Solution**:
```bash
ls -la ~/.config/nvim
rm -rf ~/.config/nvim
./install.sh
```

### Permission Denied

**Solution**:
```bash
sudo chown -R $USER:$USER ~/.config/nvim
sudo chown -R $USER:$USER ~/.local/share/nvim
```

---

## Plugin Issues

### Plugins Not Loading

**Solution**:
```lua
:lua MiniDeps.sync()
:lua MiniDeps.summary()
```

### Plugin Installation Fails

**Solution**:
```bash
git clone --depth 1 \
  https://github.com/author/plugin.nvim \
  ~/.local/share/nvim/site/pack/deps/opt/plugin.nvim
```

### Remove Problematic Plugin

```lua
:lua MiniDeps.remove("author/plugin.nvim")
:qa!
```

---

## Profile Issues

### Profile Not Loading

**Solution**:
```bash
./profile.sh current
ls lua/profiles/<profile-name>/
cat lua/profiles/<profile-name>/init.lua
```

### Reset to Default

```bash
rm ~/.config/nvim/.nvim_profile
# or
echo "default" > ~/.config/nvim/.nvim_profile
```

### Profile Switch Not Working

```lua
:lua require("config.loader").load_profile("minimal")
:qa!
```

### List Profiles

```bash
./profile.sh list
```

---

## LSP Issues

### LSP Not Starting

**Solution**:
```lua
:LspInfo
:LspRestart
:lua vim.lsp.set_log_level("debug")
```

### Language Server Not Found

**Solution**:
```lua
:Mason
```

Install from UI or:
```lua
:LspInstall <server_name>
```

### LSP Not Attaching

**Solution**:
```lua
:lua print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))
:edit
```

### Completion Not Working

**Solution**:
```lua
<C-Space>  -- Trigger manually
:LspInfo   -- Check clients
```

---

## Treesitter Issues

### Syntax Highlighting Broken

**Solution**:
```lua
:TSInstall all
:TSInstall lua javascript typescript
:TSInstallInfo
```

### Treesitter Not Working

**Solution**:
```lua
:checkhealth nvim-treesitter
:TSUpdate
```

### Fold Not Working

**Solution**:
```lua
:set foldmethod=expr
:set foldexpr=nvim_treesitter#foldexpr()
```

---

## Performance Issues

### Slow Startup

**Solution**:
```bash
./profile.sh switch minimal
# or
./profile.sh switch lazy
```

**Startup Times**:
| Profile | Time |
|---------|------|
| lazy | ~10ms |
| minimal | ~30ms |
| default | ~50ms |
| system | ~100ms |
| web | ~100ms |
| full | ~150ms |

### High Memory Usage

**Solution**:
```lua
:lua require("mini.animate").setup({ cursor = { enable = false } })
:lua MiniMap.toggle()
```

### Slow Completion

**Solution**:
```lua
:lua require("cmp").setup({
  performance = {
    debounce = 200,
    throttle = 150,
  }
})
```

---

## Display Issues

### Icons Not Showing

**Solution**:
1. Install Nerd Font
2. Configure terminal
3. Restart terminal

**Popular Nerd Fonts**:
- JetBrains Mono
- Fira Code
- Hack

### Colors Wrong

**Solution**:
```lua
:colorscheme minicyan
:set termguicolors?
:set termguicolors
```

### Statusline Missing

**Solution**:
```lua
:set laststatus=3
:lua require("mini.statusline").setup()
```

### Line Numbers Wrong

**Solution**:
```lua
:set number
:set relativenumber
<leader>un  -- Toggle
<leader>ur  -- Toggle relative
```

---

## Git Issues

### Git Signs Not Showing

**Solution**:
```lua
:Gitsigns toggle_signs
:lua require("gitsigns").setup()
```

### Git Blame Not Working

**Solution**:
```lua
<leader>gb  -- Show blame
<leader>gB  -- Toggle blame
```

### Diff Not Working

**Solution**:
```lua
<leader>gd  -- Toggle overlay
:Gitsigns toggle_deleted
```

---

## Common Errors

### "module not found"

**Solution**:
```lua
:set runtimepath?
:source ~/.config/nvim/init.lua
```

### "attempt to index global"

**Solution**:
```lua
:lua print(vim.inspect(package.loaded))
:qa!
```

### "invalid option"

**Solution**:
```lua
:help mini.module
:lua require("mini.module").setup()
```

---

## Health Checks

### Run All Checks

```lua
:checkhealth
```

### Specific Checks

```lua
:checkhealth nvim
:checkhealth mini.nvim
:checkhealth nvim-treesitter
:checkhealth lspconfig
:checkhealth mason
```

### View Logs

```lua
:edit ~/.local/state/nvim/log
:LspLog
```

---

## Reset Everything

### Full Reset

```bash
mv ~/.config/nvim ~/.config/nvim.backup
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim
./install.sh
```

### Restore from Backup

```bash
ls ~/.config/nvim-backup-*
rm -rf ~/.config/nvim
cp -r ~/.config/nvim-backup-YYYYMMDD-HHMMSS/nvim ~/.config/nvim
# or
./restore.sh
```

---

## Getting Help

### Information Commands

```lua
:version                    -- Neovim version
:checkhealth               -- Check health
:lua MiniDeps.summary()    -- List plugins
:LspInfo                   -- LSP status
:TSInstallInfo             -- Treesitter info
```

### Resources

- [Neovim Docs](https://neovim.io/doc/)
- [mini.nvim Docs](https://github.com/echasnovski/mini.nvim)
- [Discord](https://discord.gg/neovim)
- [Reddit](https://reddit.com/r/neovim)

---

## Related Documents

- **[01 - Introduction](01-introduction.md)** - Overview
- **[02 - Installation](02-installation.md)** - Setup guide
- **[03 - Profiles](03-profiles.md)** - Profile system
- **[06 - mini.deps](06-mini-deps.md)** - Plugin management
