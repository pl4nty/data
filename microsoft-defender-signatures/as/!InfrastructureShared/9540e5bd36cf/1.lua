-- Threat: !InfrastructureShared
-- Name: 9540e5bd36cf
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
