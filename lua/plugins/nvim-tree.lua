return {
    {
        "nvim-tree/nvim-tree.lua",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            require("nvim-tree").setup({
                view = {
                    width = 32,
                    side = "left",
                },

                renderer = {
                    group_empty = true,
                    highlight_git = true,
                    icons = {
                        show = {
                            file = true,
                            folder = true,
                            folder_arrow = true,
                            git = true,
                        },
                    },
                },

                filters = {
                    dotfiles = false,
                },

                git = {
                    enable = true,
                    ignore = false,
                },

                update_focused_file = {
                    enable = true,
                    update_root = false,
                },
            })

            -- Toggle file explorer
            vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

            -- Focus file explorer
            vim.keymap.set("n", "<leader>o", ":NvimTreeFocus<CR>")
        end,
    },
}
