-- Threat: !InfrastructureShared
-- Name: 9fd79fc481d6
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
