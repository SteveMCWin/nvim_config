return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install({
                "json",
                "go",
                "gosum",
                "gomod",
                "html",
                "css",
                "http",
                "cpp",
                "cmake",
                "c",
                "lua",
                "markdown",
                "markdown_inline",
                "bash",
                "vim",
                "vimdoc",
                "python",
                "yaml",
                "hcl",
                "terraform",
                "dockerfile",
                "helm",
                "groovy",
            })

            vim.treesitter.language.register("bash", "sh")
            vim.treesitter.language.register("yaml", { "yaml.ansible", "yaml.docker-compose" })

            local highlight_disabled = { markdown = true }

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    if highlight_disabled[vim.bo[args.buf].filetype] then
                        return
                    end
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].syntax = "off"
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        config = function()
            require("nvim-treesitter-textobjects").setup({})
            local select = require("nvim-treesitter-textobjects.select")
            for _, mode in ipairs({ "x", "o" }) do
                vim.keymap.set(mode, "af", function() select.select_textobject("@function.outer", "textobjects") end)
                vim.keymap.set(mode, "if", function() select.select_textobject("@function.inner", "textobjects") end)
                vim.keymap.set(mode, "ac", function() select.select_textobject("@class.outer", "textobjects") end)
                vim.keymap.set(mode, "ic", function() select.select_textobject("@class.inner", "textobjects") end)
            end
        end,
    },
}
