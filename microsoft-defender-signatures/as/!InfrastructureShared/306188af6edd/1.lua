-- Threat: !InfrastructureShared
-- Name: 306188af6edd
-- Type: 21

if peattributes.isexe == true and peattributes.isdll == false then
  return mp.INFECTED
end
return mp.CLEAN
