-- Threat: !InfrastructureShared
-- Name: c178fd17cd21
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
