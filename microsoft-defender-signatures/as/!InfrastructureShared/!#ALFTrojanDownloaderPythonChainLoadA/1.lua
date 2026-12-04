-- Threat: !InfrastructureShared
-- Name: !#ALF:TrojanDownloader:Python/ChainLoad.A
-- Type: 13
-- MpAttributes: SCPT:Python/EtherHiding.2

if not mp.get_mpattribute("SCPT:Python/ChainLoad.DecodeInput") then
  return mp.CLEAN
end
if not mp.get_mpattribute("SCPT:Python/ChainLoad.TempJsWrite") then
  return mp.CLEAN
end
if not mp.get_mpattribute("SCPT:Python/ChainLoad.NodeFile") then
  return mp.CLEAN
end
return mp.INFECTED
