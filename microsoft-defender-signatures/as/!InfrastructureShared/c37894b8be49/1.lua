-- Threat: !InfrastructureShared
-- Name: c37894b8be49
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
