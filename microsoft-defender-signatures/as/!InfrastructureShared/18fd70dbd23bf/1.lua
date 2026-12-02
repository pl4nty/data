-- Threat: !InfrastructureShared
-- Name: 18fd70dbd23bf
-- Type: 21

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
