local M = {}

M.general = {
  n = {
    ["<leader>w"] = { "<cmd>w<CR>", "Save file" },
    ["<leader>v"] = { '"+p', "Paste system clipboard" },
    ["<leader>qq"] = { "<cmd>qa<CR>", "Quit all" },

    ["<leader>sf"] = { "<cmd>Telescope find_files<CR>", "Search files" },
    ["<leader>sa"] = { "<cmd>Telescope find_files follow=true no_ignore=true hidden=true<CR>", "Search all files" },
    ["<leader>sg"] = { "<cmd>Telescope live_grep<CR>", "Search text" },
    ["<leader>sb"] = { "<cmd>Telescope buffers<CR>", "Search buffers" },
    ["<leader>sr"] = { "<cmd>Spectre<CR>", "Search and replace" },

    ["<leader>xx"] = { "<cmd>Trouble diagnostics toggle<CR>", "Problems" },
    ["<leader>xX"] = { "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", "Buffer problems" },
    ["<leader>cs"] = { "<cmd>Telescope lsp_document_symbols<CR>", "Document symbols" },
    ["<leader>cS"] = { "<cmd>Telescope lsp_workspace_symbols<CR>", "Workspace symbols" },

    ["<leader>lg"] = { "<cmd>LazyGit<CR>", "LazyGit" },
    ["<leader>tt"] = { "<cmd>TodoTelescope<CR>", "TODOs" },

    ["<leader>aa"] = { "<cmd>CodeCompanionActions<CR>", "AI actions" },
    ["<leader>ac"] = { "<cmd>CodeCompanionChat Toggle<CR>", "AI chat" },
    ["<leader>aC"] = { "<cmd>CodeCompanionCLI Ask<CR>", "AI CLI prompt" },
    ["<leader>ai"] = { "<cmd>CodeCompanion<CR>", "AI inline edit" },
  },

  v = {
    ["<leader>aa"] = { "<cmd>CodeCompanionActions<CR>", "AI actions" },
    ["<leader>ai"] = { "<cmd>CodeCompanion<CR>", "AI inline edit" },
    ["<leader>ad"] = { "<cmd>CodeCompanionChat Add<CR>", "AI add selection to chat" },
  },
}

return M
