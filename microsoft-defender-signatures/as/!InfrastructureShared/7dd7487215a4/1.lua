-- Threat: !InfrastructureShared
-- Name: 7dd7487215a4
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
