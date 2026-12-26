-- Threat: !InfrastructureShared
-- Name: e878833b0651
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
