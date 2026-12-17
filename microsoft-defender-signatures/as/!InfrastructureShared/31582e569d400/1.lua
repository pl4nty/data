-- Threat: !InfrastructureShared
-- Name: 31582e569d400
-- Type: 21
-- Includes: AgentDiscoveryCore

local l_0_0, l_0_1 = pcall(versioning.GetOrgID)
if not l_0_0 or type(l_0_1) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = {
  ["1beec53c-4b52-4aec-a1b1-716d6da36984"] = true,
  ["47d41a0c-188d-46d3-bbea-a93dbc0bfcaa"] = true,
  ["eefd8807-4cf6-48da-afa5-df36e65cfe80"] = true
}
if not l_0_2[string.lower(l_0_1)] then
  return mp.CLEAN
end
local l_0_3, l_0_4 = pcall(MpCommon.QueryDynamicConfigBool, "MpDisableAgentCpeTagging")
if l_0_3 and l_0_4 == true then
  return mp.CLEAN
end
local l_0_5 = AgentDiscoveryRun("macos")
if l_0_5 == mp.INFECTED then
  return mp.INFECTED
end
return mp.CLEAN
