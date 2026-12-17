-- Threat: !InfrastructureShared
-- Name: 8bd79e604672
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0, r0_1, r0_2
local r0_3 = mp.GetScannedPPID()
if type(r0_3) == "string" and r0_3 ~= "" then
  local r0_4 = mp.GetProcessCommandLine(r0_3)
  if type(r0_4) == "string" and not (#r0_4 < 20) and not (#r0_4 > 4096) then
    local r0_5 = string.lower(r0_4)
    if string.find(r0_5, "add-mppreference", 1, true) then
      local r0_6 = string.match(r0_5, "%-exclusionpath%s+'([^']+)'")
        or string.match(r0_5, '%-exclusionpath%s+"([^"]+)"')
        or string.match(r0_5, "%-exclusionpath%s+([^%s'\"]+)")
      local r0_7 = string.find(r0_5, "%-exclusionprocess%s+%S+")
      if r0_6 ~= nil then
        local r0_8 = r0_7
          or string.match(r0_6, "^%a:\\users\\public$")
          or string.match(r0_6, "^%a:\\users\\public\\")
          or r0_6 == "%public%"
        if r0_8 then
          r0_7 = r0_8
        else
          r0_7 = string.match(r0_6, "^%%public%%\\")
            or string.match(r0_6, "^%a:\\windows\\temp\\")
            or string.find(r0_6, "\\music\\", 1, true)
        end
      end
      if r0_7 then
        r0_0, r0_1, r0_2 = r0_3, 1, false
        while r0_1 <= 4 and r0_0 ~= nil and not r0_2 do
          local r0_9, r0_10 = pcall(mp.GetParentProcInfo, r0_0)
          if r0_9 and type(r0_10) == "table" and type(r0_10.image_path) == "string" then
            local r0_11 = string.lower(r0_10.image_path)
            local r0_12 = r0_1 <= 2
              and (string.find(r0_11, "\\users\\public\\", 1, true)
                or string.find(r0_11, "\\windows\\temp\\", 1, true)
                or string.find(r0_11, "\\music\\", 1, true))
            if string.sub(r0_11, -9) == "\\w3wp.exe" or r0_12 then
              r0_2 = true
            else
              r0_0 = r0_10.ppid
            end
          else
            r0_0 = nil
          end
          r0_1 = r0_1 + 1
        end
        if r0_2 then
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
