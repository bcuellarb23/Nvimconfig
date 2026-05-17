return {
    "mbbill/undotree",
    config = function() 
        -- Using a string inside the keymap is the most reliable way for vim commands
        vim.keymap.set("n", "<leader>u", "<cmd>UndotreeToggle<CR>", { desc = "Toggle Undotree" })
    end
}
