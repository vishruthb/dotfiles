local cli_agents = {}

if vim.fn.executable "claude" == 1 then
  cli_agents.claude_code = {
    cmd = "claude",
    args = {},
    description = "Claude Code CLI",
    provider = "terminal",
  }
end

if vim.fn.executable "codex" == 1 then
  cli_agents.codex = {
    cmd = "codex",
    args = {},
    description = "OpenAI Codex CLI",
    provider = "terminal",
  }
end

local default_cli_agent = cli_agents.claude_code and "claude_code" or cli_agents.codex and "codex" or nil

return {
  adapters = {
    http = {
      ollama_gemma4 = function()
        return require("codecompanion.adapters").extend("ollama", {
          schema = {
            model = {
              default = "gemma4:e4b",
            },
            think = {
              default = true,
            },
            num_ctx = {
              default = 32768,
            },
          },
        })
      end,
    },
  },

  interactions = {
    chat = {
      adapter = {
        name = "ollama_gemma4",
        model = "gemma4:e4b",
      },
    },
    inline = {
      adapter = {
        name = "ollama_gemma4",
        model = "gemma4:e4b",
      },
    },
    cmd = {
      adapter = {
        name = "ollama_gemma4",
        model = "gemma4:e4b",
      },
    },
    background = {
      adapter = {
        name = "ollama_gemma4",
        model = "gemma4:e4b",
      },
    },
    cli = {
      agent = default_cli_agent,
      agents = cli_agents,
    },
  },

  display = {
    action_palette = {
      provider = "telescope",
    },
    chat = {
      show_settings = true,
    },
  },

  opts = {
    log_level = "WARN",
  },
}
