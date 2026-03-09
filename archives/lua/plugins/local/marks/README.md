# Marks Plugin - Persistent File Marks

Save and restore file positions persistently, organized by project.

## Features

- ✅ **Persistent Storage** - Marks saved to JSON files
- ✅ **Project-Based** - Auto-detect project from git or directory
- ✅ **Auto-Save** - Marks saved automatically on exit
- ✅ **Mini.Pick Integration** - Beautiful picker UI with preview
- ✅ **Smart Detection** - Finds git root automatically
- ✅ **Time Tracking** - Shows when marks were created
- ✅ **Highlight on Jump** - Visual feedback when jumping to marks

## Installation

Already included in your configuration! No additional setup needed.

## Usage

### Keymaps

| Key | Action | Description |
|-----|--------|-------------|
| `<leader>ma` | Add mark | Save current position |
| `<leader>ml` | List marks | Show all marks with picker |
| `<leader>mj` | Jump | Jump to mark in current file |
| `<leader>mr` | Remove | Remove mark at current position |

### Commands

| Command | Description |
|---------|-------------|
| `:MarksAdd [note]` | Add mark with optional note |
| `:MarksRemove` | Remove mark at current position |
| `:MarksJump` | Jump to mark in current file |
| `:MarksList` | List all marks with picker |
| `:MarksClear` | Clear all marks for current project |
| `:MarksShow` | Show marks in floating window |
| `:MarksRefresh` | Reload marks from disk |

## Examples

### Add a mark

```vim
" Navigate to a line
:100

" Add mark
<leader>ma

" Or with a note
:MarksAdd Important function here
```

### View and jump to marks

```vim
" List all marks (opens picker)
<leader>ml

" Jump to mark in current file
<leader>mj

" Show marks in floating window
:MarksShow
```

### Remove marks

```vim
" Remove mark at current position
<leader>mr

" Clear all marks for project
:MarksClear
```

## Storage

Marks are stored in:
```
~/.local/share/nvim/marks/<project-name>.json
```

Project name is auto-detected from:
1. Git repository name (if in git repo)
2. Current directory name (fallback)

## Configuration

```lua
require("plugins.local.marks").setup({
  -- Storage directory (inside stdpath("data"))
  storage_dir = "marks",
  
  -- Auto-save marks on exit
  auto_save = true,
  
  -- Maximum marks per project
  max_marks = 100,
  
  -- Auto-highlight on jump (timeout in ms, 0 to disable)
  highlight_timeout = 2000,
})
```

## Workflow Example

### Working on a Feature

```vim
" Start working on feature
cd my-project
nvim

" Mark important locations
:50
<leader>ma "TODO: Fix this"

:150
<leader>ma "Main function"

:300
<leader>ma "Tests here"

" Jump between marks
<leader>ml  " Open picker
<Enter>     " Select mark

" Or quick jump in current file
<leader>mj

" End session - marks auto-saved
:qa
```

### Next Session

```vim
cd my-project
nvim

" Your marks are still there!
<leader>ml  " See all saved positions
<leader>mj  " Jump to mark in current file
```

## Tips

1. **Use notes** - Add context to marks: `:MarksAdd Fix this bug`
2. **One per file** - Each file has one mark (updated automatically)
3. **Project isolation** - Marks are separate per project
4. **Clean up** - Use `:MarksClear` when project is done

## Integration

### With Which-Key

Marks plugin automatically integrates with which-key.nvim if installed.

### With Mini.Pick

If mini.pick is available, marks will use it for a beautiful picker UI with:
- File preview
- Line highlighting
- Fuzzy search
- Keyboard navigation

## Troubleshooting

### Marks not saving

Check storage directory permissions:
```bash
ls -la ~/.local/share/nvim/marks/
```

### Wrong project detected

Manually refresh:
```vim
:MarksRefresh
```

### Clear corrupted marks

```vim
:MarksClear
```

Or manually delete:
```bash
rm ~/.local/share/nvim/marks/<project>.json
```

## API Reference

```lua
local marks = require("plugins.local.marks")

-- Add mark
marks.add("Optional note")

-- Remove mark
marks.remove()

-- Jump to mark
marks.jump()

-- Go to specific mark
marks.go_to({ file = "path.lua", line = 10, col = 0 })

-- List marks
marks.list()

-- Clear all
marks.clear()

-- Show marks
marks.show()

-- Refresh
marks.refresh()
```

---

**Enjoy persistent marks!** 🎉
