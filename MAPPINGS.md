# Keybindings Reference

## General

| Key | Mode | Description |
|---|---|---|
| `;` | n | Enter command mode |
| `jk` | i | Escape to normal mode |
| `<leader>ww` | n | Toggle line wrapping |
| `<leader>th` | n | Open theme picker |
| `q` | n | Close window (help, lspinfo, man, qf, query, checkhealth, startuptime) |

## Navigation (splits + tmux panes)

| Key | Mode | Description |
|---|---|---|
| `<C-h>` | n | Move left (split or tmux pane) |
| `<C-j>` | n | Move down (split or tmux pane) |
| `<C-k>` | n | Move up (split or tmux pane) |
| `<C-l>` | n | Move right (split or tmux pane) |
| `<M-Left>` | n | Move left (split or tmux pane) |
| `<M-Down>` | n | Move down (split or tmux pane) |
| `<M-Up>` | n | Move up (split or tmux pane) |
| `<M-Right>` | n | Move right (split or tmux pane) |

## File Explorer

| Key | Mode | Description |
|---|---|---|
| `<C-n>` | n | Toggle NvimTree |

## Terminal

| Key | Mode | Description |
|---|---|---|
| `<M-h>` | n | Toggle horizontal terminal |

## Which-Key

| Key | Mode | Description |
|---|---|---|
| `<C-f>` | n | Scroll down in which-key popup |
| `<C-b>` | n | Scroll up in which-key popup |

## Quickfix

| Key | Mode | Description |
|---|---|---|
| `]q` | n | Next quickfix item |
| `[q` | n | Previous quickfix item |
| `<leader>qo` | n | Open quickfix list |
| `<leader>qc` | n | Close quickfix list |
| `<leader>qd` | n | Send diagnostics to quickfix |

### Better Quickfix (nvim-bqf, inside qf window)

| Key | Mode | Description |
|---|---|---|
| `<C-u>` | n | Scroll preview up |
| `<C-d>` | n | Scroll preview down |
| `zn` | n | Filter quickfix |
| `zN` | n | Reverse filter quickfix |
| `zp` | n | Toggle preview mode |
| `<Tab>` | n | Toggle sign up |
| `<S-Tab>` | n | Toggle sign down |

## Location List

| Key | Mode | Description |
|---|---|---|
| `]l` | n | Next location item |
| `[l` | n | Previous location item |
| `<leader>ll` | n | Open location list |
| `<leader>lc` | n | Close location list |

## Find & Navigate

| Key | Mode | Description |
|---|---|---|
| `<C-p>` | n | Find files (Telescope) |
| `<C-S-p>` | n | Command palette (Telescope) |
| `<leader>cp` | n | Command palette (Telescope) |
| `<C-t>` | n | Go to symbol in workspace |
| `<leader>S` | n | Search and replace (GrugFar) |
| `<leader>ft` | n | Find TODOs (Telescope) |

## LSP & Code Actions

| Key | Mode | Description |
|---|---|---|
| `<leader>la` | n, v | Code actions (preview) |
| `<leader>lo` | n | Toggle code outline (aerial) |
| `<F2>` | n | Rename symbol |
| `<F12>` | n | Go to definition |
| `<S-F12>` | n | Find references |

## Git — Hunk Navigation (gitsigns)

| Key | Mode | Description |
|---|---|---|
| `]h` | n | Next hunk |
| `[h` | n | Previous hunk |

## Git — Hunk Actions (gitsigns)

| Key | Mode | Description |
|---|---|---|
| `<leader>hs` | n, v | Stage hunk |
| `<leader>hr` | n, v | Reset hunk |
| `<leader>hS` | n | Stage entire buffer |
| `<leader>hR` | n | Reset entire buffer |
| `<leader>hp` | n | Preview hunk |
| `<leader>hi` | n | Preview hunk inline |
| `<leader>hb` | n | Blame line (full) |
| `<leader>hd` | n | Diff this |
| `<leader>hD` | n | Diff this (previous) |
| `<leader>hQ` | n | All hunks to quickfix |
| `<leader>hq` | n | Buffer hunks to quickfix |

## Git — Toggles (gitsigns)

| Key | Mode | Description |
|---|---|---|
| `<leader>tb` | n | Toggle current line blame |
| `<leader>tw` | n | Toggle word diff |

## Git — Text Objects (gitsigns)

| Key | Mode | Description |
|---|---|---|
| `ih` | o, x | Select hunk |

## Git — Neogit

| Key | Mode | Description |
|---|---|---|
| `<leader>gg` | n | Open Neogit |
| `<leader>gc` | n | Git commit |
| `<leader>gp` | n | Git pull |
| `<leader>gP` | n | Git push |

## Treesitter — Incremental Selection

