-- Threat: !InfrastructureShared
-- Name: 5f2b37cddf451
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_imagepath()
if r0_0 ~= nil and r0_0 ~= "" then
  local r0_1 = string.lower(r0_0)
  if string.sub(r0_1, -4) == ".exe" then
    local r0_2 = string.match(r0_1, "\\([^\\]+)$")
    if r0_2 == nil then
      return mp.CLEAN
    end
    local r0_3 = string.match(r0_2, "^i%d%d%d+[%w_%-]*%.exe$")
      or string.match(r0_2, "^%a+_i%d%d%d+[%w_%-]*%.exe$")
      or string.match(r0_2, "^pm_%d%d%d%d+_[%w_]+%.exe$")
      or string.match(r0_2, "^a%d%d%d%d%d?%d?%.exe$")
    if r0_3 then
      if not string.match(r0_2, "^i[3456]86[%-_]") and not string.match(r0_2, "^i%d+%-o%d") then
        local r0_4 = string.find(r0_1, "\\windows\\temp\\", 1, true)
          or string.find(r0_1, "\\appdata\\local\\temp\\", 1, true)
          or string.find(r0_1, "\\programdata\\", 1, true)
          or string.find(r0_1, "\\users\\public\\", 1, true)
          or string.find(r0_1, "\\inetpub\\", 1, true)
          or string.find(r0_1, "\\wwwroot\\", 1, true)
          or string.find(r0_1, "\\wp-content\\", 1, true)
          or string.find(r0_1, "\\uploads\\", 1, true)
          or string.find(r0_1, "\\webapps\\", 1, true)
          or string.find(r0_1, "\\htdocs\\", 1, true)
        if r0_4 then
          local r0_5 = bm.get_current_process_startup_info()
          local r0_6 = r0_5 == nil and "" or r0_5.command_line or ""
          local r0_7, r0_8 = string.match(r0_1, "\\modules\\([^\\]+)\\([^\\]+)%.exe$")
          local r0_9 = string.lower(r0_6)
          if r0_7 ~= nil
            and r0_7 == r0_8
            and string.find(r0_9, "--input ", 1, true)
            and string.find(r0_9, "--output ", 1, true) then
            return mp.CLEAN
          end
          local r0_10 = string.match(r0_6, "(%d+%.%d+%.%d+%.%d+)")
          if r0_10 ~= nil then
            bm.add_related_string("ArtexForkCmdIp", r0_10, bm.RelatedStringBMReport)
          end
          bm.add_threat_file(r0_0)
          bm.add_related_file(r0_0)
          bm.add_related_string("ArtexForkTaskImage", r0_2, bm.RelatedStringBMReport)
          TrackPidAndTechniqueBM("BM", "T1059", "ArtexForkTaskExeLaunch")
          add_parents()
          return mp.INFECTED
        end
        return mp.CLEAN
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
