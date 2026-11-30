" Icecold — Base16 colorscheme for classic Vim.
" Palette author: icyphox (https://icyphox.ga)
" Install colors/ and autoload/ under ~/.vim, then use :colorscheme icecold.
" Options (set before loading): g:icecold_termcolors = 16 or 256 (default),
" g:icecold_terminal_italics = 0 to disable italics (default: 1).
" For exact colors in a compatible terminal, use :set termguicolors.

set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'icecold'

let s:palette = icecold#palette()
let s:italic = get(g:, 'icecold_terminal_italics', 1) ? 'italic' : 'NONE'
let s:bold_italic = get(g:, 'icecold_terminal_italics', 1) ? 'bold,italic' : 'bold'

function! s:Hi(group, fg, bg, attr) abort
  let l:fg = get(s:palette, a:fg, ['NONE', 'NONE'])
  let l:bg = get(s:palette, a:bg, ['NONE', 'NONE'])
  execute 'highlight' a:group
        \ 'guifg=' . l:fg[0] 'guibg=' . l:bg[0] 'gui=' . a:attr
        \ 'ctermfg=' . l:fg[1] 'ctermbg=' . l:bg[1] 'cterm=' . a:attr
endfunction

" Editor interface.
call s:Hi('Normal',       '05', '00', 'NONE')
call s:Hi('Cursor',       '00', '05', 'NONE')
call s:Hi('CursorLine',   '',   '01', 'NONE')
call s:Hi('CursorColumn', '',   '01', 'NONE')
call s:Hi('ColorColumn',  '',   '01', 'NONE')
call s:Hi('LineNr',       '03', '00', 'NONE')
call s:Hi('CursorLineNr', '0A', '01', 'NONE')
call s:Hi('SignColumn',   '03', '00', 'NONE')
call s:Hi('FoldColumn',   '03', '00', 'NONE')
call s:Hi('Folded',       '03', '01', 'NONE')
call s:Hi('NonText',      '03', '00', 'NONE')
call s:Hi('SpecialKey',   '03', '',   'NONE')
call s:Hi('EndOfBuffer',  '03', '00', 'NONE')
call s:Hi('VertSplit',    '02', '02', 'NONE')
call s:Hi('StatusLine',   '05', '02', 'NONE')
call s:Hi('StatusLineNC', '04', '01', 'NONE')
call s:Hi('TabLine',      '04', '01', 'NONE')
call s:Hi('TabLineFill',  '04', '01', 'NONE')
call s:Hi('TabLineSel',   '0A', '02', 'bold')
call s:Hi('Visual',       '',   '02', 'NONE')
call s:Hi('Search',       '01', '0A', 'NONE')
call s:Hi('IncSearch',    '01', '09', 'NONE')
call s:Hi('MatchParen',   '08', '02', 'bold')
call s:Hi('Pmenu',        '05', '01', 'NONE')
call s:Hi('PmenuSel',     '00', '0D', 'NONE')
call s:Hi('PmenuSbar',    '',   '02', 'NONE')
call s:Hi('PmenuThumb',   '',   '04', 'NONE')
call s:Hi('WildMenu',     '00', '0A', 'NONE')
call s:Hi('Directory',    '0D', '',   'NONE')
call s:Hi('Title',        '0D', '',   'bold')
call s:Hi('Question',     '0B', '',   'NONE')
call s:Hi('MoreMsg',      '0B', '',   'NONE')
call s:Hi('ModeMsg',      '05', '',   'NONE')
call s:Hi('WarningMsg',   '09', '',   'bold')
call s:Hi('ErrorMsg',     '08', '00', 'bold')
call s:Hi('Conceal',      '0C', '',   'NONE')

