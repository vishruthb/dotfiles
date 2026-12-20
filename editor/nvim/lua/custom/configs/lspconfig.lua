dofile(vim.g.base46_cache .. "lsp")

local utils = require "core.utils"

local capabilities = vim.lsp.protocol.make_client_capabilities()
pcall(function()
  capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
end)

local function on_attach(client, bufnr)
  client.server_capabilities.documentFormattingProvider = false
  client.server_capabilities.documentRangeFormattingProvider = false

  if client.name == "ruff" then
    client.server_capabilities.hoverProvider = false
  end

  utils.load_mappings("lspconfig", { buffer = bufnr })
end

local defaults = {
  on_attach = on_attach,
  capabilities = capabilities,
}

local servers = {
  bashls = {},
  dockerls = {},
  jsonls = {},
  marksman = {},
  ruff = {},
  taplo = {},
  ts_ls = {},
  yamlls = {},

  lua_ls = {
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
        workspace = {
          library = {
            [vim.fn.expand "$VIMRUNTIME/lua"] = true,
            [vim.fn.expand "$VIMRUNTIME/lua/vim/lsp"] = true,
            [vim.fn.stdpath "data" .. "/lazy/ui/nvchad_types"] = true,
            [vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy"] = true,
          },
          maxPreload = 100000,
          preloadFileSize = 10000,
        },
      },
    },
  },

  pyright = {
    settings = {
      python = {
        analysis = {
          autoSearchPaths = true,
          diagnosticMode = "workspace",
          typeCheckingMode = "basic",
          useLibraryCodeForTypes = true,
        },
      },
    },
  },

  gopls = {
    settings = {
      gopls = {
        analyses = {
          shadow = true,
          unusedparams = true,
        },
        gofumpt = true,
        staticcheck = true,
      },
    },
  },
}

for server, opts in pairs(servers) do
  opts = vim.tbl_deep_extend("force", defaults, opts)

  if vim.lsp.config then
    vim.lsp.config(server, opts)
    vim.lsp.enable(server)
  else
    require("lspconfig")[server].setup(opts)
  end
end
