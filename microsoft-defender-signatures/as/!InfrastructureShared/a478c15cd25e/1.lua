-- Threat: !InfrastructureShared
-- Name: a478c15cd25e
-- Type: 21

if mp.get_mpattribute("MpIsProcessImageScan") then
  return mp.CLEAN
end
if peattributes and peattributes.ismsil then
  return mp.INFECTED
end
return mp.CLEAN
