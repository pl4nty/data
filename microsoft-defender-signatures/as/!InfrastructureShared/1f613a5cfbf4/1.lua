-- Threat: !InfrastructureShared
-- Name: 1f613a5cfbf4
-- Type: 21

if peattributes.isexe and epcode[1] == 183 and epcode[2] == 183 and epcode[3] == 183 and epcode[4] == 183 then
  return mp.INFECTED
end
return mp.CLEAN
