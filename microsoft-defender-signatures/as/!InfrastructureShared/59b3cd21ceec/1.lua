-- Threat: !InfrastructureShared
-- Name: 59b3cd21ceec
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0, r0_1, r0_2 = ipairs({ this_sigattrlog[1] or false, this_sigattrlog[2] or false })
local r0_3 = nil
for r0_4, r0_5 in r0_0, r0_1, r0_2 do
  if r0_5 and r0_5.matched and r0_5.utf8p1 then
    r0_3 = r0_5.utf8p1
    break
  end
end
if r0_3 == nil then
  return mp.CLEAN
end
local r0_6 = string.match(r0_3, "^/dev/shm/artx%d+_")
r0_6 = r0_6
  or string.match(r0_3, "^/tmp/artx%d+_")
  or string.match(r0_3, "^/dev/shm/p%d%d%d+_[%w_]+%.php$")
  or string.match(r0_3, "^/tmp/i%d%d%d+/")
  or string.match(r0_3, "^/dev/shm/i%d%d%d+/")
if r0_6 then
  local r0_7 = {
    "/ccsinst/", "ccsuserlessclient", "ssm-agent-worker", "ssm-document-worker", "/copilot",
    "/claude", "/codex", "/cursor", "/opencode", "/aider"
  }
  local r0_8, r0_9 = pcall(mp.GetParentProcInfo)
  local r0_10 = 0
  while r0_8 and type(r0_9) == "table" and r0_10 < 8 do
    local r0_11 = string.lower
    local r0_12 = r0_9.image_path
    r0_11 = r0_11(r0_12 or "")
    for r0_13, r0_14 in ipairs(r0_7) do
      local r0_15 = string.find(r0_11, r0_14, 1, true)
      if r0_15 then
        return mp.CLEAN
      end
    end
    if r0_9.ppid == nil then
      break
    end
    local r0_16, r0_17 = pcall(mp.GetParentProcInfo, r0_9.ppid)
    r0_9 = r0_17
    r0_8 = r0_16
    r0_10 = r0_10 + 1
  end
  r0_7 = nil
  local r0_18 = string.match
  local r0_19
  if r0_18(r0_3, "^/tmp/i%d%d%d+/") or string.match(r0_3, "^/dev/shm/i%d%d%d+/") then
    local r0_20 = {
      java = true, ["php-fpm"] = true, php = true, ["php-cgi"] = true, postgres = true, httpd = true,
      apache2 = true, nginx = true, node = true, tomcat = true, mysqld = true,
      ["redis-server"] = true, gunicorn = true, uwsgi = true
    }
    local r0_21 = {
      "/copilot", "/claude", "/codex", "/.local/bin/gh", "/usr/bin/gh", "/cursor",
      "ccsuserlessclient", "/opencode", "/aider"
    }
    local r0_22 = false
    local r0_23, r0_24 = pcall(mp.GetParentProcInfo)
    local r0_25 = 0
    local r0_26
    while true do
      if not r0_23 or type(r0_24) ~= "table" or not (r0_25 < 8) then
        r0_26 = r0_7
        break
      end
      local r0_27 = string.lower
      local r0_28 = r0_24.image_path
      r0_27 = r0_27(r0_28 or "")
      for r0_29, r0_30 in ipairs(r0_21) do
        local r0_31 = string.find(r0_27, r0_30, 1, true)
        if r0_31 then
          return mp.CLEAN
        end
      end
      local r0_32 = string.match
      r0_32 = r0_32(r0_27, "([^/]+)$") or r0_27
      local r0_33 = string.gsub(r0_32, "[%d%.]+$", "")
      r0_33 = r0_20[r0_33]
      if r0_33 then
        r0_26, r0_22 = r0_24.ppid, true
        break
      end
      if r0_24.ppid == nil then
        r0_26 = r0_7
        break
      end
      local r0_34, r0_35 = pcall(mp.GetParentProcInfo, r0_24.ppid)
      r0_24 = r0_35
      r0_23 = r0_34
      r0_25 = r0_25 + 1
    end
    if not r0_22 then
      return mp.CLEAN
    end
    r0_19 = r0_26
  else
    r0_19 = r0_7
  end
  if r0_19 then
    TrackPidAndTechniqueBM(r0_19, "AIToolkit", "ArtexScriptNameCreate")
  end
  local r0_36 = {
    sh = true, bash = true, dash = true, ash = true, zsh = true, ksh = true, busybox = true,
    curl = true, wget = true, base64 = true, cat = true, tee = true, cp = true, mv = true, dd = true
  }
  local r0_37, r0_38 = pcall(bm.get_imagepath)
  local r0_39 = r0_37 and type(r0_38) == "string" and string.match(string.lower(r0_38), "([^/]+)$")
    or ""
  if r0_36[r0_39] then
    TrackPidAndTechniqueBM("BM", "T1074.001", "ArtexShmTaskFile")
    return mp.INFECTED
  end
  return mp.CLEAN
end
return mp.CLEAN
