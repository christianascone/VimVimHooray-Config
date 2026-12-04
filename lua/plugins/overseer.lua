return {
  {
    "stevearc/overseer.nvim",
    cmd = { "OverseerToggle", "OverseerRun" },
    config = function()
      require("overseer").setup()
    end,
  },
}
