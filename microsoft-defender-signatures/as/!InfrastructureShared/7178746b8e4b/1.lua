-- Threat: !InfrastructureShared
-- Name: 7178746b8e4b
-- Type: 21

if peattributes.isexe == true and mp.getfilesize() > 2000000 and pesecs[8].Name == ".tls" and pesecs[8].Characteristics == 3221225536 then
  return mp.INFECTED
end
return mp.CLEAN
