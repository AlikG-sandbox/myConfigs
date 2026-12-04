syntax on
filetype plugin indent on
set number              " Включить нумерацию строк
set hls
set tabstop=4           " Размер табуляции
set shiftwidth=4
set expandtab           " Превращать табы в пробелы
set cindent             " Умные отступы для C-подобных языков
set mouse=a
autocmd FileType make setlocal noexpandtab

" --- Быстрая компиляция через GCC ---
" Нажмите F5, чтобы скомпилировать текущий файл с отладочными символами (-g)
autocmd FileType c,cpp nnoremap <F5> :wa <BAR> !make <CR>

" --- Интеграция с GDB (Termdebug) ---
" Загружаем встроенный плагин отладки
packadd termdebug

" Настройка внешнего вида: исходный код, сам GDB и переменные
let g:termdebug_popup = 1
let g:termdebug_wide = 163

" Горячие клавиши для отладки
nnoremap <F6> :Termdebug %< <CR>
nnoremap <F7> :Over<CR>
nnoremap <F8> :Step<CR>
nnoremap <F9> :Continue<CR>
nnoremap <F10> :Break<CR>
nnoremap <F11> :Clear<CR>
