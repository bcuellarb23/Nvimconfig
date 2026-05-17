require("bryan.remap")
require("bryan.set")
require("bryan.lazy_init")

local augroup = vim.api.nvim_create_augroup
local bryanGroup = augroup('Bryan', {})

local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup('HighlightYank', {})

function R(name)
    require("plenary.reload").reload_module(name)
end

vim.filetype.add({
    extension = {
        templ = 'templ',
        html = 'htmldjango',
    }
})

local theme = 1 
autocmd('BufEnter', {
    group = bryanGroup,
    callback = function()
        if theme == 2 then
            pcall(vim.cmd.colorscheme, "tokyonight-night")
        else
            pcall(vim.cmd.colorscheme, "rose-pine-moon")
        end
    end
})
