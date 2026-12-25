-- Threat: !InfrastructureShared
-- Name: b27831872ec2
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
