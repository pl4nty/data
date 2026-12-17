-- Threat: !InfrastructureShared
-- Name: a3d768f0c4b4
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = mp.GetScannedPPID()
if type(r0_0) == "string" and r0_0 ~= "" then
  local r0_1 = mp.GetProcessCommandLine(r0_0)
  if type(r0_1) == "string" and not (#r0_1 < 10) and not (#r0_1 > 2048) then
    local r0_2 = string.lower(r0_1)
    local r0_3 = string.match(r0_2, "nem%-download%-stager%-(%x+)%.exe")
    local r0_4 = r0_3 ~= nil and #r0_3 == 32
    local r0_5 = string.find(r0_2, "\\windows\\temp\\nem%d+\\")
      and (string.find(r0_2, "-worker", 1, true) or string.find(r0_2, "wscan.exe", 1, true))
    if r0_4 or r0_5 then
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
