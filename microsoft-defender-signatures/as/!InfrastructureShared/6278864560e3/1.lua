-- Threat: !InfrastructureShared
-- Name: 6278864560e3
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true and mp.getfilesize() < 500000 then
  return mp.INFECTED
end
return mp.CLEAN
