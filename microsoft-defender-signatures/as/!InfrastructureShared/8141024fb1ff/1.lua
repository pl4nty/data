-- Threat: !InfrastructureShared
-- Name: 8141024fb1ff
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
nri.AddTelemetry(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH))
return mp.INFECTED
