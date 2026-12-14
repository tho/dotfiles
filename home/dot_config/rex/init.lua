require("projects.projects")
require("sort_sessions")

local ok, err = pcall(require, "local")
if not ok and not tostring(err):find("module 'local' not found", 1, true) then
  error(err, 0)
end
