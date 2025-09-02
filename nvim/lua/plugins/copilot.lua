return {
  "zbirenbaum/copilot.lua",
  opts = {
    suggestion = {
      enabled = not vim.g.ai_cmp,
      auto_trigger = true,
      hide_during_completion = vim.g.ai_cmp,
      keymap = { accept = false, next = "<M-]>", prev = "<M-[>" },
    },
  },
  panel = {
    enabled = false,
    auto_refresh = false,
    keymap = {
      jump_prev = "<M-[>",
      jump_next = "<M-]>",
      accept = false,
      refresh = "<C-r>",
      open = "<C-e>",
    },
  },
}
