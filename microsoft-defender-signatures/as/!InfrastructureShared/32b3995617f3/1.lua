-- Threat: !InfrastructureShared
-- Name: 32b3995617f3
-- Type: 21
-- Includes: AppomalyHelpers, LuaFuncHelper

if this_sigattrlog[1].matched and this_sigattrlog[1].utf8p2 then
  bm.add_related_string("Evidence", this_sigattrlog[1].utf8p2, bm.RelatedStringBMReport)
  local l_0_0 = safeJsonDeserialize(this_sigattrlog[1].utf8p2)
  ReportAppomalyAIContext(type(l_0_0) == "table" and l_0_0.Score or nil)
end
return mp.INFECTED
