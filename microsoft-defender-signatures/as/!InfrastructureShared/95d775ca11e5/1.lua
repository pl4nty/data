-- Threat: !InfrastructureShared
-- Name: 95d775ca11e5
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
