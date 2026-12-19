local M = {}

local todo_dir = vim.fn.stdpath("data") .. "/todos"
local todo_win = nil
local buffers = {}

local function get_project_root()
  return vim.fs.root(0, ".git") or vim.fn.getcwd()
end

local function get_todo_path()
  local root = get_project_root()
  local name = vim.fn.fnamemodify(root, ":t")
  local hash = vim.fn.sha256(root):sub(1, 12)

  vim.fn.mkdir(todo_dir, "p")

  return todo_dir .. "/" .. name .. "-" .. hash .. ".md"
end

local function save(buf)
  if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].modified then
    vim.api.nvim_buf_call(buf, function()
      vim.cmd("silent update")
    end)
  end
end

local function add_task(buf)
  local line = vim.api.nvim_win_get_cursor(0)[1]
  local current = vim.api.nvim_buf_get_lines(buf, line - 1, line, false)[1]

  if current == "" and vim.api.nvim_buf_line_count(buf) == 1 then
    vim.api.nvim_buf_set_lines(buf, 0, 1, false, { "- [ ] " })
    vim.api.nvim_win_set_cursor(0, { 1, 6 })
  else
    vim.api.nvim_buf_set_lines(buf, line, line, false, { "- [ ] " })
    vim.api.nvim_win_set_cursor(0, { line + 1, 6 })
  end

  vim.cmd("startinsert!")
end

local function toggle_task(buf)
  local line = vim.api.nvim_win_get_cursor(0)[1]

  local content = vim.api.nvim_buf_get_lines(buf, line - 1, line, false)[1]

  if content:match("^%s*%- %[ %]") then
    content = content:gsub("%[ %]", "[x]", 1)
  elseif content:match("^%s*%- %[x%]") then
    content = content:gsub("%[x%]", "[ ]", 1)
  else
    return
  end

  vim.api.nvim_buf_set_lines(buf, line - 1, line, false, { content })
end

local function get_buffer(path)
  if buffers[path] and vim.api.nvim_buf_is_valid(buffers[path]) then
    return buffers[path]
  end

  local is_new = not (vim.uv or vim.loop).fs_stat(path)
  local buf = vim.fn.bufadd(path)
  vim.fn.bufload(buf)

  if is_new then
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "# TODO", "" })
    vim.bo[buf].modified = false
  elseif vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] ~= "# TODO" then
    vim.api.nvim_buf_set_lines(buf, 0, 0, false, { "# TODO", "" })
  end

  vim.bo[buf].filetype = "markdown"
  vim.bo[buf].swapfile = false

  vim.api.nvim_create_autocmd({
    "TextChanged",
    "TextChangedI",
  }, {
    buffer = buf,
    callback = function()
      vim.schedule(function()
        save(buf)
      end)
    end,
  })

  vim.api.nvim_create_autocmd({
    "BufLeave",
    "VimLeavePre",
  }, {
    buffer = buf,
    callback = function()
      save(buf)
    end,
  })

  vim.keymap.set({ "n", "v", "i" }, "<C-a>", function()
    add_task(buf)
  end, {
    buffer = buf,
    desc = "Add TODO task",
  })

  vim.keymap.set({ "n", "v", "i" }, "<C-x>", function()
    toggle_task(buf)
  end, {
    buffer = buf,
    desc = "Toggle TODO task",
  })

  buffers[path] = buf

  return buf
end

function M.open()
  if todo_win and vim.api.nvim_win_is_valid(todo_win) then
    save(vim.api.nvim_win_get_buf(todo_win))
    vim.api.nvim_win_close(todo_win, true)
    todo_win = nil
    return
  end

  local path = get_todo_path()
  local buf = get_buffer(path)

  vim.cmd("botright 12split")

  todo_win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(todo_win, buf)
end

function M.setup()
  vim.keymap.set("n", "<C-t>", M.open, {
    desc = "Open project TODO",
  })
end

return M
