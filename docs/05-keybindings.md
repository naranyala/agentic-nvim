# 05 - Keybindings

Complete reference for all keyboard shortcuts.

## Leader Keys

| Key | Mode | Action |
|-----|------|--------|
| `<Space>` | Normal | Leader key |
| `\` | Visual/Operator | Local leader |

---

## Profile Management

| Key | Mode | Action |
|-----|------|--------|
| `<leader>pp` | Normal | Open profile picker |
| `<leader>pc` | Normal | Show current profile |
| `:ProfilePicker` | Command | Open profile picker |

---

## File Operations

| Key | Mode | Action |
|-----|------|--------|
| `<leader>e` | Normal | Open file explorer |
| `<leader>E` | Normal | Explorer for current file |
| `<leader>f` | Normal | Find files |
| `<leader>g` | Normal | Grep search |
| `<leader>b` | Normal | Find buffers |
| `<leader>w` | Normal | Save file |
| `<leader>W` | Normal | Save all files |
| `<leader>q` | Normal | Quit |
| `<leader>Q` | Normal | Quit all |

---

## Navigation

| Key | Mode | Action |
|-----|------|--------|
| `<C-h>` | Normal | Go to left window |
| `<C-j>` | Normal | Go to lower window |
| `<C-k>` | Normal | Go to upper window |
| `<C-l>` | Normal | Go to right window |
| `[d` | Normal | Previous diagnostic |
| `]d` | Normal | Next diagnostic |
| `[g` | Normal | Previous git hunk |
| `]g` | Normal | Next git hunk |
| `[f` | Normal | Previous function |
| `]f` | Normal | Next function |
| `[c` | Normal | Previous class |
| `]c` | Normal | Next class |
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gi` | Normal | Go to implementation |
| `gr` | Normal | Go to references |
| `gt` | Normal | Go to type definition |

---

## Editing

| Key | Mode | Action |
|-----|------|--------|
| `gcc` | Normal | Toggle comment |
| `gbc` | Normal | Toggle block comment |
| `gc` | Visual | Toggle comment |
| `gsa` | Normal | Add surround |
| `gsd` | Normal | Delete surround |
| `gsr` | Normal | Replace surround |
| `gsf` | Normal | Find surround |
| `ga` | Normal | Align text |
| `gA` | Normal | Align with preview |
| `gj` | Normal | Toggle split/join |
| `ge` | Normal | Evaluate expression |
| `gx` | Normal | Exchange text |
| `gm` | Normal | Multiply |
| `gr` | Normal | Replace |
| `<leader>y` | Normal/Visual | Yank to clipboard |
| `<leader>Y` | Normal | Yank line to clipboard |
| `<leader>d` | Normal/Visual | Delete to black hole |
| `<leader>p` | Visual | Paste without yanking |
| `J` | Visual | Move selection down |
| `K` | Visual | Move selection up |
| `<` | Visual | Indent left and reselect |
| `>` | Visual | Indent right and reselect |

---

## Search

| Key | Mode | Action |
|-----|------|--------|
| `<leader>sh` | Normal | Clear search highlight |
| `<leader>sr` | Normal | Replace word under cursor |
| `n` | Normal | Next search result (centered) |
| `N` | Normal | Previous search result (centered) |

---

## Windows

| Key | Mode | Action |
|-----|------|--------|
| `<C-Up>` | Normal | Increase window height |
| `<C-Down>` | Normal | Decrease window height |
| `<C-Left>` | Normal | Increase window width |
| `<C-Right>` | Normal | Decrease window width |
| `<C-d>` | Normal | Scroll down (centered) |
| `<C-u>` | Normal | Scroll up (centered) |

---

## Buffers

| Key | Mode | Action |
|-----|------|--------|
| `<leader>bn` | Normal | New buffer |
| `<leader>bd` | Normal | Delete buffer |
| `<leader>bf` | Normal | First buffer |
| `<leader>bl` | Normal | Last buffer |
| `<leader>bp` | Normal | Previous buffer |
| `<leader>bn` | Normal | Next buffer |
| `<leader>bo` | Normal | Delete other buffers |

---

## Git

| Key | Mode | Action |
|-----|------|--------|
| `<leader>gb` | Normal | Show git blame |
| `<leader>gB` | Normal | Toggle git blame |
| `<leader>gd` | Normal | Toggle diff overlay |
| `[g` | Normal | Previous git hunk |
| `]g` | Normal | Next git hunk |

---

## LSP (full/system/web profiles)

