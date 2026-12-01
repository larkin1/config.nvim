local M = {}


function M.run_current_file()
  local ft = vim.bo.filetype

  if ft == "go" then
    vim.cmd("w")
    vim.cmd("!go run %")
  elseif ft == "rust" then
    vim.cmd("w")
    vim.cmd("!cargo run")
  elseif ft == "python" then
    vim.cmd("w")
    vim.cmd("!python3 %")
  elseif ft == "sh" or ft == "bash" then
    vim.cmd("w")
    vim.cmd("!bash %")
  elseif ft == "vhs" then
    vim.cmd("w")
    vim.cmd("!vhs %")
  elseif ft == "qml" then
    vim.cmd("w")
    vim.cmd("!pkill quickshell; quickshell -d")
  elseif ft == "c" or ft == "cpp" then
    vim.cmd("w")
    local cc = ft == "c" and "gcc" or "g++"
    local bin = vim.fn.tempname()
    vim.cmd("!" .. cc .. " -Wall -Wextra -g % -o " .. bin .. " && " .. bin)
  end
end

return M
