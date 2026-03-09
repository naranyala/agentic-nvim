# tpope's Legendary Plugins Configuration

Your Neovim configuration now uses **tpope's legendary plugins** instead of mini.nvim!

## What Changed

| mini.nvim Module | tpope Plugin | Status |
|-----------------|--------------|--------|
| mini.surround | vim-surround | ✅ Replaced |
| mini.comment | vim-commentary | ✅ Replaced |
| mini.bracketed | vim-unimpaired | ✅ Replaced |
| - | vim-repeat | ✅ Added |
| - | vim-speeddating | ✅ Added |
| - | vim-ragtag | ✅ Added |
| - | vim-endwise | ✅ Added |
| - | vim-abolish | ✅ Added |
| - | vim-fugitive | ✅ Added |
| - | vim-rhubarb | ✅ Added |

## tpope Plugins Included

### Core Editing

#### vim-surround
**Purpose**: Surround operations (replaces mini.surround)

**Keymaps**:
```vim
ysiw"      - Surround word with quotes
cs"'       - Change surround from " to '
ds'        - Delete surround '
ysiw)      - Surround word with parentheses
```

#### vim-commentary
**Purpose**: Toggle comments (replaces mini.comment)

**Keymaps**:
```vim
gcc        - Toggle comment on line
gc         - Toggle comment (operator-pending)
```

#### vim-unimpaired
**Purpose**: Bracket mappings (replaces mini.bracketed)

**Keymaps**:
```vim
[space     - Add blank line above
]space     - Add blank line below
[e         - Previous error
]e         - Next error
[<C-l>     - Previous location list
]<C-l>     - Next location list
```

### Enhanced Functionality

#### vim-repeat
**Purpose**: Enable repeating plugin mappings with `.`

#### vim-speeddating
**Purpose**: Increment/decrement dates and numbers

**Keymaps**:
```vim
<C-a>      - Increment number/date
<C-x>      - Decrement number/date
```

#### vim-ragtag
**Purpose**: HTML/XML mappings

**Keymaps**:
```vim
=          - Complete HTML tag
<C-x>/     - Close HTML tag
```

#### vim-endwise
**Purpose**: Smart end insertion

**Features**:
- Auto-adds `end` in Ruby/Vim script
- Auto-adds `}` in C/Java
- Auto-adds `endif` in shell

#### vim-abolish
**Purpose**: Spelling corrections and word transformations

**Keymaps**:
```vim
:Abolish   - Define abbreviation
:S         - Substitute with variations
```

### Git Integration

#### vim-fugitive
**Purpose**: Git integration

**Commands**:
```vim
:Git       - Run git command
:G         - Git status
:Gdiff     - Git diff
:Gblame    - Git blame
:Glog      - Git log
:Gstatus   - Git status (interactive)
```

#### vim-rhubarb
**Purpose**: GitHub integration for fugitive

**Commands**:
```vim
:Gbrowse   - Open in GitHub
```

## Usage Examples

### Surround Operations
```vim
" Original text
hello world

" Add quotes
ysiw"

" Result
"hello world"

" Change quotes
cs"'

" Result
'hello world'

" Add parentheses
ysiw)

" Result
('hello world')
```

### Comments
```vim
" Toggle line comment
gcc

" Toggle multiple lines
gc2j

" Toggle in visual mode
Vgc
```

### Navigation
```vim
" Previous/next error
[e
]e

" Previous/next quickfix
[q
]q

" Previous/next location list
[l
]l
```

### Git Workflow
```vim
" Check status
:G

" Stage file (in Gstatus)
<Space>

" Commit
:G commit

" View blame
:Gblame

" Browse on GitHub
:Gbrowse
```

### Date/Number Manipulation
```vim
" Increment number
<C-a>

" Decrement number
<C-x>

" Works with dates too!
2024-01-01 + <C-a> = 2024-01-02
```

## Configuration

Both profiles (system and web) now use tpope plugins:

### System Profile (C/Rust)
```lua
-- tpope plugins
"tpope/vim-surround"
"tpope/vim-commentary"
"tpope/vim-unimpaired"
"tpope/vim-repeat"
"tpope/vim-speeddating"
"tpope/vim-ragtag"
"tpope/vim-endwise"
"tpope/vim-abolish"
"tpope/vim-fugitive"
"tpope/vim-rhubarb"
```

### Web Profile (TypeScript/Angular)
Same tpope plugins + web-specific tools:
- package-info.nvim
- nvim-colorizer.lua

## Benefits

| Benefit | Description |
|---------|-------------|
| **Legend** | tpope is a Neovim legend |
| **Stable** | Plugins are battle-tested |
| **Lightweight** | Minimal overhead |
| **Composable** | Work together seamlessly |
| **Standard** | Industry standard mappings |
| **Maintained** | Actively maintained |

## Keymaps Summary

### tpope Core
```vim
gcc        - Toggle comment (commentary)
ys{motion}{char}  - Surround (surround)
cs{from}{to}      - Change surround
ds{char}          - Delete surround
[space     - Blank line above (unimpaired)
]space     - Blank line below
<C-a>      - Increment (speeddating)
<C-x>      - Decrement
```

### Git (fugitive)
```vim
:Git       - Git command
:G         - Status
:Gdiff     - Diff
:Gblame    - Blame
:Gbrowse   - Open on GitHub
```

## Migration from mini.nvim

| Old (mini.nvim) | New (tpope) | Notes |
|----------------|-------------|-------|
| `gsa` | `ys` | Different key, same function |
| `gcc` | `gcc` | Same! |
| `[d`, `]d` | `[e`, `]e` | Similar functionality |
| - | `<C-a>`, `<C-x>` | New features |

## Testing

```bash
# Test system profile
nvim

# Try surround
ysiw"

# Try comment
gcc

# Try git
:G

# Test web profile
NVIM_PROFILE=web nvim
```

## Resources

- [tpope on GitHub](https://github.com/tpope)
- [vim-surround](https://github.com/tpope/vim-surround)
- [vim-commentary](https://github.com/tpope/vim-commentary)
- [vim-unimpaired](https://github.com/tpope/vim-unimpaired)
- [vim-fugitive](https://github.com/tpope/vim-fugitive)

---

**Enjoy tpope's legendary plugins!** 🎉
