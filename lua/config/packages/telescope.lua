local nmap = require('lib.keymaps.commons').nmap

return {
    'https://github.com/nvim-lua/plenary.nvim',
    {
        src = 'https://github.com/nvim-telescope/telescope.nvim',
        config = function()
            local builtin = require 'telescope.builtin'
            local actions = require 'telescope.actions'

            nmap('<leader>ff', builtin.find_files)
            nmap('<leader>fh', builtin.help_tags)
            nmap('<leader>fb', builtin.buffers)
            nmap('<leader>fg', builtin.live_grep)

            require('telescope').setup {}
        end
    },
    {
        src = 'https://github.com/rachartier/tiny-code-action.nvim',
        config = function()
            nmap('<leader>ca', require('tiny-code-action').code_action)
        end
    },
}
