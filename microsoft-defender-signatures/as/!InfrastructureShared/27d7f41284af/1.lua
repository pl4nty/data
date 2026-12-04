-- Threat: !InfrastructureShared
-- Name: 27d7f41284af
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
