vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
vim.g.colors_name = "aubergine"
vim.o.background = "dark"
vim.o.termguicolors = true

-- Palette
local p = {
  -- Backgrounds (Dark Aubergine)
  bg0      = "#2C001E", -- 100% darkest
  bg1      = "#411934", -- 90%
  bg2      = "#56334B", -- 80%
  bg3      = "#6B4C61", -- 70%

  -- Mid tones (Mid Aubergine)
  mid0     = "#5E2750", -- 100%
  mid1     = "#7E5273", -- 80%
  mid2     = "#9E7D96", -- 60%
  mid3     = "#AE93A7", -- 50%

  -- Accents (Canonical Aubergine)
  accent0  = "#772953", -- 100% primary accent
  accent1  = "#843E64", -- 90%
  accent2  = "#925375", -- 80%
  accent3  = "#9F6986", -- 70%
  accent4  = "#AD7E97", -- 60%
  accent5  = "#BB94A9", -- 50%

  -- Highlights (Light Aubergine)
  light0   = "#77216F", -- 100%
  light1   = "#924D8B", -- 80%
  light2   = "#9F639A", -- 70%
  light3   = "#BB90B7", -- 50%
  light4   = "#C8A6C5", -- 40%
  light5   = "#D6BCD3", -- 30%

  -- Foregrounds
  fg0      = "#F1E9ED", -- 10% brightest text
  fg1      = "#E3D4DC", -- 20%
  fg2      = "#D6BECB", -- 30%
  fg3      = "#C8A9BA", -- 40%

  none     = "NONE",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Editor
hi("Normal",          { fg = p.fg0,     bg = p.bg0 })
hi("NormalNC",        { fg = p.fg1,     bg = p.bg0 })
hi("NormalFloat",     { fg = p.fg0,     bg = p.bg1 })
hi("FloatBorder",     { fg = p.accent0, bg = p.bg1 })
hi("FloatTitle",      { fg = p.fg0,     bg = p.bg1, bold = true })
hi("ColorColumn",     { bg = p.bg1 })
hi("CursorLine",      { bg = p.bg1 })
hi("CursorColumn",    { bg = p.bg1 })
hi("CursorLineNr",    { fg = p.accent0, bold = true })
hi("LineNr",          { fg = p.bg3 })
hi("SignColumn",      { fg = p.bg3,     bg = p.none })
hi("VertSplit",       { fg = p.mid0 })
hi("WinSeparator",    { fg = p.mid0 })
hi("Folded",          { fg = p.accent4, bg = p.bg1 })
hi("FoldColumn",      { fg = p.bg3,     bg = p.none })
hi("EndOfBuffer",     { fg = p.bg1 })
hi("NonText",         { fg = p.bg3 })
hi("SpecialKey",      { fg = p.bg3 })
hi("Whitespace",      { fg = p.bg2 })
hi("MatchParen",      { fg = p.fg0,     bg = p.mid0, bold = true })
hi("Conceal",         { fg = p.accent3 })

-- Selection / Visual
hi("Visual",          { bg = p.mid0 })
hi("VisualNOS",       { bg = p.mid0 })
hi("Search",          { fg = p.bg0,     bg = p.accent0, bold = true })
hi("IncSearch",       { fg = p.bg0,     bg = p.light0, bold = true })
hi("CurSearch",       { fg = p.bg0,     bg = p.light0, bold = true })
hi("Substitute",      { fg = p.bg0,     bg = p.accent2 })

-- Statusline
hi("StatusLine",      { fg = p.fg0,     bg = p.bg1 })
hi("StatusLineNC",    { fg = p.accent4, bg = p.bg0 })
hi("WildMenu",        { fg = p.bg0,     bg = p.accent0, bold = true })

-- Tabline
hi("TabLine",         { fg = p.accent4, bg = p.bg0 })
hi("TabLineSel",      { fg = p.fg0,     bg = p.mid0, bold = true })
hi("TabLineFill",     { bg = p.bg0 })

-- Popup menu
hi("Pmenu",           { fg = p.fg0,     bg = p.bg1 })
hi("PmenuSel",        { fg = p.fg0,     bg = p.mid0, bold = true })
hi("PmenuSbar",       { bg = p.bg2 })
hi("PmenuThumb",      { bg = p.accent0 })

-- Syntax
hi("Comment",         { fg = p.bg3,     italic = true })
hi("Constant",        { fg = p.light4 })
hi("String",          { fg = p.light4 })
hi("Character",       { fg = p.light3 })
hi("Number",          { fg = p.accent5 })
hi("Boolean",         { fg = p.accent0, bold = true })
hi("Float",           { fg = p.accent5 })
hi("Identifier",      { fg = p.fg1 })
hi("Function",        { fg = p.accent5 })
hi("Statement",       { fg = p.light0,  bold = true })
hi("Conditional",     { fg = p.light0 })
hi("Repeat",          { fg = p.light0 })
hi("Label",           { fg = p.accent2 })
hi("Operator",        { fg = p.light2 })
hi("Keyword",         { fg = p.light0,  italic = true })
hi("Exception",       { fg = p.accent0, bold = true })
hi("PreProc",         { fg = p.accent2 })
hi("Include",         { fg = p.accent2 })
hi("Define",          { fg = p.accent2 })
hi("Macro",           { fg = p.accent3 })
hi("PreCondit",       { fg = p.accent2 })
hi("Type",            { fg = p.light1 })
hi("StorageClass",    { fg = p.light1 })
hi("Structure",       { fg = p.light1 })
hi("Typedef",         { fg = p.light1 })
hi("Special",         { fg = p.accent3 })
hi("SpecialChar",     { fg = p.accent3 })
hi("Tag",             { fg = p.accent0 })
hi("Delimiter",       { fg = p.fg2 })
hi("SpecialComment",  { fg = p.accent4, italic = true })
hi("Debug",           { fg = p.accent0 })
hi("Underlined",      { underline = true })
hi("Error",           { fg = p.accent0, bold = true })
hi("Todo",            { fg = p.light0,  bg = p.mid0, bold = true })

-- Diagnostics
hi("DiagnosticError",            { fg = p.accent0 })
hi("DiagnosticWarn",             { fg = p.accent4 })
hi("DiagnosticInfo",             { fg = p.light2 })
hi("DiagnosticHint",             { fg = p.mid3 })
hi("DiagnosticUnnecessary",      { fg = p.bg3 })
hi("DiagnosticVirtualTextError", { fg = p.accent0, bg = p.bg1 })
hi("DiagnosticVirtualTextWarn",  { fg = p.accent4, bg = p.bg1 })
hi("DiagnosticVirtualTextInfo",  { fg = p.light2, bg = p.bg1 })
hi("DiagnosticVirtualTextHint",  { fg = p.mid3, bg = p.bg1 })
hi("DiagnosticUnderlineError",   { undercurl = true, sp = p.accent0 })
hi("DiagnosticUnderlineWarn",    { undercurl = true, sp = p.accent4 })
hi("DiagnosticUnderlineInfo",    { undercurl = true, sp = p.light2 })
hi("DiagnosticUnderlineHint",    { undercurl = true, sp = p.mid3 })

-- LSP
hi("LspReferenceText",  { bg = p.bg2 })
hi("LspReferenceRead",  { bg = p.bg2 })
hi("LspReferenceWrite", { bg = p.bg2, bold = true })
hi("LspInfoBorder",     { fg = p.accent0 })

-- Git signs
hi("GitSignsAdd",    { fg = p.mid3 })
hi("GitSignsChange", { fg = p.accent4 })
hi("GitSignsDelete", { fg = p.accent0 })

-- Diff
hi("DiffAdd",    { bg = "#3a1a30" })
hi("DiffChange", { bg = "#331525" })
hi("DiffDelete", { fg = p.accent0, bg = "#3d0d20" })
hi("DiffText",   { bg = "#5e2750" })

-- Telescope
hi("TelescopeNormal",         { fg = p.fg0,     bg = p.bg0 })
hi("TelescopeBorder",         { fg = p.accent0, bg = p.bg0 })
hi("TelescopePromptBorder",   { fg = p.mid0,    bg = p.bg1 })
hi("TelescopePromptNormal",   { fg = p.fg0,     bg = p.bg1 })
hi("TelescopePromptPrefix",   { fg = p.accent0 })
hi("TelescopeSelection",      { fg = p.fg0,     bg = p.mid0 })
hi("TelescopeSelectionCaret", { fg = p.accent0, bg = p.mid0 })
hi("TelescopeMatching",       { fg = p.light0,  bold = true })
hi("TelescopeResultsTitle",   { fg = p.fg0,     bg = p.accent0 })
hi("TelescopePreviewTitle",   { fg = p.fg0,     bg = p.mid0 })

-- nvim-tree / neo-tree
hi("NvimTreeNormal",       { fg = p.fg1, bg = p.bg0 })
hi("NvimTreeFolderIcon",   { fg = p.accent0 })
hi("NvimTreeOpenedFolderName", { fg = p.light0, bold = true })
hi("NvimTreeRootFolder",   { fg = p.accent0, bold = true })
hi("NeoTreeNormal",        { fg = p.fg1, bg = p.bg0 })
hi("NeoTreeNormalNC",      { fg = p.fg1, bg = p.bg0 })

-- Indent guides
hi("IblIndent",     { fg = p.bg2 })
hi("IblScope",      { fg = p.mid0 })
hi("IndentBlanklineChar",      { fg = p.bg2 })
hi("IndentBlanklineScopeChar", { fg = p.mid0 })

-- Which-key
hi("WhichKey",          { fg = p.light0 })
hi("WhichKeyGroup",     { fg = p.accent4 })
hi("WhichKeyDesc",      { fg = p.fg1 })
hi("WhichKeySeperator", { fg = p.bg3 })
hi("WhichKeyFloat",     { bg = p.bg1 })
hi("WhichKeyBorder",    { fg = p.accent0 })

-- Snacks (dashboard etc)
hi("SnacksDashboardHeader",  { fg = p.accent0, bold = true })
hi("SnacksDashboardIcon",    { fg = p.light0 })
hi("SnacksDashboardKey",     { fg = p.accent0, bold = true })
hi("SnacksDashboardDesc",    { fg = p.fg2 })
hi("SnacksDashboardFooter",  { fg = p.bg3, italic = true })

-- Terminal colors
vim.g.terminal_color_0  = p.bg0
vim.g.terminal_color_1  = p.accent0
vim.g.terminal_color_2  = p.mid3
vim.g.terminal_color_3  = p.accent4
vim.g.terminal_color_4  = p.light0
vim.g.terminal_color_5  = p.accent2
vim.g.terminal_color_6  = p.light2
vim.g.terminal_color_7  = p.fg0
vim.g.terminal_color_8  = p.bg2
vim.g.terminal_color_9  = p.accent1
vim.g.terminal_color_10 = p.fg3
vim.g.terminal_color_11 = p.light4
vim.g.terminal_color_12 = p.light1
vim.g.terminal_color_13 = p.accent2
vim.g.terminal_color_14 = p.light3
vim.g.terminal_color_15 = p.fg0
