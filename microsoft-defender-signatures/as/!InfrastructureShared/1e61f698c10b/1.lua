-- Threat: !InfrastructureShared
-- Name: 1e61f698c10b
-- Type: 21

if peattributes.isexe == true and peattributes.isdll == false then
  return mp.INFECTED
end
return mp.CLEAN
