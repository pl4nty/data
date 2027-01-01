-- Threat: !InfrastructureShared
-- Name: 176187e0e66b
-- Type: 21

if peattributes.isexe and mp.getfilesize() < 1200000 and epcode[1] == 159 and epcode[2] == 156 and epcode[3] == 138 and epcode[4] == 153 then
  return mp.INFECTED
end
return mp.CLEAN
