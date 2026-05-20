# Gentleman Dots — Shortcuts Cheatsheet
> VS Code replacement reference: Kitty + Zellij + Neovim

**Leader key = `Space`**  
Zellij prefix = `Ctrl+g` (then release, then press the key)

---

## Zellij (Terminal Multiplexer)

> Normal mode = locked. Press `Ctrl+g` to enter command mode, then the key shown.

### Panes  (Ctrl+g → p → ...)
| Action | Key |
|--------|-----|
| New pane | `n` |
| New pane right | `r` |
| New pane down | `d` |
| Close pane | `x` |
| Focus fullscreen | `f` |
| Toggle floating pane | `w` |
| Embed / un-float pane | `e` |
| Rename pane | `c` |
| Move focus | `h` `j` `k` `l` |

### Tabs  (Ctrl+g → t → ...)
| Action | Key |
|--------|-----|
| New tab | `n` |
| Close tab | `x` |
| Go to tab 1-9 | `1`–`9` |
| Next / prev tab | `j` / `k` |
| Rename tab | `r` |
| Break pane to new tab | `b` |
| Break pane left / right | `[` / `]` |

### Resize  (Ctrl+g → r → ...)
| Action | Key |
|--------|-----|
| Grow/shrink | `h` `j` `k` `l` |
| Increase / decrease | `+` / `-` |

### Always available
| Action | Key |
|--------|-----|
| Move focus between panes | `Alt+h/j/k/l` |
| Move focus or switch tab | `Alt+left/right` |
| Float / un-float panes | `Alt+f` |
| New pane (quick) | `Alt+n` |
| Move tab left / right | `Alt+i` / `Alt+o` |
| Resize grow / shrink | `Alt++` / `Alt+-` |
| Cycle swap layouts | `Alt+[` / `Alt+]` |
| Quit zellij | `Ctrl+g` → `Ctrl+q` |
| Show keybind help | `Alt+y` |

---

## Neovim — Files & Navigation

| VS Code | Neovim |
|---------|--------|
| `Ctrl+P` — Quick Open file | `Space ff` |
| `Ctrl+Shift+F` — Search in files | `Space sg` (or `Space /`) |
| `Ctrl+Shift+G` — Search from root | `Space sG` (visual: selected text) |
| Explorer sidebar | `Space e` (neo-tree) |
| File manager (oil) | `-` (current dir) / `Space E` (floating) |
| Open recent files | `r` on dashboard, or `Space fr` |
| Switch open buffer | `Space fb` |
| Close other editors | `Space bq` |
| Save file | `Ctrl+s` |

---

## Neovim — Code Navigation (LSP)

| VS Code | Neovim |
|---------|--------|
| `F12` — Go to definition | `gd` |
| `Alt+F12` — Peek definition | `gpd` |
| Go to declaration | `gD` / `gpD` (preview) |
| Go to implementation | `gi` / `gpi` (preview) |
| Go to type definition | `gy` / `gpy` (preview) |
| Find all references | `gr` / `gpr` (preview) |
| Close all previews | `gP` |
| Symbols outline | `Space cs` |
| Rename symbol | `Space cr` |
| Code action | `Space ca` |
| Format document | `Space cf` |
| Hover docs | `K` |

---

## Neovim — Search & Replace

| VS Code | Neovim |
|---------|--------|
| `Ctrl+F` — Find in file | `/` then type |
| `Ctrl+H` — Replace in file | `:%s/old/new/g` |
| Search selected text in project | `Space sg` (visual selection) |
| Search selected text from root | `Space sG` (visual selection) |
| Live grep | `Space sg` |

---

## Neovim — Git

| Action | Key |
|--------|-----|
| Git blame current line | `Space gb` |
| Open file in browser (GitHub) | `Space go` |
| Git signs — stage hunk | `Space gs` |
| Git signs — preview hunk | `Space gp` |

---

## Neovim — Editing

| VS Code | Neovim |
|---------|--------|
| `Ctrl+/` — Toggle comment | `gcc` (line) / `gc` (visual) |
| Multi-cursor | `Ctrl+n` (next occurrence via vim-visual-multi) |
| Move line up/down | `:m` or plugin keymaps |
| Fold / unfold | `za` |
| `Ctrl+Z` — Undo | `u` |
| `Ctrl+Y` — Redo | `Ctrl+r` |
| Select all | `ggVG` |
| Indent / dedent | `>` / `<` (normal or visual) |
| Delete to end of word (insert) | `Ctrl+b` |
| Escape from any mode | `Ctrl+c` |

---

## Neovim — Windows & Splits

| VS Code | Neovim |
|---------|--------|
| Split editor right | `Space \|` or `:vs` |
| Split editor down | `Space -` or `:sp` |
| Move between splits | `Ctrl+h/j/k/l` |
| Close split | `:q` |
| Zen mode (focus) | `Space z` |

---

## Neovim — Diagnostics

| Action | Key |
|--------|-----|
| Next diagnostic | `]d` |
| Prev diagnostic | `[d` |
| Show diagnostics list | `Space xx` (Trouble) |
| Show line diagnostics | `Space cd` |

---

## Neovim — AI (Claude Code)

| Action | Key |
|--------|-----|
| Toggle Claude panel | `Space ac` |
| Focus Claude panel | `Space af` |
| Resume last session | `Space ar` |
| Continue conversation | `Space aC` |
| Add current buffer | `Space ab` |
| Send selection to Claude | `Space as` (visual) |
| Add file from tree | `Space as` (in neo-tree/oil) |
| Accept diff | `Space aa` |
| Deny diff | `Space ad` |
| Select model | `Space am` |

---

## Neovim — UI Toggles

| Action | Key |
|--------|-----|
| Show keybind popup | `Space` (wait) or `Space ?` |
| Toggle screenkey overlay | `Space uk` |
| Lazy plugin manager | `Space l` |
| Delete all marks | `Space md` |
| Docs view toggle | `:DocsViewToggle` |

---

## Kitty

| Action | Key |
|--------|-----|
| New tab | `Ctrl+Shift+t` |
| Close tab | `Ctrl+Shift+w` |
| Switch tab 1-9 | `Ctrl+1`–`9` |
| Next / prev tab | `Ctrl+Shift+right` / `Ctrl+Shift+left` |
| Copy | `Ctrl+Shift+c` |
| Paste | `Ctrl+Shift+v` |
