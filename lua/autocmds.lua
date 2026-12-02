require "nvchad.autocmds"

-- Toggle format-on-save (consumed by configs/conform.lua's format_on_save).
--   :FormatDisable   -> turn it off everywhere
--   :FormatDisable!  -> turn it off for the current buffer only
--   :FormatEnable    -> turn it back on
vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, { desc = "Disable format-on-save", bang = true })

vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, { desc = "Re-enable format-on-save" })
