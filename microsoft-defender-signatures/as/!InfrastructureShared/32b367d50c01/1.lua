-- Threat: !InfrastructureShared
-- Name: 32b367d50c01
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_current_process_startup_info()
if type(r0_0) == "table" and type(r0_0.command_line) == "string" then
  local function r0_1(p1_0)
    return string.match(p1_0, "\\users\\[^\\]+\\music\\") ~= nil
  end

  local r0_2 = r0_0.command_line
  if not (#r0_2 < 30) and not (#r0_2 > 2048) then
    local r0_3 = string.lower(r0_2)
    if string.find(r0_3, "/create", 1, true) then
      local r0_4 = string.match(r0_3, '/ru%s+"([^"]+)"') or string.match(r0_3, "/ru%s+(%S+)")
      if r0_4 ~= "system" and r0_4 ~= "nt authority\\system" then
        return mp.CLEAN
      end
      local r0_5, r0_6 = pcall(MpCommon.CommandLineToArgv, r0_2)
      if r0_5 and type(r0_6) == "table" and not (#r0_6 > 128) then
        local r0_7 = nil
        for r0_8, r0_9 in ipairs(r0_6) do
          if type(r0_9) ~= "string" then
            return mp.CLEAN
          end
          if string.lower(r0_9) == "/tr" then
            if r0_7 ~= nil then
              return mp.CLEAN
            end
            r0_7 = r0_6[r0_8 + 1]
          end
        end
        if type(r0_7) == "string" then
          local r0_10, r0_11 = pcall(MpCommon.CommandLineToArgv, r0_7)
          if r0_10 and type(r0_11) == "table" and type(r0_11[1]) == "string" then
            local r0_12 = string.lower(r0_11[1])
            local r0_13 = string.match(r0_12, "([^\\]+)$")
            if r0_13 == "cmd"
              or r0_13 == "cmd.exe"
              or r0_13 == "powershell"
              or r0_13 == "powershell.exe"
              or r0_13 == "pwsh"
              or r0_13 == "pwsh.exe" then
              local r0_14 = nil
              local r0_15 = #r0_11
              r0_15 = r0_15 > 16 and 16 or r0_15
              for r0_16 = 2, r0_15 do
                local r0_17 = r0_11[r0_16]
                if type(r0_17) == "string" then
                  r0_17 = string.lower(r0_17)
                  if string.match(r0_17, "%.exe$")
                    and (string.find(r0_17, "\\users\\public\\", 1, true)
                      or string.find(r0_17, "%public%", 1, true)
                      or r0_1(r0_17)) then
                    r0_14 = r0_17
                    break
                  end
                end
              end
              if r0_14 == nil then
                return mp.CLEAN
              end
              bm.add_related_string("IISNemesTaskWrapper", r0_13, bm.RelatedStringBMReport)
              r0_12 = r0_14
            end
            if string.match(r0_12, "%.exe$") then
              if string.find(r0_12, "\\windows\\fonts\\", 1, true) then
                return mp.CLEAN
              end
              local r0_18 = string.find(r0_12, "\\users\\public\\", 1, true)
                or string.find(r0_12, "%public%", 1, true)
                or r0_1(r0_12)
                or string.match(r0_12, "\\windows\\temp\\[^\\]+\\")
              if r0_18 then
                local r0_19 = string.match(r0_3, '/tn%s+"([^"]+)"')
                  or string.match(r0_3, "/tn%s+(%S+)")
                if r0_19 == "tvinstallrestore"
                  and string.find(r0_12, "\\temp\\teamviewer\\rollbacktemp\\teamviewer_.exe", 1,
                    true) then
                  return mp.CLEAN
                end
                if r0_19 == "tvinstallrestore" and string.find(r0_12, "\\teamviewer\\", 1, true) then
                  local r0_20, r0_21 = pcall(mp.GetParentProcInfo, r0_0.ppid)
                  local r0_22 = r0_20
                    and type(r0_21) == "table"
                    and type(r0_21.image_path) == "string"
                    and string.lower(r0_21.image_path)
                    or ""
                  if string.match(r0_22, "\\teamviewer\\update%.exe$")
                    or string.match(r0_22, "\\teamviewer\\update\\update%.exe$")
                    or string.match(r0_22, "\\teamviewer\\teamviewer_?%.exe$") then
                    return mp.CLEAN
                  end
                end
                local r0_23, r0_24, r0_25 = r0_0.ppid, nil, 1
                while r0_25 <= 4 and r0_23 ~= nil and r0_24 == nil do
                  local r0_26, r0_27 = pcall(mp.GetParentProcInfo, r0_23)
                  if r0_26 and type(r0_27) == "table" and type(r0_27.image_path) == "string" then
                    local r0_28 = string.lower(r0_27.image_path)
                    if string.sub(r0_28, -17) == "\\inetsrv\\w3wp.exe" then
                      r0_24 = "iis"
                    elseif r0_25 == 1
                      and (string.find(r0_28, "\\users\\public\\", 1, true) or r0_1(r0_28)) then
                      r0_24 = "dropfolder"
                    else
                      r0_23 = r0_27.ppid
                    end
                  else
                    r0_23 = nil
                  end
                  r0_25 = r0_25 + 1
                end
                if r0_24 == nil then
                  return mp.CLEAN
                end
                local r0_29 = string.match
                r0_29 = r0_29(r0_12, "([^\\]+%.exe)") or "?"
                bm.add_related_string("IISNemesTaskCreator", r0_24, bm.RelatedStringBMReport)
                bm.add_related_string("IISNemesTaskTargetLeaf", r0_29, bm.RelatedStringBMReport)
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
