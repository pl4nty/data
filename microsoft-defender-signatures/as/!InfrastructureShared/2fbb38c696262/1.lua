-- Threat: !InfrastructureShared
-- Name: 2fbb38c696262
-- Type: 21

local l_0_0 = versioning.GetOrgID()
if l_0_0 == nil or l_0_0 == "" or l_0_0:lower() ~= "767a35f6-ae33-4609-8630-c7d7a86ed134" then
  return mp.CLEAN
end
bm.trigger_sig("BmTraverseTreeBlockMac", "Detected")
return mp.INFECTED
