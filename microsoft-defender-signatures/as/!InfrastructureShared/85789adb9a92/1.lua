-- Threat: !InfrastructureShared
-- Name: 85789adb9a92
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
