-- Threat: !InfrastructureShared
-- Name: 6fd70d28de07
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
