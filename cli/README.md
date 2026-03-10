# NVIM-CLI - Zig-based CLI Tools for Neovim

A collection of high-performance CLI tools written in Zig to serve as backends for Neovim plugins. These tools are first-class citizens in the plugin architecture.

## CLI Tools

| Tool | Description |
|------|-------------|
| `nvim-fuzzy` | Fast fuzzy finder |
| `nvim-grep` | Fast grep/search |
| `nvim-pick` | File picker |
| `nvim-fzf` | Interactive fzf-like interface |
| `nvim-task` | Task runner |
| `nvim-buffer` | Buffer manager |
| `nvim-lsp` | LSP client |
| `nvim-bookmark` | Persistent line bookmarks with fuzzy search |

## Building

```bash
# Build all tools
zig build

# Build specific tool
zig build fuzzy
zig build grep
zig build pick
zig build fzf
zig build task
zig build buffer
zig build lsp
zig build bookmark

# Install to PATH
cp zig-out/*/nvim-* ~/.local/bin/
```

## Testing

### Unit Tests

```bash
# Run all unit tests
zig test cli/test/fuzzy_test.zig cli/src/fuzzy.zig -lc
zig test cli/test/grep_test.zig cli/src/grep.zig -lc
zig test cli/test/pick_test.zig -lc
zig test cli/test/task_test.zig -lc
zig test cli/test/buffer_test.zig -lc
zig test cli/test/lsp_test.zig cli/src/lsp.zig -lc
zig test cli/test/bookmark_test.zig -lc

# Or use the test runner
chmod +x cli/test_runner.sh
./cli/test_runner.sh
```

### Integration Tests

```bash
chmod +x cli/test_integration.sh
./cli/test_integration.sh
```

## Test Coverage

### Fuzzy Tests (`cli/test/fuzzy_test.zig`)
- Empty query handling
- Empty target handling
- Exact match
- Partial prefix match
- Case insensitive matching
- No match scenarios
- Path separator bonus
- First character bonus
- Consecutive character bonus
- Skip character matching

### Grep Tests (`cli/test/grep_test.zig`)
- Exact matching
- Case insensitive search
- Case sensitive search (default)
- Whole word matching
- No match scenarios
- Ignore paths patterns
- Substring matching

### Pick Tests (`cli/test/pick_test.zig`)
- Option defaults
- Custom options
- Path absolute detection
- Path basename extraction
- Path dirname extraction
- Path extension detection
- Path joining

### Task Tests (`cli/test/task_test.zig`)
- Task struct creation
- Task name matching
- Task command parsing
- Task description formatting
- Common task list

### Buffer Tests (`cli/test/buffer_test.zig`)
- Buffer struct creation
- Buffer ID comparison
- Buffer name comparison
- Buffer modified status
- Buffer list iteration
- Buffer find by ID
- Filter modified buffers

### LSP Tests (`cli/test/lsp_test.zig`)
- LSP method enum
- LSP position handling
- Text document identifier
- URI parsing
- Zero-based line/column conversion
- Server name mapping

### Bookmark Tests (`cli/test/bookmark_test.zig`)
- Fuzzy matching for bookmarks
- Bookmark struct creation
- Search by filepath
- Search by description
- Combined search

## Usage Examples

### nvim-fuzzy
```bash
# Find files with fuzzy matching
find . | nvim-fuzzy pattern

# Show scores
find . | nvim-fuzzy -s pattern
```

### nvim-grep
```bash
# Search in current directory
nvim-grep "pattern" .

# Case insensitive
nvim-grep -i "pattern"

# Whole word
nvim-grep -w "pattern"

# With line numbers
nvim-grep -n "pattern"

# Count matches
nvim-grep -c "pattern"

# Files with matches
nvim-grep -l "pattern"
```

### nvim-pick
```bash
# List all files
nvim-pick .

# List absolute paths
nvim-pick -a .

# Include hidden files
nvim-pick -h .

# Directories only
nvim-pick -d .

# Files only
nvim-pick -f .
```

### nvim-bookmark
```bash
# Add bookmark at current line
nvim-bookmark add src/main.zig 42 "important function"

# List all bookmarks
nvim-bookmark list

# Search bookmarks with fuzzy matching
nvim-bookmark search main
nvim-bookmark search "important function"

# Show bookmarks for a specific file
nvim-bookmark file src/main.zig

# Remove bookmark by ID
nvim-bookmark remove 1

# Clear all bookmarks
nvim-bookmark clear
```

### nvim-task
```bash
# List available tasks
nvim-task

# Run a task
nvim-task build
nvim-task test
```

### nvim-buffer
```bash
# List buffers
nvim-buffer list

# Current buffer
nvim-buffer current

# Next/prev buffer
nvim-buffer next
nvim-buffer prev
```

### nvim-lsp
```bash
# List servers
nvim-lsp --servers

# List methods
nvim-lsp --methods
```

## Integration with Neovim

The CLI tools integrate with the Neovim configuration via `options/zig-plugins/`:

```lua
-- Use zig plugins (first citizen, default)
require("options.plugins.profiles").ide()

-- Force lua fallback
require("options.plugins.profiles").ide({ zig = false })

-- Check CLI availability
local has_fuzzy = require("options.zig-plugins").has_cli("fuzzy")
local has_bookmark = require("options.zig-plugins").has_cli("bookmark")
```

### Bookmark Keybindings

When the bookmark plugin is enabled:

```lua
-- These keymaps are automatically set:
ma  -- Add bookmark at current line
md  -- Remove bookmark
ml  -- List all bookmarks
ms  -- Search bookmarks
mj  -- Jump to bookmark
```

## Requirements

- Zig 0.12.0 or later
- Neovim 0.9.0 or later (for plugin integration)

## License

MIT