| Key | Mode | Action |
|-----|------|--------|
| `K` | Normal | Hover documentation |
| `<C-k>` | Normal | Signature help |
| `<leader>ca` | Normal | Code action |
| `<leader>cr` | Normal | Rename symbol |
| `<leader>cf` | Normal | Format buffer |
| `<leader>cd` | Normal | Diagnostics list |
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gi` | Normal | Go to implementation |
| `gr` | Normal | Go to references |
| `gt` | Normal | Go to type definition |

---

## Diagnostics

| Key | Mode | Action |
|-----|------|--------|
| `[d` | Normal | Previous diagnostic |
| `]d` | Normal | Next diagnostic |
| `<leader>cd` | Normal | Open diagnostics list |
| `<leader>cn` | Normal | Next diagnostic |
| `<leader>cp` | Normal | Previous diagnostic |
| `<leader>cc` | Normal | Close diagnostics |
| `<leader>cl` | Normal | List diagnostics |

---

## Sessions

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ss` | Normal | Save session |
| `<leader>sl` | Normal | Load session |
| `<leader>sd` | Normal | Delete session |

---

## UI Toggles

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ul` | Normal | Toggle cursorline |
| `<leader>un` | Normal | Toggle line numbers |
| `<leader>ur` | Normal | Toggle relative numbers |
| `<leader>uw` | Normal | Toggle word wrap |
| `<leader>us` | Normal | Toggle spell check |
| `<leader>mm` | Normal | Toggle mini map |

---

## Fuzzy Finder (mini.pick)

| Key | Mode | Action |
|-----|------|--------|
| `<C-c>` | Pick | Close picker |
| `<CR>` | Pick | Select |
| `<C-j>` | Pick | Move down |
| `<C-k>` | Pick | Move up |
| `<C-d>` | Pick | Move down many |
| `<C-u>` | Pick | Move up many |
| `gg` | Pick | Move to first |
| `G` | Pick | Move to last |
| `m` | Pick | Mark item |
| `M` | Pick | Mark all |
| `i` | Pick | Invert marks |
| `t` | Pick | Toggle mark |
| `<C-m>` | Pick | Choose marked |
| `<C-e>` | Pick | Choose query |
| `<C-r>` | Pick | Choose random |
| `<C-x>` | Pick | Delete marked |
| `g?` | Pick | Show help |
| `/` | Pick | Start filter |
| `<C-h>` | Pick | Toggle ignore |
| `<C-t>` | Pick | Toggle menu |

---

## Surround (mini.surround)

| Key | Mode | Action |
|-----|------|--------|
| `gsa` | Normal | Add surround |
| `gsd` | Normal | Delete surround |
| `gsr` | Normal | Replace surround |
| `gsf` | Normal | Find surround |
| `gsF` | Normal | Find left surround |
| `gsh` | Normal | Highlight surround |
| `gsn` | Normal | Update n lines |

**Surround characters**: `(`, `)`, `[`, `]`, `{`, `}`, `<`, `>`, `"`, `'`, `` ` ``

---

## Bracketed Navigation (mini.bracketed)

| Key | Mode | Action |
|-----|------|--------|
| `[b`, `]b` | Normal | Previous/Next buffer |
| `[c`, `]c` | Normal | Previous/Next comment |
| `[d`, `]d` | Normal | Previous/Next diagnostic |
| `[f`, `]f` | Normal | Previous/Next file |
| `[g`, `]g` | Normal | Previous/Next git hunk |
| `[i`, `]i` | Normal | Previous/Next indent |
| `[j`, `]j` | Normal | Previous/Next jump |
| `[o`, `]o` | Normal | Previous/Next old file |
| `[s`, `]s` | Normal | Previous/Next scope |
| `[t`, `]t` | Normal | Previous/Next treesitter |
| `[u`, `]u` | Normal | Previous/Next undo |
| `[w`, `]w` | Normal | Previous/Next window |
| `[y`, `]y` | Normal | Previous/Next yank |

---

## Built-in Neovim

| Key | Mode | Action |
|-----|------|--------|
| `u` | Normal | Undo |
| `<C-r>` | Normal | Redo |
| `dd` | Normal | Delete line |
| `yy` | Normal | Yank line |
| `p` | Normal | Paste |
| `P` | Normal | Paste before |
| `cw` | Normal | Change word |
| `ciw` | Normal | Change inner word |
| `*` | Normal | Search word under cursor |
| `#` | Normal | Search backward |
| `%` | Normal | Jump to matching bracket |
| `gg` | Normal | Go to first line |
| `G` | Normal | Go to last line |
| `0` | Normal | Go to start of line |
| `$` | Normal | Go to end of line |
| `zz` | Normal | Center cursor |

---

## Terminal Mode

| Key | Mode | Action |
|-----|------|--------|
| `<Esc><Esc>` | Terminal | Exit terminal mode |
| `<C-\><C-n>` | Terminal | Exit terminal mode |

---

## Related Documents

- **[01 - Introduction](01-introduction.md)** - Overview
- **[03 - Profiles](03-profiles.md)** - Profile system
- **[04 - Plugins](04-plugins.md)** - Plugin guide
- **[07 - Troubleshooting](07-troubleshooting.md)** - Issues
