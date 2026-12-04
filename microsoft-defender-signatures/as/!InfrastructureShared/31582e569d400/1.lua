-- Threat: !InfrastructureShared
-- Name: 31582e569d400
-- Type: 21
-- Includes: AgentDiscoveryCore

local l_0_0, l_0_1 = pcall(versioning.GetOrgID)
if not l_0_0 or type(l_0_1) ~= "string" then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
if l_0_1 ~= "1beec53c-4b52-4aec-a1b1-716d6da36984" and l_0_1 ~= "47d41a0c-188d-46d3-bbea-a93dbc0bfcaa" then
  return mp.CLEAN
end
local l_0_2, l_0_3 = pcall(MpCommon.QueryDynamicConfigBool, "MpDisableAgentCpeTagging")
if l_0_2 and l_0_3 == true then
  return mp.CLEAN
end
local l_0_4 = AgentDiscoveryRun("macos")
if l_0_4 == mp.INFECTED then
  return mp.INFECTED
end
return mp.CLEAN
