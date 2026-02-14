vim.g.mapleader = " "
vim.keymap.set('n', '<F5>', [[:w<CR>:!g++ -Wall -Wextra -O2 % -o %< && ./%< <CR>]], { desc = "Compile and run C++" })
