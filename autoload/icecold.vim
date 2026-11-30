" Icecold palette by icyphox (https://icyphox.ga).
" Shared by the colorscheme and airline; [GUI hex, terminal index].
function! icecold#palette() abort
  let l:palette = {
        \ '00': ['#021012', 232, 0],
        \ '01': ['#031619', 233, 0],
        \ '02': ['#041f23', 234, 8],
        \ '03': ['#052e34', 235, 8],
        \ '04': ['#064048', 23, 7],
        \ '05': ['#095b67', 23, 7],
        \ '06': ['#0c7c8c', 30, 15],
        \ '07': ['#109cb0', 37, 15],
        \ '08': ['#16c1d9', 38, 1],
        \ '09': ['#b3ebf2', 153, 9],
        \ '0A': ['#80deea', 116, 3],
        \ '0B': ['#4dd0e1', 80, 2],
        \ '0C': ['#26c6da', 44, 6],
        \ '0D': ['#00bcd4', 38, 4],
        \ '0E': ['#00acc1', 37, 5],
        \ '0F': ['#0097a7', 31, 13],
        \ }
  let l:index = get(g:, 'icecold_termcolors', 256) == 16 ? 2 : 1
  for l:color in values(l:palette)
    let l:color[1] = l:color[l:index]
    call remove(l:color, 2)
  endfor
  return l:palette
endfunction
