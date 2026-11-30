vim-rc  := '$HOME/.vimrc'
vim-dir := '$HOME/.vim'

install:
    mkdir -p "{{ vim-dir }}/autoload/airline/themes/"
    mkdir -p "{{ vim-dir }}/colors"
    cp autoload/icecold.vim "{{ vim-dir }}/autoload/"
    cp autoload/airline/themes/icecold.vim "{{ vim-dir }}/autoload/airline/themes/"
    cp colors/icecold.vim "{{ vim-dir }}/colors/"

@activate:
  echo 'set termguicolors'   | tee -a {{ vim-rc }}
  echo 'colorscheme icecold' | tee -a {{ vim-rc }}
  echo "let g:airline_theme = 'icecold'" | tee -a {{ vim-rc }}

