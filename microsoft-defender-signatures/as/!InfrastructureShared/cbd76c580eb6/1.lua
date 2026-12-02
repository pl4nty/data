-- Threat: !InfrastructureShared
-- Name: cbd76c580eb6
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
