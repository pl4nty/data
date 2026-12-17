-- Threat: !InfrastructureShared
-- Name: 84b3cf2581f3
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_current_process_startup_info()
if type(r0_0) == "table" and type(r0_0.command_line) == "string" then
  local r0_1 = r0_0.command_line
  if not (#r0_1 < 20) and not (#r0_1 > 2048) then
    local r0_2 = string.lower(r0_1)
    local r0_3 = string.find(r0_2, "ftp://", 1, true)
    if not r0_3 and not string.find(r0_2, "http://", 1, true) then
      return mp.CLEAN
    end
    local r0_4 = string.find(r0_2, "\\users\\public\\", 1, true)
      or string.find(r0_2, "%public%\\", 1, true)
      or string.find(r0_2, "\\music\\", 1, true)
    if r0_4 then
      local r0_5, r0_6 = pcall(MpCommon.CommandLineToArgv, r0_1)
      if r0_5 and type(r0_6) == "table" and not (#r0_6 > 128) then
        local r0_7 = string.lower(bm.get_imagepath() or "")
        local r0_8 = nil
        if string.match(r0_7, "\\certutil%.exe$") or string.match(r0_7, "\\bitsadmin%.exe$") then
          r0_8 = r0_6[#r0_6]
        else
          for r0_9, r0_10 in ipairs(r0_6) do
            if type(r0_10) ~= "string" then
              return mp.CLEAN
            end
            local r0_11 = nil
            if r0_10 == "-o" or r0_10 == "--output" or string.match(r0_10, "^%-%a+o$") then
              r0_11 = r0_6[r0_9 + 1]
            elseif string.sub(r0_10, 1, 9) == "--output=" then
              r0_11 = string.sub(r0_10, 10)
            elseif string.sub(r0_10, 1, 2) == "-o" and #r0_10 > 2 then
              r0_11 = string.sub(r0_10, 3)
            end
            if r0_11 ~= nil then
              if r0_8 ~= nil then
                return mp.CLEAN
              end
              r0_8 = r0_11
            end
          end
        end
        if type(r0_8) == "string" then
          r0_8 = string.lower(r0_8)
          if string.match(r0_8, "%.exe$") then
            if not string.match(r0_8, "^%a:\\users\\public\\")
              and not string.match(r0_8, "^%%public%%\\")
              and not string.find(r0_8, "\\music\\", 1, true) then
              return mp.CLEAN
            end
            local r0_12, r0_13, r0_14 = r0_0.ppid, nil, 1
            while r0_14 <= 4 and r0_12 ~= nil and r0_13 == nil do
              local r0_15, r0_16 = pcall(mp.GetParentProcInfo, r0_12)
              if r0_15 and type(r0_16) == "table" and type(r0_16.image_path) == "string" then
                local r0_17 = string.lower(r0_16.image_path)
                if string.sub(r0_17, -17) == "\\inetsrv\\w3wp.exe" then
                  r0_13 = "iis"
                elseif string.sub(r0_17, -21) == "\\system32\\svchost.exe" then
                  local r0_18, r0_19 = pcall(mp.GetProcessCommandLine, r0_16.ppid)
                  if r0_18
                    and type(r0_19) == "string"
                    and string.find(string.lower(r0_19), "schedule", 1, true) then
                    r0_13 = "task"
                  else
                    r0_12 = nil
                  end
                else
                  r0_12 = r0_16.ppid
                end
              else
                r0_12 = nil
              end
              r0_14 = r0_14 + 1
            end
            if r0_13 == nil then
              return mp.CLEAN
            end
            local r0_20 = string.match
            r0_20 = r0_20(r0_2, "ftp://([^/%s\"']+)") or string.match(r0_2, "http://([^/%s\"']+)")
            local r0_21 = r0_20 and string.match(r0_20, "([^@]+)$") or nil
            local r0_22 = r0_21 and string.match(r0_21, "^([%w%.%-]+):?%d*$") or nil
            local r0_23 = r0_22 and string.match(r0_22, "^(%d+%.%d+%.%d+%.%d+)$") or nil
            bm.add_related_string("IISNemesStagerLineage", r0_13, bm.RelatedStringBMReport)
            bm.add_related_string("IISNemesStagerScheme", r0_3 and "ftp" or "http",
              bm.RelatedStringBMReport)
            if r0_22 ~= nil then
              bm.add_related_string("IISNemesStagerHost", r0_22, bm.RelatedStringBMReport)
            end
            if r0_23 ~= nil then
              bm.add_related_string("IISNemesStagerIp", r0_23, bm.RelatedStringBMReport)
            end
            TrackPidAndTechniqueBM("BM", "T1105", "IISNemesFtpStager")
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
