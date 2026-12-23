-- Threat: !InfrastructureShared
-- Name: 43d755d7d2ca
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = mp.GetScannedPPID()
if type(r0_0) == "string" and r0_0 ~= "" then
  local r0_1 = mp.GetProcessCommandLine(r0_0)
  if type(r0_1) == "string" and r0_1 ~= "" and not (#r0_1 > 32768) then
    r0_1 = string.lower(r0_1)
    local r0_2 = "(?:^|[^a-z0-9_])(?:(?:__nemesiis_done__|nemesiisend9f3a|"
      .. "nemesiis_[a-z0-9]{5}_0[0-3]|nemesiis-cmd-(?:begin|end)-[a-f0-9]{8}|"
      .. "nemesiis-(?:end|cmd-begin|hit))(?:$|[^a-z0-9_])|nemesiis-(?:rce:[a-z0-9]{8}-|exec:))"
    local r0_3 = MpCommon.StringRegExpSearch(r0_2, r0_1)
    local r0_4 = string.find(r0_1, "\\kh_o", 1, true)
      and string.find(r0_1, "\\kh_e", 1, true)
      and string.find(r0_1, "%f[%w_]echo%s+kh%-end%s*>>")
    local r0_5 = string.find(r0_1, "nemguard-", 1, true)
      and string.find(r0_1, "frombase64string", 1, true)
      and string.find(r0_1, "io.memorystream", 1, true)
      and string.find(r0_1, "io.compression.gzipstream", 1, true)
      and (string.find(r0_1, "%[scriptblock%]%s*::%s*create%s*%(")
        or string.find(r0_1, "%f[%w_]iex%f[^%w_]")
        or string.find(r0_1, "%f[%w_]invoke%-expression%f[^%w_]"))
    if not r0_3 and not r0_4 and not r0_5 then
      return mp.CLEAN
    end
    if IsProcNameInParentProcessTree("cmdhstr", "\\w3wp.exe") then
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
