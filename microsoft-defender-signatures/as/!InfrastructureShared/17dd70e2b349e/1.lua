-- Threat: !InfrastructureShared
-- Name: 17dd70e2b349e
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = mp.hstr_full_log()
if type(r0_0) == "table" then
  local r0_1 = r0_0[1].matched or r0_0[2].matched
  local r0_2 = r0_0[3].matched or r0_0[4].matched
  local r0_3 = r0_0[5].matched
    or r0_0[6].matched
    or r0_0[7].matched
    or r0_0[8].matched
    or r0_0[9].matched
    or r0_0[10].matched
  local r0_4 = r0_3 and r0_0[11].matched
  local r0_5 = r0_0[12].matched and (r0_0[13].matched or r0_0[14].matched)
  if r0_1 and r0_2 and (r0_4 or r0_5) then
    local r0_6 = mp.GetScannedPPID()
    if type(r0_6) == "string" and r0_6 ~= "" then
      local r0_7 = mp.GetProcessCommandLine(r0_6)
      if type(r0_7) == "string" and r0_7 ~= "" and not (#r0_7 > 32768) then
        r0_7 = string.lower(r0_7)
        local r0_8 = string.find
        r0_8 = r0_8(r0_7, "%f[%w_]iex%f[^%w_]")
          or string.find(r0_7, "%f[%w_]invoke%-expression%f[^%w_]")
        local r0_9 = string.find(r0_7, "%f[%w_]irm%f[^%w_]")
          or string.find(r0_7, "%f[%w_]iwr%f[^%w_]")
          or string.find(r0_7, "%f[%w_]invoke%-restmethod%f[^%w_]")
          or string.find(r0_7, "%f[%w_]invoke%-webrequest%f[^%w_]")
          or string.find(r0_7, "%.downloadstring%s*%(")
          or string.find(r0_7, "%.getresponse%s*%(")
        if r0_8 and (r0_5 or r0_9) then
          if IsProcNameInParentProcessTree("cmdhstr", { "\\w3wp.exe", "/w3wp.exe" }, 2) then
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
