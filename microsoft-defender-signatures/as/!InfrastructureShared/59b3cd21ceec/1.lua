-- Threat: !InfrastructureShared
-- Name: 59b3cd21ceec
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0, r0_1, r0_2, r0_3
local r0_4 = ipairs
local r0_5 = { this_sigattrlog[1] or false, this_sigattrlog[2] or false }
r0_0, r0_1, r0_2 = r0_4(r0_5)
local r0_6 = nil
for r0_7, r0_8 in r0_0, r0_1, r0_2 do
  if r0_8 and r0_8.matched and r0_8.utf8p1 then
    r0_6 = r0_8.utf8p1
    break
  end
end
if r0_6 == nil then
  return mp.CLEAN
end
local r0_9 = string.match(r0_6, "^/dev/shm/artx%d+_")
r0_9 = r0_9
  or string.match(r0_6, "^/tmp/artx%d+_")
  or string.match(r0_6, "^/dev/shm/p%d%d%d+_[%w_]+%.php$")
  or string.match(r0_6, "^/tmp/i%d%d%d+/")
  or string.match(r0_6, "^/dev/shm/i%d%d%d+/")
if r0_9 then
  local r0_10 = {
    "/ccsinst/", "ccsuserlessclient", "ssm-agent-worker", "ssm-document-worker", "/copilot",
    "/claude", "/codex", "/cursor", "/opencode", "/aider"
  }
  local r0_11, r0_12 = pcall(mp.GetParentProcInfo)
  local r0_13 = 0
  while r0_11 and type(r0_12) == "table" and r0_13 < 8 do
    local r0_14 = string.lower
    local r0_15 = r0_12.image_path
    r0_14 = r0_14(r0_15 or "")
    for r0_16, r0_17 in ipairs(r0_10) do
      local r0_18 = string.find(r0_14, r0_17, 1, true)
      if r0_18 then
        return mp.CLEAN
      end
    end
    if r0_12.ppid == nil then
      break
    end
    local r0_19, r0_20 = pcall(mp.GetParentProcInfo, r0_12.ppid)
    r0_12 = r0_20
    r0_11 = r0_19
    r0_13 = r0_13 + 1
  end
  if string.match(r0_6, "^/tmp/i%d%d%d+/") or string.match(r0_6, "^/dev/shm/i%d%d%d+/") then
    local r0_21 = {
      java = true, ["php-fpm"] = true, php = true, ["php-cgi"] = true, postgres = true, httpd = true,
      apache2 = true, nginx = true, node = true, tomcat = true, mysqld = true,
      ["redis-server"] = true, gunicorn = true, uwsgi = true
    }
    local r0_22 = {
      "/copilot", "/claude", "/codex", "/.local/bin/gh", "/usr/bin/gh", "/cursor",
      "ccsuserlessclient", "/opencode", "/aider"
    }
    local r0_23, r0_24 = pcall(mp.GetParentProcInfo)
    local r0_25 = 0
    while true do
      if not r0_23 or type(r0_24) ~= "table" or not (r0_25 < 8) then
        r0_3 = false
        break
      end
      local r0_26 = string.lower
      local r0_27 = r0_24.image_path
      r0_26 = r0_26(r0_27 or "")
      for r0_28, r0_29 in ipairs(r0_22) do
        local r0_30 = string.find(r0_26, r0_29, 1, true)
        if r0_30 then
          return mp.CLEAN
        end
      end
      local r0_31 = string.match
      r0_31 = r0_31(r0_26, "([^/]+)$") or r0_26
      local r0_32 = string.gsub(r0_31, "[%d%.]+$", "")
      r0_32 = r0_21[r0_32]
      if r0_32 then
        r0_3 = true
        break
      end
      if r0_24.ppid == nil then
        r0_3 = false
        break
      end
      local r0_33, r0_34 = pcall(mp.GetParentProcInfo, r0_24.ppid)
      r0_24 = r0_34
      r0_23 = r0_33
      r0_25 = r0_25 + 1
    end
    if not r0_3 then
      return mp.CLEAN
    end
  end
  TrackPidAndTechniqueBM("BM", "T1074.001", "ArtexShmTaskFile")
  add_parents()
  return mp.INFECTED
end
return mp.CLEAN
