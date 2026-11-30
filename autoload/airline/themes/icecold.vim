" Icecold airline theme. Uses the same palette and icecold_termcolors setting.
let s:p = icecold#palette()
let g:airline#themes#icecold#palette = {}

" Each mode supplies the A/B accents; C stays on a quiet background.
for [s:mode, s:accents] in items({
      \ 'normal': ['0D', '0C'],
      \ 'insert': ['0B', '0F'],
      \ 'replace': ['08', '0E'],
      \ 'visual': ['0A', '09'],
      \ 'inactive': ['03', '02'],
      \ })
  let s:a = [s:p['00'][0], s:p[s:accents[0]][0], s:p['00'][1], s:p[s:accents[0]][1]]
  let s:b = [s:p['00'][0], s:p[s:accents[1]][0], s:p['00'][1], s:p[s:accents[1]][1]]
  if s:mode ==# 'inactive'
    let s:a = [s:p['04'][0], s:p['01'][0], s:p['04'][1], s:p['01'][1]]
    let s:b = copy(s:a)
  endif
  let s:c = [s:p['05'][0], s:p['01'][0], s:p['05'][1], s:p['01'][1]]
  let s:colors = airline#themes#generate_color_map(s:a, s:b, s:c)
  let g:airline#themes#icecold#palette[s:mode] = s:colors
  let g:airline#themes#icecold#palette[s:mode . '_modified'] = {
        \ 'airline_c': [s:p['09'][0], s:p['01'][0], s:p['09'][1], s:p['01'][1], 'bold'],
        \ }
endfor
let g:airline#themes#icecold#palette.insert_paste = {
      \ 'airline_a': [s:p['00'][0], s:p['09'][0], s:p['00'][1], s:p['09'][1], 'bold'],
      \ }

" Override airline's built-in colors, including paste and terminal sections.
for s:colors in values(g:airline#themes#icecold#palette)
  let s:colors.airline_warning = [s:p['00'][0], s:p['09'][0], s:p['00'][1], s:p['09'][1], 'bold']
  let s:colors.airline_error = [s:p['00'][0], s:p['08'][0], s:p['00'][1], s:p['08'][1], 'bold']
  let s:colors.airline_term = [s:p['0C'][0], s:p['01'][0], s:p['0C'][1], s:p['01'][1], '']
endfor
let g:airline#themes#icecold#palette.accents = {}
for [s:name, s:base] in items({'red': '08', 'green': '0B', 'blue': '0D',
      \ 'yellow': '0A', 'orange': '09', 'purple': '0E'})
  let g:airline#themes#icecold#palette.accents[s:name] = [s:p[s:base][0], '', s:p[s:base][1], '', '']
endfor

unlet s:p s:mode s:accents s:a s:b s:c s:colors s:name s:base
