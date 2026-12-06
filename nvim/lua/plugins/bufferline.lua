vim.pack.add { gh 'akinsho/bufferline.nvim' }
require("bufferline").setup({
  options = {
    numbers = "ordinal", -- or "buffer_id", or a function for custom formatting
  },
})

for i = 1, 9 do
  vim.keymap.set("n", "<leader>" .. i, function()
    require("bufferline").go_to(i, true)
  end, { desc = "Go to buffer " .. i })
end
