require("projects.projects")
require("sort_sessions")
require("file_browser")

local ok, err = pcall(require, "local")
if not ok and not tostring(err):find("module '?local'? not found") then
  error(err, 0)
end
