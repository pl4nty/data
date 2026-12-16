-- Threat: !InfrastructureShared
-- Name: 59b3cd21ceec
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 then
    l_0_0 = l_0_2.utf8p1
    break
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_0, "^/dev/shm/artx%d+_") or string.match(l_0_0, "^/tmp/artx%d+_") or string.match(l_0_0, "^/dev/shm/p%d%d%d+_[%w_]+%.php$") or string.match(l_0_0, "^/tmp/i%d%d%d+/") or string.match(l_0_0, "^/dev/shm/i%d%d%d+/")
if not l_0_3 then
  return mp.CLEAN
end
if string.match(l_0_0, "^/tmp/i%d%d%d+/") or string.match(l_0_0, "^/dev/shm/i%d%d%d+/") then
  local l_0_4 = {
    java = true,
    ["php-fpm"] = true,
    php = true,
    ["php-cgi"] = true,
    postgres = true,
    httpd = true,
    apache2 = true,
    nginx = true,
    node = true,
    tomcat = true,
    mysqld = true,
    ["redis-server"] = true,
    gunicorn = true,
    uwsgi = true
  }
  local l_0_5 = {
    "/copilot",
    "/claude",
    "/codex",
    "/.local/bin/gh",
    "/usr/bin/gh",
    "/cursor",
    "ccsuserlessclient",
    "/opencode",
    "/aider"
  }
  local l_0_6 = false
  local l_0_7, l_0_8 = pcall(mp.GetParentProcInfo)
  local l_0_9 = 0
  while l_0_7 and type(l_0_8) == "table" and l_0_9 < 8 do
    local l_0_10 = string.lower(l_0_8.image_path or "")
    for l_0_11, l_0_12 in ipairs(l_0_5) do
      if string.find(l_0_10, l_0_12, 1, true) then
        return mp.CLEAN
      end
    end
    local l_0_13 = string.match(l_0_10, "([^/]+)$") or l_0_10
    l_0_13 = string.gsub(l_0_13, "[%d%.]+$", "")
    if l_0_4[l_0_13] then
      l_0_6 = true
      break
    end
    if l_0_8.ppid == nil then
      break
    end
    l_0_7, l_0_8 = pcall(mp.GetParentProcInfo, l_0_8.ppid)
    l_0_9 = l_0_9 + 1
  end
  if not l_0_6 then
    return mp.CLEAN
  end
end
TrackPidAndTechniqueBM("BM", "T1074.001", "ArtexShmTaskFile")
add_parents()
return mp.INFECTED
