-- Open a file browser split beside the focused terminal, in its folder.
rex.action{
  name  = "file_browser",
  title = "Open File Browser",
  run   = function(ctx, args)
    -- Ask for the focused terminal's current folder
    local options
    local r = rex.exec.session({ "pwd" }, { block = ctx.block_id })
    if r and r.ok then
      options = { working_dir = (r.output:gsub("%s+$", "")) }
    end

    local _, err = rex.session.new_split{
      anchor_id = ctx.block_id,
      direction = "horizontal",
      side      = "after",
      focus     = true,
      layout    = rex.layout.block{
        flavor  = "com.superlogical.fs.browser",
        options = options,
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}

rex.bind("shift+cmd+e", "file_browser")
