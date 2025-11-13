local M = {}

function M.run_shell_block()
  local bufnr = 0
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  local row = vim.api.nvim_win_get_cursor(0)[1]

  local start, finish, session = nil, nil, nil

  -- Find start of block
  for i = row - 1, 0, -1 do
    local line = lines[i]
    if line:match("^```shell") then
      start = i
      session = line:match("@([%w_-]+)")
      break
    end
  end

  -- Find end of block
  for i = row, #lines do
    if lines[i]:match("^```$") then
      finish = i
      break
    end
  end

  if not start or not finish then
    print("No valid ```shell block found.")
    return
  end

  local code = {}
  for i = start + 1, finish - 1 do
    table.insert(code, lines[i])
  end
  local cmd = table.concat(code, "\n")

  if session then
    local tmux_cmd = string.format([[tmux send-keys -t %s '%s' Enter]], session, cmd:gsub("'", "'\\''"))
    vim.fn.system(tmux_cmd)
    print("Sent to tmux session: @" .. session)
  else
    -- Run and capture output
    local output = vim.fn.system(cmd)
    local output_lines = vim.split(output, "\n", { plain = true })

    -- Insert after the block
    local insert_pos = finish
    table.insert(output_lines, 1, "```output")
    table.insert(output_lines, "```")

    vim.api.nvim_buf_set_lines(bufnr, insert_pos + 1, insert_pos + 1, false, output_lines)
    print("Output inserted below the block.")
  end
end

return M

