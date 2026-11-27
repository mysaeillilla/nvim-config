
return {
    -- Mason: installs language servers
    {
        "mason-org/mason.nvim",
        opts = {

            ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
            }
        }

        },
    },

    -- LSP configuration
    {
        "neovim/nvim-lspconfig",
    },

    -- Mason and LSP integration
    {
        "mason-org/mason-lspconfig.nvim",

        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },

        opts = {
            ensure_installed = {
                "lua_ls",
             
            },
        },

        config = function(_, opts)
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            checkThirdParty = false,
                        },
                    },
                },
            })

            require("mason-lspconfig").setup(opts)
        end,
    },
}
