-- Function to set colorscheme based on background mode
local function set_colorscheme()
  if vim.o.background == "dark" then
    vim.cmd.colorscheme('vesper')
  else
    -- Use default terminal colors in light mode
    vim.cmd.colorscheme('default')
  end
end

-- Set initial colorscheme
set_colorscheme()

-- Update colorscheme when background changes
vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "background",
  callback = set_colorscheme,
})
