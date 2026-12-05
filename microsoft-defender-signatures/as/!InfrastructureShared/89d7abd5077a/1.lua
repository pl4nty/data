-- Threat: !InfrastructureShared
-- Name: 89d7abd5077a
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
