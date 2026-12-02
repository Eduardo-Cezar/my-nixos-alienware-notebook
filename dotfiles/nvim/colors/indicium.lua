-- /etc/nixos/meu-tema-nvim/colors/meutema.lua

-- Reseta tudo para um estado limpo
vim.cmd('hi clear')
if vim.fn.exists('syntax_on') then
  vim.cmd('syntax reset')
end

-- Define o nome do tema e que ele é para um terminal com cores
vim.g.colors_name = 'meutema'
vim.opt.termguicolors = true

-- 1. SUA PALETA DE CORES
-- Defina todas as suas cores aqui para reutilizá-las facilmente.
-- Use códigos hexadecimais de 6 dígitos.
local palette = {
  preto      = '#1e2127',
  branco     = '#abb2bf',
  cinza      = '#5c6370',
  vermelho   = '#e06c75',
  verde      = '#98c379',
  amarelo    = '#e5c07b',
  azul       = '#61afef',
  magenta    = '#c678dd',
  ciano      = '#56b6c2',
  laranja    = '#d19a66',
  fundo_claro = '#282c34',
}

-- Função auxiliar para aplicar as cores
local function highlight(group, colors)
  local style = colors.style and 'gui=' .. colors.style or 'gui=NONE'
  local fg = colors.fg and 'guifg=' .. colors.fg or 'guifg=NONE'
  local bg = colors.bg and 'guibg=' .. colors.bg or 'guibg=NONE'
  local sp = colors.sp and 'guisp=' .. colors.sp or '' -- Cor de sublinhado
  vim.cmd('hi ' .. group .. ' ' .. style .. ' ' .. fg .. ' ' .. bg .. ' ' .. sp)
end

-- 2. GRUPOS DE DESTAQUE (HIGHLIGHTS)
-- Aqui você conecta sua paleta aos elementos do Neovim.
-- Esta é uma lista MÍNIMA para começar. Existem centenas de outros grupos.

-- Base do Editor
highlight('Normal',       { fg = palette.branco, bg = palette.preto })
highlight('SignColumn',   { fg = palette.cinza, bg = palette.preto })
highlight('LineNr',       { fg = palette.cinza, bg = palette.fundo_claro })
highlight('CursorLineNr', { fg = palette.laranja, bg = palette.preto, style = 'bold' })
highlight('Visual',       { bg = palette.fundo_claro }) -- Texto selecionado

-- Sintaxe Básica
highlight('Comment',      { fg = palette.cinza, style = 'italic' })
highlight('Constant',     { fg = palette.laranja })
highlight('String',       { fg = palette.verde })
highlight('Number',       { fg = palette.laranja })
highlight('Boolean',      { fg = palette.laranja })

highlight('Statement',    { fg = palette.magenta, style = 'bold' })
highlight('Keyword',      { fg = palette.magenta })
highlight('Operator',     { fg = palette.branco })

highlight('Function',     { fg = palette.azul })
highlight('Identifier',   { fg = palette.vermelho })

highlight('Type',         { fg = palette.amarelo })
highlight('Special',      { fg = palette.azul })

-- Mensagens e Menus
highlight('Pmenu',        { fg = palette.branco, bg = palette.fundo_claro }) -- Menu de autocompletar
highlight('PmenuSel',     { fg = palette.preto, bg = palette.azul }) -- Item selecionado no menu

-- Adicione mais highlights aqui conforme for precisando!
