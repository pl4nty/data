-- Threat: !InfrastructureShared
-- Name: 32b39906c4d2
-- Type: 21
-- Includes: WebContainment, LuaFuncHelper

local l_0_0 = this_sigattrlog[1]
if not l_0_0 or not l_0_0.matched then
  return mp.CLEAN
end
local l_0_1, l_0_2 = Infrastructure_ValidateWebCorrelation("PageDrop", l_0_0.utf8p2)
if not l_0_1 then
  return mp.CLEAN
end
local l_0_3 = l_0_2.Correlation
local l_0_4 = safeJsonSerialize(l_0_3, 200)
if type(l_0_4) ~= "string" or l_0_4 == "" then
  return mp.CLEAN
end
bm.add_related_string("AdditionalInfo", l_0_2.AdditionalInfo, bm.RelatedStringBMReport)
bm.add_related_string("Pattern", l_0_3.Pattern, bm.RelatedStringBMReport)
bm.add_related_string("WorkerProcessId", l_0_3.Worker.ProcessId, bm.RelatedStringBMReport)
bm.add_related_string("SeedQueue", l_0_3.Seed.Queue, bm.RelatedStringBMReport)
bm.add_related_string("CorrelationEvidence", l_0_4, bm.RelatedStringBMReport)
if l_0_3.Drop then
  bm.add_related_file(l_0_3.Drop.FilePath)
end
bm.trigger_sig("PFAppWebSeedPageDropContain", l_0_0.utf8p2)
return mp.INFECTED
