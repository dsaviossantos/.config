return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      dartls = {
        filetypes = { "dart" },
        cmd = { "dart", "language-server", "--protocol=lsp" },
        init_options = {
          closingLabels = true,
          flutterOutline = true,
          onlyAnalyzeProjectsWithOpenFiles = true,
          outline = true,
          suggestFromUnimportedLibraries = true,
          showTodos = true,
        },
        root_dir = require("lspconfig").util.root_pattern("pubspec.yaml"),
        settings = {
          dart = {
            completeFunctionCalls = true,
            showTodos = true,
            suggestFromUnimportedLibraries = true,
          },
        },
      },
    },
  },
}
