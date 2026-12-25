-- Threat: !InfrastructureShared
-- Name: 32b35852cbc0
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = this_sigattrlog[1]
if not l_0_0 or not l_0_0.matched then
  return mp.CLEAN
end
local l_0_1 = l_0_0.utf8p2 and safeJsonDeserialize(l_0_0.utf8p2)
if type(l_0_1) ~= "table" then
  return mp.CLEAN
end
local l_0_2 = {
  "WouldBlockFile",
  "Writer",
  "ServerAncestor",
  "SeedEvidence",
  "SeedScore",
  "Mode",
  "IISPathContext",
  "ContextScoreBonus",
  "CombinedScore"
}
for l_0_3, l_0_4 in ipairs({
  "WouldBlockFile",
  "Writer",
  "ServerAncestor",
  "SeedEvidence",
  "SeedScore",
  "Mode",
  "FilePath",
  "ContextScoreBonus",
  "CombinedScore"
}) do
  if type(l_0_1[l_0_4]) ~= "string" or l_0_1[l_0_4] == "" then
    return mp.CLEAN
  end
end
if l_0_1.IISPathContext ~= nil and type(l_0_1.IISPathContext) ~= "string" then
  return mp.CLEAN
end
for l_0_5, l_0_6 in ipairs(l_0_2) do
  if l_0_1[l_0_6] and l_0_1[l_0_6] ~= "" then
    bm.add_related_string(l_0_6, l_0_1[l_0_6], bm.RelatedStringBMReport)
  end
end
bm.add_related_file(l_0_1.FilePath)
return mp.INFECTED
