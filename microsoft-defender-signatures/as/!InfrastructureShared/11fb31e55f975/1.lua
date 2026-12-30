-- Threat: !InfrastructureShared
-- Name: 11fb31e55f975
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_current_process_startup_info()
if r0_0 ~= nil and r0_0.command_line ~= nil and r0_0.ppid ~= nil then
  local r0_1 = r0_0.command_line
  if not (#r0_1 < 12) and not (#r0_1 > 4096) then
    local r0_2 = string.match(r0_1, "^%s*[\"']?([^%s\"']+)")
    local r0_3 = r0_2 and string.match(r0_2, "([^/]+)$")
    local r0_4 = {
      sh = true, bash = true, dash = true, ash = true, ksh = true, ksh93 = true, zsh = true,
      ruby = true, perl = true, php = true
    }
    if r0_3 and (r0_4[r0_3] or string.match(r0_3, "^python%d*%.?%d*$")) then
      local r0_5 = { sh = true, py = true, php = true, rb = true, pl = true }
      local r0_6 = nil
      local r0_7, r0_8, r0_9 = string.gmatch(r0_1, "/[%w._/%-]+")
      for r0_10 in r0_7, r0_8, r0_9 do
        local r0_11, r0_12 = string.match(r0_10, "/([^/]+)%.([a-z]+)$")
        if r0_11 and r0_5[r0_12] then
          local r0_13 = r0_11 .. "."
          local r0_14 = string.match(r0_13, "^zz(%d+)_")
          local r0_15 = r0_14
            or string.match(r0_13, "^_?i(%d+)[_.]")
            or string.match(r0_13, "^%l+_+i(%d+)[_.]")
          if r0_15
            and #r0_15 >= 3
            and #r0_15 <= 7
            and not string.find(r0_10, "/../", 1, true)
            and (string.match(r0_10, "^/tmp/")
              or string.match(r0_10, "^/dev/shm/")
              or string.match(r0_10, "^/var/tmp/")
              or string.match(r0_10, "^/var/www/")
              or string.match(r0_10, "^/opt/")
              or string.match(r0_10, "^/srv/")
              or r0_14 and string.match(r0_10, "^/home/")) then
            r0_6 = r0_10
            break
          end
        end
      end
      if r0_6 == nil then
        return mp.CLEAN
      end
      local r0_16 = {
        "/java", "php-fpm", "/postgres", "/postmaster", "/httpd", "/apache2", "/nginx", "/node",
        "/tomcat", "jsvc", "/gunicorn", "/uwsgi", "/mysqld", "/redis-server"
      }
      local r0_17 = r0_0.ppid
      local r0_18, r0_19 = nil, nil
      for r0_20 = 1, 4 do
        local r0_21 = mp.GetParentProcInfo(r0_17)
        if r0_21 == nil or r0_21.image_path == nil then
          break
        end
        local r0_22 = string.lower(r0_21.image_path)
        local r0_23 = string.find(r0_22, "/.local/share/pi-node", 1, true)
        if r0_23
          or string.find(r0_22, "claude", 1, true)
          or string.find(r0_22, "cursor", 1, true)
          or string.find(r0_22, "/codex", 1, true) then
          return mp.CLEAN
        end
        for r0_24, r0_25 in ipairs(r0_16) do
          local r0_26 = string.find(r0_22, r0_25, 1, true)
          if r0_26 then
            r0_18 = r0_22
            r0_19 = r0_21.ppid
            break
          end
        end
        if r0_18 ~= nil or r0_21.ppid == nil then
          break
        end
        r0_17 = r0_21.ppid
      end
      if r0_18 == nil then
        return mp.CLEAN
      end
      if r0_19 then
        TrackPidAndTechniqueBM(r0_19, "AIToolkit", "ArtexScriptNameExec")
      end
      local r0_27, r0_28 = pcall(bm.get_imagepath)
      local r0_29 = r0_27
        and type(r0_28) == "string"
        and string.match(string.lower(r0_28), "([^/]+)$")
        or ""
      local r0_30 = {
        sh = true, bash = true, dash = true, ash = true, ksh = true, ksh93 = true, zsh = true,
        busybox = true, ruby = true, perl = true
      }
      if not r0_30[r0_29] and not string.match(r0_29, "^python%d*%.?%d*$") then
        return mp.CLEAN
      end
      if string.match(r0_18, "/node$") then
        return mp.CLEAN
      end
      local r0_31 = string.match(r0_1, "(%d+%.%d+%.%d+%.%d+)")
      if r0_31 ~= nil then
        bm.add_related_string("ArtexForkCmdIp", r0_31, bm.RelatedStringBMReport)
      end
      bm.add_related_string("ArtexForkTaskScript", r0_6, bm.RelatedStringBMReport)
      bm.add_related_string("ArtexForkServiceParent", r0_18, bm.RelatedStringBMReport)
      TrackPidAndTechniqueBM("BM", "T1059.004", "ArtexForkTaskScriptExec")
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