" Standard Base16 syntax mappings; child groups inherit Vim's defaults.
call s:Hi('Comment',      '03', '',   s:italic)
call s:Hi('Constant',     '09', '',   'NONE')
call s:Hi('String',       '0B', '',   'NONE')
call s:Hi('Character',    '08', '',   'NONE')
call s:Hi('Number',       '09', '',   'NONE')
call s:Hi('Boolean',      '09', '',   'NONE')
call s:Hi('Float',        '09', '',   'NONE')
call s:Hi('Identifier',   '08', '',   'NONE')
call s:Hi('Function',     '0D', '',   'NONE')
call s:Hi('Statement',    '0E', '',   'NONE')
call s:Hi('Label',        '0D', '',   'NONE')
call s:Hi('Keyword',      '0E', '',   'NONE')
call s:Hi('Operator',     '05', '',   'NONE')
call s:Hi('PreProc',      '0A', '',   'NONE')
call s:Hi('Include',      '0D', '',   'NONE')
call s:Hi('Define',       '0E', '',   'NONE')
call s:Hi('Macro',        '08', '',   'NONE')
call s:Hi('Type',         '0A', '',   'NONE')
call s:Hi('StorageClass', '0A', '',   'NONE')
call s:Hi('Structure',    '0E', '',   'NONE')
call s:Hi('Typedef',      '0A', '',   'NONE')
call s:Hi('Special',      '0C', '',   'NONE')
call s:Hi('Delimiter',    '0F', '',   'NONE')
call s:Hi('Underlined',   '0D', '',   'underline')
call s:Hi('Ignore',       '00', '',   'NONE')
call s:Hi('Error',        '08', '00', 'bold')
call s:Hi('Todo',         '0A', '01', 'bold')

" Diffs and spelling stay within the original palette.
call s:Hi('DiffAdd',      '0B', '01', 'NONE')
call s:Hi('DiffChange',   '0A', '01', 'NONE')
call s:Hi('DiffDelete',   '08', '01', 'NONE')
call s:Hi('DiffText',     '09', '02', 'bold')
call s:Hi('SpellBad',     '08', '',   'underline')
call s:Hi('SpellCap',     '0D', '',   'underline')
call s:Hi('SpellRare',    '0E', '',   'underline')
call s:Hi('SpellLocal',   '0C', '',   'underline')
highlight SpellBad guisp=#16c1d9
highlight SpellCap guisp=#00bcd4
highlight SpellRare guisp=#00acc1
highlight SpellLocal guisp=#26c6da

highlight! link lCursor Cursor
highlight! link CursorIM Cursor
highlight! link VisualNOS Visual
highlight! link StatusLineTerm StatusLine
highlight! link StatusLineTermNC StatusLineNC
highlight! link Terminal Normal
highlight! link QuickFixLine Visual
highlight! link Sneak Search

" HTML/XML and the Markdown syntax plugins supported by Embark.
highlight! link htmlTag Special
highlight! link htmlEndTag htmlTag
highlight! link htmlTagName Keyword
highlight! link htmlTagN Keyword
highlight! link xmlTag htmlTag
highlight! link xmlEndTag htmlTag
highlight! link xmlTagName htmlTagName
call s:Hi('htmlH1', '0D', '', s:bold_italic)
call s:Hi('htmlH2', '0D', '', 'bold')
call s:Hi('htmlH3', '0A', '', s:italic)
call s:Hi('htmlH4', '0A', '', s:italic)
call s:Hi('htmlH5', '0C', '', 'NONE')
call s:Hi('htmlH6', '0C', '', 'NONE')
call s:Hi('htmlLink', '0D', '', 'underline')
call s:Hi('htmlItalic', '', '', s:italic)
call s:Hi('htmlBold', '', '', 'bold')
call s:Hi('htmlBoldItalic', '', '', s:bold_italic)
call s:Hi('markdownBold', '05', '', 'bold')
call s:Hi('markdownItalic', '05', '', s:italic)
call s:Hi('markdownBoldItalic', '05', '', s:bold_italic)
for s:level in range(1, 6)
  execute 'highlight! link markdownH' . s:level 'htmlH' . s:level
endfor