| Key | Mode | Description |
|---|---|---|
| `<CR>` | n | Init / expand selection |
| `<S-CR>` | n | Expand to scope |
| `<BS>` | n | Shrink selection |

## Treesitter — Text Objects

| Key | Mode | Description |
|---|---|---|
| `af` | o, x | Select around function |
| `if` | o, x | Select inside function |
| `ac` | o, x | Select around class |
| `ic` | o, x | Select inside class |
| `aa` | o, x | Select around parameter |
| `ia` | o, x | Select inside parameter |

## Treesitter — Navigation

| Key | Mode | Description |
|---|---|---|
| `]f` | n | Next function start |
| `]F` | n | Next function end |
| `[f` | n | Previous function start |
| `[F` | n | Previous function end |
| `]c` | n | Next class start |
| `]C` | n | Next class end |
| `[c` | n | Previous class start |
| `[C` | n | Previous class end |

## Move Lines

| Key | Mode | Description |
|---|---|---|
| `<M-S-Up>` | n | Move line up |
| `<M-S-Down>` | n | Move line down |
| `<M-S-Up>` | v | Move selection up |
| `<M-S-Down>` | v | Move selection down |

## TODO Navigation

| Key | Mode | Description |
|---|---|---|
| `]t` | n | Next TODO comment |
| `[t` | n | Previous TODO comment |

## Multi-Cursor (vim-visual-multi)

| Key | Mode | Description |
|---|---|---|
| `<C-d>` | n | Select word under cursor / next occurrence |
| `<C-Down>` | n | Add cursor down |
| `<C-Up>` | n | Add cursor up |
| `q` | VM | Skip current and go to next |
| `Q` | VM | Remove current cursor |
| `<Esc>` | VM | Exit multi-cursor mode |

## Claude Code

| Key | Mode | Description |
|---|---|---|
| `<leader>ac` | n | Toggle Claude Code |
| `<leader>af` | n | Focus Claude Code |
| `<leader>as` | v | Send selection to Claude |
| `<leader>aa` | n | Accept diff |
| `<leader>ad` | n | Reject diff |

## Markdown (markdown-oxide LSP, Markdown files)

| Key | Mode | Description |
|---|---|---|
| `gd` / `<F12>` | n | Follow `[[wiki-link]]` (go to definition) |
| `gr` / `<S-F12>` | n | Show backlinks (find references) |
| `<F2>` | n | Rename note and update all references |
| `<C-t>` | n | Search all headings across vault |
| `<leader>lo` | n | Toggle heading outline (aerial) |
| `:Daily` | cmd | Open today's daily note |

## Salesforce (sf.nvim, Apex/SOQL/SOSL files)

### Org Management

| Key | Mode | Description |
|---|---|---|
| `<leader>ss` | n | Set target org (workspace) |
| `<leader>sS` | n | Set global target org |
| `<leader>sf` | n | Fetch org list |
| `<leader>so` | n | Open target org |
| `<leader>s-` | n | cd into SF root |
| `<leader><leader>` | n | Toggle SF terminal |
| `<C-c>` | n | Cancel running command |

### Metadata

| Key | Mode | Description |
|---|---|---|
| `<leader>ml` | n | List metadata to retrieve |
| `<leader>mtl` | n | List metadata types |
| `<leader>ma` | n | Retrieve apex under cursor |

### File Operations (metadata files)

| Key | Mode | Description |
|---|---|---|
| `<leader>sO` | n | Open current file in org |
| `<leader>sd` | n | Diff in target org |
| `<leader>sD` | n | Diff in org (select) |
| `<leader>sp` | n | Push current file |
| `<leader>sr` | n | Retrieve current file |
| `<leader>sR` | n | Rename apex (remote + local) |
| `<leader>sX` | n | Delete apex (remote + local) |

### SOQL

| Key | Mode | Description |
|---|---|---|
| `<leader>sq` | v | Run highlighted SOQL |

### Testing

| Key | Mode | Description |
|---|---|---|
| `<leader>ta` | n | Run all tests in file |
| `<leader>tA` | n | Run all tests with coverage |
| `<leader>tt` | n | Run test under cursor |
| `<leader>tT` | n | Run test under cursor with coverage |
| `<leader>to` | n | Open test select buffer |
| `<leader>tr` | n | Repeat last test |

### Code Coverage

| Key | Mode | Description |
|---|---|---|
| `\s` | n | Toggle coverage signs |
| `[v` | n | Previous uncovered line |
| `]v` | n | Next uncovered line |

### Utilities

| Key | Mode | Description |
|---|---|---|
| `<leader>ct` | n | Create ctags file |
| `<leader>ft` | n | List updated ctags (fzf) |
| `<leader>cc` | n | Copy apex class name |
