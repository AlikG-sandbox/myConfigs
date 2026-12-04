
" An example for a vimrc file.
"
" Maintainer:	Bram Moolenaar <Bram@vim.org>
" Last change:	2019 Dec 17
"
" To use it, copy it to
"	       for Unix:  ~/.vimrc
"	      for Amiga:  s:.vimrc
"	 for MS-Windows:  $VIM\_vimrc
"	      for Haiku:  ~/config/settings/vim/vimrc
"	    for OpenVMS:  sys$login:.vimrc

" When started as "evim", evim.vim will already have done these settings, bail
" out.
if v:progname =~? "evim"
  finish
endif

" Get the defaults that most users want.
source $VIMRUNTIME/defaults.vim

if has("vms")
  set nobackup		" do not keep a backup file, use versions instead
else
  set backup		" keep a backup file (restore to previous version)
  if has('persistent_undo')
    set undofile	" keep an undo file (undo changes after closing)
  endif
endif

if &t_Co > 2 || has("gui_running")
  " Switch on highlighting the last used search pattern.
  set hlsearch
endif

" Put these in an autocmd group, so that we can delete them easily.
augroup vimrcEx
  au!

  " For all text files set 'textwidth' to 78 characters.
  autocmd FileType text setlocal textwidth=78
augroup END

" Add optional packages.
"
" The matchit plugin makes the % command work better, but it is not backwards
" compatible.
" The ! means the package won't be loaded right away but when plugins are
" loaded during initialization.
if has('syntax') && has('eval')
  packadd! matchit
endif

set number
set expandtab       " Convert Tab keypresses into spaces
set tabstop=4       " Display existing literal tabs as 4 spaces wide
set shiftwidth=4    " Indent by 4 spaces when using >>, <<, or auto-indent
set softtabstop=4   " Make Tab and Backspace treat 4 spaces as a single unit
set autoindent      " Copy indentation from the current line when starting a new line
set smartindent     " Automatically add extra indentation after '{' in C/C++

" --- НАСТРОЙКА GCC (Компиляция и запуск) ---
" Компиляция текущего файла с флагами отладки (-g) и предупреждений (-Wall)
autocmd FileType c,cpp nnoremap <F5> :w<CR>:!make<CR>

" Только компиляция через встроенный :make (ошибки откроются в окне Quickfix)
autocmd FileType c,cpp set makeprg=gcc\ -g\ -Wall\ %\ -o\ %<
autocmd FileType c,cpp nnoremap <F7> :w<CR>:make<CR>:copen<CR>

" --- НАСТРОЙКА GDB (Встроенный плагин Termdebug) ---
packadd termdebug
let g:termdebug_wide = 1 " Открывать окна отладчика вертикально (удобно для широких экранов)

" Горячие клавиши для отладки
nnoremap <F8> :Termdebug %<<CR>
nnoremap <F9> :Break<CR>
nnoremap <F10> :Over<CR>
nnoremap <F11> :Step<CR>
nnoremap <F12> :Continue<CR>
