-- Threat: !InfrastructureShared
-- Name: 11fb31e55f975
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if l_0_0 == nil or l_0_0.command_line == nil or l_0_0.ppid == nil then
  return mp.CLEAN
end
local l_0_1 = l_0_0.command_line
if #l_0_1 < 12 or 4096 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "^%s*[\"']?([^%s\"']+)")
local l_0_3 = l_0_2 and string.match(l_0_2, "([^/]+)$")
local l_0_4 = {
  sh = true,
  bash = true,
  dash = true,
  ash = true,
  ksh = true,
  ksh93 = true,
  zsh = true,
  ruby = true,
  perl = true,
  php = true
}
if not l_0_3 or not l_0_4[l_0_3] and not string.match(l_0_3, "^python%d*%.?%d*$") then
  return mp.CLEAN
end
local l_0_5 = {
  sh = true,
  py = true,
  php = true,
  rb = true,
  pl = true
}
local l_0_6
for l_0_7 in string.gmatch(l_0_1, "/[%w._/%-]+") do
  local l_0_8, l_0_9 = string.match(l_0_7, "/([^/]+)%.([a-z]+)$")
  if l_0_8 and l_0_5[l_0_9] then
    local l_0_10 = l_0_8 .. "."
    local l_0_11 = string.match(l_0_10, "^zz(%d+)_")
    local l_0_12 = l_0_11 or string.match(l_0_10, "^_?i(%d+)[_.]") or string.match(l_0_10, "^%l+_+i(%d+)[_.]")
    if l_0_12 and 3 <= #l_0_12 and #l_0_12 <= 7 and not string.find(l_0_7, "/../", 1, true) and (string.match(l_0_7, "^/tmp/") or string.match(l_0_7, "^/dev/shm/") or string.match(l_0_7, "^/var/tmp/") or string.match(l_0_7, "^/var/www/") or string.match(l_0_7, "^/opt/") or string.match(l_0_7, "^/srv/") or l_0_11 and string.match(l_0_7, "^/home/")) then
      l_0_6 = l_0_7
      break
    end
  end
end
if l_0_6 == nil then
  return mp.CLEAN
end
local l_0_13 = {
  "/java",
  "php-fpm",
  "/postgres",
  "/postmaster",
  "/httpd",
  "/apache2",
  "/nginx",
  "/node",
  "/tomcat",
  "jsvc",
  "/gunicorn",
  "/uwsgi",
  "/mysqld",
  "/redis-server"
}
local l_0_14 = l_0_0.ppid
local l_0_15, l_0_16
for l_0_17 = 1, 4 do
  local l_0_18 = mp.GetParentProcInfo(l_0_14)
  if l_0_18 == nil or l_0_18.image_path == nil then
    break
  end
  local l_0_19 = string.lower(l_0_18.image_path)
  if string.find(l_0_19, "/.local/share/pi-node", 1, true) or string.find(l_0_19, "claude", 1, true) or string.find(l_0_19, "cursor", 1, true) or string.find(l_0_19, "/codex", 1, true) then
    return mp.CLEAN
  end
  for l_0_20, l_0_21 in ipairs(l_0_13) do
    if string.find(l_0_19, l_0_21, 1, true) then
      l_0_15 = l_0_19
      l_0_16 = l_0_18.ppid
      break
    end
  end
  if l_0_15 ~= nil or l_0_18.ppid == nil then
    break
  end
  l_0_14 = l_0_18.ppid
end
if l_0_15 == nil then
  return mp.CLEAN
end
if l_0_16 then
  TrackPidAndTechniqueBM(l_0_16, "AIToolkit", "ArtexScriptNameExec")
end
local l_0_22 = string.match(l_0_1, "(%d+%.%d+%.%d+%.%d+)")
if l_0_22 ~= nil then
  bm.add_related_string("ArtexForkCmdIp", l_0_22, bm.RelatedStringBMReport)
end
bm.add_related_string("ArtexForkTaskScript", l_0_6, bm.RelatedStringBMReport)
bm.add_related_string("ArtexForkServiceParent", l_0_15, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1059.004", "ArtexForkTaskScriptExec")
add_parents()
return mp.INFECTED
