-- Threat: !InfrastructureShared
-- Name: 32b3d3fa0cc0
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = this_sigattrlog[1]
if not l_0_0 or not l_0_0.matched then
  return mp.CLEAN
end
local l_0_1 = l_0_0.utf8p2 and safeJsonDeserialize(l_0_0.utf8p2)
if type(l_0_1) ~= "table" then
  bm.add_related_string("WebSpawnEvidenceError", "Invalid lowfi payload", bm.RelatedStringBMReport)
  return mp.CLEAN
end
local l_0_2 = {
  "WouldBlockProcess",
  "Creator",
  "CreatorProcessId",
  "ServerAncestor",
  "ServerProcessId",
  "SeedEvidence",
  "SeedScore",
  "Mode"
}
for l_0_3, l_0_4 in ipairs(l_0_2) do
  if type(l_0_1[l_0_4]) ~= "string" or l_0_1[l_0_4] == "" then
    bm.add_related_string("WebSpawnEvidenceError", "Invalid telemetry field: " .. l_0_4, bm.RelatedStringBMReport)
    return mp.CLEAN
  end
end
if l_0_1.ChildCommandLine ~= nil and type(l_0_1.ChildCommandLine) ~= "string" then
  bm.add_related_string("WebSpawnEvidenceError", "Invalid telemetry field: ChildCommandLine", bm.RelatedStringBMReport)
  return mp.CLEAN
end
for l_0_5, l_0_6 in ipairs(l_0_2) do
  bm.add_related_string(l_0_6, l_0_1[l_0_6], bm.RelatedStringBMReport)
end
if l_0_1.ChildCommandLine then
  bm.add_related_string("ChildCommandLine", l_0_1.ChildCommandLine, bm.RelatedStringBMReport)
end
return mp.INFECTED
