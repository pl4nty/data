-- Threat: !InfrastructureShared
-- Name: 82b325f522f6
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = {
  sh = true,
  bash = true,
  dash = true,
  ash = true,
  zsh = true,
  ksh = true,
  busybox = true,
  curl = true,
  wget = true,
  base64 = true,
  cat = true,
  tee = true,
  cp = true,
  mv = true,
  dd = true
}
local l_0_1, l_0_2 = pcall(bm.get_imagepath)
if not l_0_1 or type(l_0_2) ~= "string" then
  return mp.CLEAN
end
local l_0_3 = string.match(string.lower(l_0_2), "([^/]+)$") or ""
if not l_0_0[l_0_3] then
  return mp.CLEAN
end
local l_0_4
for l_0_5, l_0_6 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false
}) do
  if l_0_6 and l_0_6.matched and l_0_6.utf8p1 then
    l_0_4 = l_0_6.utf8p1
    break
  end
end
if l_0_4 == nil then
  return mp.CLEAN
end
local l_0_7 = string.match(l_0_4, "^/dev/shm/artx%d+_") or string.match(l_0_4, "^/tmp/artx%d+_") or string.match(l_0_4, "^/dev/shm/p%d%d%d+_[%w_]+%.php$") or string.match(l_0_4, "^/tmp/i%d%d%d+/") or string.match(l_0_4, "^/dev/shm/i%d%d%d+/")
if not l_0_7 then
  return mp.CLEAN
end
local l_0_8
if string.match(l_0_4, "^/tmp/i%d%d%d+/") or string.match(l_0_4, "^/dev/shm/i%d%d%d+/") then
  local l_0_9 = {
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
  local l_0_10 = {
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
  local l_0_11 = false
  local l_0_12, l_0_13 = pcall(mp.GetParentProcInfo)
  local l_0_14 = 0
  while l_0_12 and type(l_0_13) == "table" and l_0_14 < 8 do
    local l_0_15 = string.lower(l_0_13.image_path or "")
    for l_0_16, l_0_17 in ipairs(l_0_10) do
      if string.find(l_0_15, l_0_17, 1, true) then
        return mp.CLEAN
      end
    end
    local l_0_18 = string.match(l_0_15, "([^/]+)$") or l_0_15
    l_0_18 = string.gsub(l_0_18, "[%d%.]+$", "")
    if l_0_9[l_0_18] then
      l_0_11 = true
      l_0_8 = l_0_13.ppid
      break
    end
    if l_0_13.ppid == nil then
      break
    end
    l_0_12, l_0_13 = pcall(mp.GetParentProcInfo, l_0_13.ppid)
    l_0_14 = l_0_14 + 1
  end
  if not l_0_11 then
    return mp.CLEAN
  end
end
if l_0_8 then
  TrackPidAndTechniqueBM(l_0_8, "AIToolkit", "ArtexScriptNameCreateShell")
end
TrackPidAndTechniqueBM("BM", "T1074.001", "ArtexShmTaskFileB")
add_parents()
return mp.INFECTED
