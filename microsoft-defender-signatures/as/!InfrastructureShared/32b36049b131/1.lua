-- Threat: !InfrastructureShared
-- Name: 32b36049b131
-- Type: 21
-- Includes: BMLuaLib, AppomalyHelpers, LuaFuncHelper

if this_sigattrlog[1].matched and this_sigattrlog[1].utf8p2 then
  local l_0_0 = safeJsonDeserialize(this_sigattrlog[1].utf8p2)
  ReportAppomalyAIContext(type(l_0_0) == "table" and l_0_0.CommandlineScore or nil)
  bm.add_related_string("AdditionalInfo", this_sigattrlog[1].utf8p2, bm.RelatedStringBMReport)
end
add_parents()
return mp.INFECTED
