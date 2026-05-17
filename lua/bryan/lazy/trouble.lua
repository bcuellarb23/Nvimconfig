return {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- Moving keys here ensures they work immediately and override Vim defaults
    keys = {
        {
            "<leader>tt",
            "<cmd>Trouble diagnostics toggle<cr>",
            desc = "Diagnostics (Trouble)",
        },
        {
            "[t",
            function()
                if require("trouble").is_open() then
                    require("trouble").prev({ skip_groups = true, jump = true })
                end
            end,
            desc = "Previous Trouble Item",
        },
        {
            "]t",
            function()
                if require("trouble").is_open() then
                    require("trouble").next({ skip_groups = true, jump = true })
                end
            end,
            desc = "Next Trouble Item",
        },
    },
    opts = {}, -- This handles the basic setup()
}
