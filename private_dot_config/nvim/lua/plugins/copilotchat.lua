return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      "zbirenbaum/copilot.lua", -- must already be installed
      "nvim-lua/plenary.nvim",
    },
    cmd = { "CopilotChat", "CopilotChatToggle" },
    opts = function()
      local user = vim.env.USER or "User"
      user = user:sub(1, 1):upper() .. user:sub(2)
      return {
        auto_insert_mode = true,
        question_header = "  " .. user .. " ",
        answer_header = "  Copilot ",
        window = {
          layout = "float", --  use floating window instead of side panel
          relative = "editor",
          width = 0.5,
          height = 0.5,
          row = nil, -- center vertically
          col = nil, -- center horizontally
          border = "rounded",
        },
        tools = true, -- enable built-in tools
      }
    end,
    keys = {
      -- Chat commands
      { "<leader>cc", "<cmd>CopilotChat<CR>", desc = "CopilotChat - Open chat" },
      { "<leader>ct", "<cmd>CopilotChatToggle<CR>", desc = "CopilotChat - Toggle chat" },
      { "<leader>cr", "<cmd>CopilotChatReset<CR>", desc = "CopilotChat - Reset chat" },
      { "<leader>cs", "<cmd>CopilotChatStop<CR>", desc = "CopilotChat - Stop" },

      -- Built-in prompts (normal mode)
      { "<leader>ce", "<cmd>CopilotChatExplain<CR>", desc = "CopilotChat - Explain code", mode = "n" },
      { "<leader>cf", "<cmd>CopilotChatFix<CR>", desc = "CopilotChat - Fix code", mode = "n" },
      { "<leader>co", "<cmd>CopilotChatOptimize<CR>", desc = "CopilotChat - Optimize code", mode = "n" },
      { "<leader>cd", "<cmd>CopilotChatDocs<CR>", desc = "CopilotChat - Generate docs", mode = "n" },
      { "<leader>cT", "<cmd>CopilotChatTests<CR>", desc = "CopilotChat - Generate tests", mode = "n" },
      { "<leader>cR", "<cmd>CopilotChatReview<CR>", desc = "CopilotChat - Review code", mode = "n" },
      { "<leader>cC", "<cmd>CopilotChatCommit<CR>", desc = "CopilotChat - Generate commit message", mode = "n" },

      -- Built-in prompts (visual mode)
      { "<leader>ce", "<cmd>CopilotChatExplain<CR>", desc = "CopilotChat - Explain selection", mode = "v" },
      { "<leader>cf", "<cmd>CopilotChatFix<CR>", desc = "CopilotChat - Fix selection", mode = "v" },
      { "<leader>co", "<cmd>CopilotChatOptimize<CR>", desc = "CopilotChat - Optimize selection", mode = "v" },
      { "<leader>cd", "<cmd>CopilotChatDocs<CR>", desc = "CopilotChat - Generate docs for selection", mode = "v" },
      { "<leader>cT", "<cmd>CopilotChatTests<CR>", desc = "CopilotChat - Generate tests for selection", mode = "v" },
      { "<leader>cR", "<cmd>CopilotChatReview<CR>", desc = "CopilotChat - Review selection", mode = "v" },

      -- Utility
      { "<leader>cp", "<cmd>CopilotChatPrompts<CR>", desc = "CopilotChat - Show prompts" },
      { "<leader>cmm", "<cmd>CopilotChatModels<CR>", desc = "CopilotChat - Show models" },

      -- Chat with selection
      { "<leader>cc", "<cmd>CopilotChat<CR>", desc = "CopilotChat - Chat with selection", mode = "v" },
    },
  },
}