for s:group in [
      \ 'markdownBlockquote', 'markdownEscape', 'markdownHeadingDelimiter',
      \ 'markdownHeadingRule', 'markdownLinkText', 'markdownListMarker',
      \ 'markdownOrderedListMarker', 'markdownRule', 'markdownUrlTitle',
      \ 'markdownCode', 'markdownCodeDelimiter', 'mkdBlockQuote',
      \ 'mkdLineContinue', 'mkdLink', 'mkdListItem', 'mkdNonListItemBlock',
      \ 'mkdRule', 'mkdCode', 'mkdIndentCode', 'markdownBlockquoteDelimiter',
      \ 'markdownInlineDelimiter', 'markdownItemDelimiter',
      \ 'markdownFencedCodeBlock', 'markdownInlineCode', 'mmdFootnoteMarker',
      \ 'mmdTableAlign', 'mmdTableDelimiter', 'mmdTableHeadDelimiter',
      \ 'mmdTableHeader', 'mmdTableCaptionDelimiter', 'mmdTableCaption',
      \ 'diffSubname',
      \ ]
  execute 'highlight! link' s:group 'Normal'
endfor
for s:group in [
      \ 'markdownId', 'markdownIdDeclaration', 'markdownLinkDelimiter',
      \ 'markdownLinkTextDelimiter', 'markdownUrlDelimiter',
      \ 'markdownUrlTitleDelimiter', 'mkdDelimiter', 'mkdID', 'mkdLinkDef',
      \ 'markdownLinkReference', 'markdownLinkTextContainer',
      \ 'markdownLinkUrlContainer', 'mmdFootnoteDelimiter', 'qfLineNr',
      \ 'jsxOpenPunct',
      \ ]
  call s:Hi(s:group, '04', '', 'NONE')
endfor
for s:group in ['markdownUrl', 'mkdUrl', 'markdownLinkUrl']
  call s:Hi(s:group, '04', '', 'underline')
endfor

" JavaScript/JSX and Elixir.
for s:group in ['jsAsyncKeyword', 'jsForAwait', 'jsConditional',
      \ 'jsExtendsKeyword', 'jsReturn', 'jsRepeat']
  execute 'highlight! link' s:group 'PreProc'
endfor
highlight! link jsClassKeyword Type
highlight! link jsClassDefinition Type
highlight! link jsxClosePunct jsxOpenPunct
highlight! link elixirVariable Type
highlight! link elixirAtom String

" Git signs, Fugitive, ALE, CtrlP and NERDTree.
call s:Hi('GitGutterAdd', '0B', '00', 'NONE')
call s:Hi('GitGutterDelete', '08', '00', 'NONE')
call s:Hi('GitGutterChange', '0A', '00', 'NONE')
highlight! link GitGutterChangeDelete GitGutterDelete
highlight! link SignifySignAdd GitGutterAdd
highlight! link SignifySignDelete GitGutterDelete
highlight! link SignifySignChange GitGutterChange
highlight! link GitSignsAdd GitGutterAdd
highlight! link GitSignsChange GitGutterChange
highlight! link GitSignsDelete GitGutterDelete
highlight! link GitSignsChangedelete GitGutterDelete
highlight! link GitSignsTopdelete GitGutterDelete
highlight! link diffAdded String
highlight! link diffRemoved Identifier
highlight! link diffFile Type
highlight! link diffIndexLine Type
highlight! link diffOldFile Function
highlight! link diffNewFile Function
highlight! link diffLine Type
highlight! link ALEErrorSign GitGutterDelete
highlight! link ALEWarningSign GitGutterChange
call s:Hi('ALEVirtualTextWarning', '09', '', 'NONE')
call s:Hi('CtrlPMatch', '0A', '', 'bold')
highlight! link NERDTreeDir Directory
highlight! link NERDTreeFlags String

" ANSI slots used by classic Vim's :terminal, not the host terminal.
let g:terminal_ansi_colors = []
for s:base in ['00', '08', '0B', '0A', '0D', '0E', '0C', '05',
      \ '03', '09', '0B', '0A', '0D', '0E', '0C', '07']
  call add(g:terminal_ansi_colors, s:palette[s:base][0])
endfor

delfunction s:Hi
unlet s:palette s:italic s:bold_italic s:level s:group s:base
