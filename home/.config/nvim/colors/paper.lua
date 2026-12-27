-- Тёмная ASCII-схема: чёрный фон, мягкий кремовый текст.
local c = {
    bg    = "#000000",
    alt   = "#12120f",
    sel   = "#2a2924",
    fg    = "#cdc8b2",
    dim   = "#8a8673",
    faint = "#55534a",
    red   = "#d4223a",
    ochre = "#bdb58f",
    olive = "#a8b08a",
    slate = "#9aa3a8",
    brown = "#c49a8a",
    hl    = "#6b6230",
    dadd  = "#1f2a18",
    ddel  = "#3a1c18",
}

-- 'background' нужно задавать ДО highlight clear
vim.o.background = "dark"
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.g.colors_name = "paper"

local function hi(g, o) vim.api.nvim_set_hl(0, g, o) end

-- Интерфейс
hi("Normal",       { fg = c.fg, bg = c.bg })
hi("NormalFloat",  { fg = c.fg, bg = c.alt })
hi("FloatBorder",  { fg = c.fg, bg = c.alt })
hi("CursorLine",   { bg = c.alt })
hi("CursorLineNr", { fg = c.fg, bold = true })
hi("LineNr",       { fg = c.faint })
hi("SignColumn",   { bg = c.bg })
hi("ColorColumn",  { bg = c.alt })
hi("Visual",       { fg = c.bg, bg = c.fg })        -- выделение: инверсия цветов
hi("Search",       { fg = c.fg, bg = c.hl })
hi("IncSearch",    { fg = c.bg, bg = c.fg })
hi("MatchParen",   { bold = true, underline = true })
hi("WinSeparator", { fg = c.faint })
hi("NonText",      { fg = c.faint })
hi("SpecialKey",   { fg = c.faint })
hi("Folded",       { fg = c.dim, bg = c.alt })
hi("Directory",    { fg = c.fg, bold = true })
hi("Title",        { fg = c.fg, bold = true })
hi("ModeMsg",      { fg = c.fg, bold = true })
hi("MoreMsg",      { fg = c.fg, bold = true })
hi("ErrorMsg",     { fg = c.red, bold = true })
hi("WarningMsg",   { fg = c.ochre, bold = true })
hi("Pmenu",        { fg = c.fg, bg = c.alt })
hi("PmenuSel",     { fg = c.bg, bg = c.fg })
hi("PmenuSbar",    { bg = c.sel })
hi("PmenuThumb",   { bg = c.fg })

-- Инверсные полосы, как статусная строка на референсе
hi("StatusLine",   { fg = c.bg, bg = c.fg })
hi("StatusLineNC", { fg = c.dim, bg = c.sel })
hi("TabLine",      { fg = c.dim, bg = c.sel })
hi("TabLineSel",   { fg = c.bg, bg = c.fg, bold = true })
hi("TabLineFill",  { bg = c.sel })
hi("WinBar",       { fg = c.fg, bg = c.alt })

-- Синтаксис
hi("Comment",      { fg = c.dim, italic = true })
hi("Constant",     { fg = c.ochre })
hi("String",       { fg = c.olive })
hi("Number",       { fg = c.ochre })
hi("Boolean",      { fg = c.ochre, bold = true })
hi("Identifier",   { fg = c.fg })
hi("Function",     { fg = c.fg, bold = true })
hi("Statement",    { fg = c.fg, bold = true })
hi("Operator",     { fg = c.fg })
hi("PreProc",      { fg = c.brown })
hi("Type",         { fg = c.slate })
hi("Special",      { fg = c.brown })
hi("Delimiter",    { fg = c.dim })
hi("Todo",         { fg = c.fg, bg = c.hl, bold = true })
hi("Error",        { fg = c.red, bold = true })
hi("Underlined",   { underline = true })

-- Диагностика
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn",  { fg = c.ochre })
hi("DiagnosticInfo",  { fg = c.slate })
hi("DiagnosticHint",  { fg = c.dim })
hi("DiagnosticUnderlineError", { sp = c.red,   undercurl = true })
hi("DiagnosticUnderlineWarn",  { sp = c.ochre, undercurl = true })

-- Diff
hi("DiffAdd",    { bg = c.dadd })
hi("DiffChange", { bg = c.alt })
hi("DiffDelete", { fg = c.red, bg = c.ddel })
hi("DiffText",   { bg = c.sel, bold = true })
