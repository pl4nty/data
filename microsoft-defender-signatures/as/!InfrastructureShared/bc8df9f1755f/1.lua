-- Threat: !InfrastructureShared
-- Name: bc8df9f1755f
-- Type: 21

local l_0_0 = mp.GetCertificateInfo()
if l_0_0 == nil or #l_0_0 < 1 then
  return mp.INFECTED
end
return mp.CLEAN
