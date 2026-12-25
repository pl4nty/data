-- Threat: !InfrastructureShared
-- Name: 1f5407f1de3b5
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
