return {
    {
        'dhruvasagar/vim-table-mode',
        config = function()
            vim.g.table_mode_corner = '|'

            local group = vim.api.nvim_create_augroup('TableModeFormatOptions', { clear = true })

            vim.api.nvim_create_autocmd('User', {
                group = group,
                pattern = 'TableModeEnabled',
                callback = function()
                    -- Save only once, so a second enable doesn't overwrite the original value
                    if vim.b.table_mode_saved_fo == nil then
                        vim.b.table_mode_saved_fo =
                            vim.api.nvim_get_option_value('formatoptions', { scope = 'local' })
                    end
                    vim.opt_local.formatoptions:remove({ 'a', 'w', 't' })
                end,
            })

            vim.api.nvim_create_autocmd('User', {
                group = group,
                pattern = 'TableModeDisabled',
                callback = function()
                    local saved = vim.b.table_mode_saved_fo
                    if saved ~= nil then
                        vim.opt_local.formatoptions = saved
                        vim.b.table_mode_saved_fo = nil
                    end
                end,
            })
        end,
    },
}
