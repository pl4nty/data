-- Threat: !InfrastructureShared
-- Name: 32b367d50c01
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_current_process_startup_info()
if type(r0_0) == "table" and type(r0_0.command_line) == "string" then
  local r0_1 = r0_0.command_line
  if not (#r0_1 < 30) and not (#r0_1 > 2048) then
    local r0_2 = string.lower(r0_1)
    if string.find(r0_2, "/create", 1, true) then
      local r0_3 = string.match(r0_2, '/ru%s+"([^"]+)"') or string.match(r0_2, "/ru%s+(%S+)")
      if r0_3 ~= "system" and r0_3 ~= "nt authority\\system" then
        return mp.CLEAN
      end
      local r0_4, r0_5 = pcall(MpCommon.CommandLineToArgv, r0_1)
      if r0_4 and type(r0_5) == "table" and not (#r0_5 > 128) then
        local r0_6 = nil
        for r0_7, r0_8 in ipairs(r0_5) do
          if type(r0_8) ~= "string" then
            return mp.CLEAN
          end
          if string.lower(r0_8) == "/tr" then
            if r0_6 ~= nil then
              return mp.CLEAN
            end
            r0_6 = r0_5[r0_7 + 1]
          end
        end
        if type(r0_6) == "string" then
          local r0_9, r0_10 = pcall(MpCommon.CommandLineToArgv, r0_6)
          if r0_9 and type(r0_10) == "table" and type(r0_10[1]) == "string" then
            local r0_11 = string.lower(r0_10[1])
            local r0_12 = string.match(r0_11, "([^\\]+)$")
            if r0_12 == "cmd"
              or r0_12 == "cmd.exe"
              or r0_12 == "powershell"
              or r0_12 == "powershell.exe"
              or r0_12 == "pwsh"
              or r0_12 == "pwsh.exe" then
              local r0_13 = nil
              local r0_14 = #r0_10
              r0_14 = r0_14 > 16 and 16 or r0_14
              for r0_15 = 2, r0_14 do
                local r0_16 = r0_10[r0_15]
                if type(r0_16) == "string" then
                  r0_16 = string.lower(r0_16)
                  if string.match(r0_16, "%.exe$")
                    and (string.find(r0_16, "\\users\\public\\", 1, true)
                      or string.find(r0_16, "%public%", 1, true)
                      or string.find(r0_16, "\\music\\", 1, true)) then
                    r0_13 = r0_16
                    break
                  end
                end
              end
              if r0_13 == nil then
                return mp.CLEAN
              end
              bm.add_related_string("IISNemesTaskWrapper", r0_12, bm.RelatedStringBMReport)
              r0_11 = r0_13
            end
            if string.match(r0_11, "%.exe$") then
              if string.find(r0_11, "\\windows\\fonts\\", 1, true) then
                return mp.CLEAN
              end
              local r0_17 = string.find(r0_11, "\\users\\public\\", 1, true)
                or string.find(r0_11, "%public%", 1, true)
                or string.find(r0_11, "\\music\\", 1, true)
                or string.match(r0_11, "\\windows\\temp\\[^\\]+\\")
              if r0_17 then
                local r0_18 = string.match(r0_2, '/tn%s+"([^"]+)"')
                  or string.match(r0_2, "/tn%s+(%S+)")
                if r0_18 == "tvinstallrestore"
                  and string.find(r0_11, "\\temp\\teamviewer\\rollbacktemp\\teamviewer_.exe", 1,
                    true) then
                  return mp.CLEAN
                end
                local r0_19, r0_20, r0_21 = r0_0.ppid, nil, 1
                while r0_21 <= 4 and r0_19 ~= nil and r0_20 == nil do
                  local r0_22, r0_23 = pcall(mp.GetParentProcInfo, r0_19)
                  if r0_22 and type(r0_23) == "table" and type(r0_23.image_path) == "string" then
                    local r0_24 = string.lower(r0_23.image_path)
                    if string.sub(r0_24, -17) == "\\inetsrv\\w3wp.exe" then
                      r0_20 = "iis"
                    elseif r0_21 == 1
                      and (string.find(r0_24, "\\users\\public\\", 1, true)
                        or string.find(r0_24, "\\music\\", 1, true)) then
                      r0_20 = "dropfolder"
                    else
                      r0_19 = r0_23.ppid
                    end
                  else
                    r0_19 = nil
                  end
                  r0_21 = r0_21 + 1
                end
                if r0_20 == nil then
                  return mp.CLEAN
                end
                local r0_25 = string.match
                r0_25 = r0_25(r0_11, "([^\\]+%.exe)") or "?"
                bm.add_related_string("IISNemesTaskCreator", r0_20, bm.RelatedStringBMReport)
                bm.add_related_string("IISNemesTaskTargetLeaf", r0_25, bm.RelatedStringBMReport)
                TrackPidAndTechniqueBM("BM", "T1053.005", "IISNemesTaskPersist")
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
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
