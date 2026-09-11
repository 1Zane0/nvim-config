return {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        local telescope = require('telescope')
        telescope.setup({
            defaults = {
                preview = {
                    treesitter = false,
                }
            }
        })

        local builtin = require('telescope.builtin')

        vim.keymap.set('n', '<leader>ff', function()
            builtin.find_files({hidden = true})
        end, { desc = 'Telescope find files' })

        vim.keymap.set('n', '<leader>fg', function()
            builtin.live_grep({hidden = true})
        end, { desc = 'Telescope live grep' })

        vim.keymap.set('n', '<leader>fb', function()
            builtin.buffers({hidden = true})
        end, { desc = 'Telescope buffers' })

        vim.keymap.set('n', '<leader>fh', function()
            builtin.help_tags({hidden = true})
        end, { desc = 'Telescope help tags' })
    end
}
