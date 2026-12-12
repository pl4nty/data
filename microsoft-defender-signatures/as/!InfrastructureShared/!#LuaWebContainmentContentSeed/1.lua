-- Threat: !InfrastructureShared
-- Name: !#Lua:WebContainmentContentSeed
-- Type: 24
-- Includes: WebContainment
-- MpAttributes: RPF:TopLevelFile & CommonShellExt

local l_0_0 = {}
for l_0_1, l_0_2 in ipairs(mp.enum_mpattributesubstring("")) do
  if not l_0_2:lower():match("^detection:") and Infrastructure_IsAIAttackAttribute(l_0_2) then
    l_0_0[#l_0_0 + 1] = l_0_2
  end
end
if next(l_0_0) then
  Infrastructure_RecordWebContainmentSeed(l_0_0, mp.getfilename())
end
return mp.CLEAN
