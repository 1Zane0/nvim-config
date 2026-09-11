vim.keymap.set("n", "<leader>cd", vim.cmd.Ex, { desc = "Open file explorer (Ex)" })

vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

vim.keymap.set("n", "<leader>rp", function()
  vim.cmd("write")
  vim.cmd("split | terminal python3 " .. vim.fn.shellescape(vim.fn.expand("%")))
end, { desc = "Run current Python file" })

local cpp_term_buf = nil

vim.keymap.set("n", "<leader>rc", function()
  vim.cmd("write")
  local file = vim.fn.expand("%")
  local out = vim.fn.expand("%:p:r")
  local cmd = string.format(
    "g++ -std=c++23 -Wall -Wextra -g %s -o %s && %s",
    vim.fn.shellescape(file),
    vim.fn.shellescape(out),
    vim.fn.shellescape(out)
  )

  local old_buf = cpp_term_buf
  local reused = false
  if old_buf and vim.api.nvim_buf_is_valid(old_buf) then
    local wins = vim.fn.win_findbuf(old_buf)
    if wins[1] then
      vim.api.nvim_set_current_win(wins[1])
      reused = true
    end
  end
  if not reused then
    vim.cmd("rightbelow vsplit")
  end

  vim.cmd("terminal " .. cmd)
  vim.api.nvim_win_set_width(0, math.floor(vim.o.columns * 0.35))
  cpp_term_buf = vim.api.nvim_get_current_buf()
  vim.cmd("startinsert")

  if reused and old_buf ~= cpp_term_buf and vim.api.nvim_buf_is_valid(old_buf) then
    pcall(vim.api.nvim_buf_delete, old_buf, { force = true })
  end
end, { desc = "Compile & run current C++ file" })
