return {
    {
        -- Requires wsl-open on WSL2
        -- https://github.com/4U6U57/wsl-open
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        init = function()
            vim.g.mkdp_markdown_css = vim.fn.expand("~/n8-config/nvim/mkdp.css")
        end,
        build = function(plugin)
            vim.cmd [[Lazy load markdown-preview.nvim]]
            vim.fn["mkdp#util#install"]() 
        end,
    },
}
