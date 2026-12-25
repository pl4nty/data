-- Threat: !InfrastructureShared
-- Name: !#Lua:IISMemLeak.Request
-- Type: 24
-- Includes: LuaFuncHelper
-- MpAttributes: MpIsExchangeAmsiScan | MpIsSharePointAmsiScan | MpIsSkypeAmsiScan

if mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) ~= mp.SCANREASON_AMSI then
  return mp.CLEAN
end
if not mp.get_mpattribute("MpIsExchangeAmsiScan") and not mp.get_mpattribute("MpIsSharePointAmsiScan") and not mp.get_mpattribute("MpIsSkypeAmsiScan") then
  return mp.CLEAN
end
for l_0_0, l_0_1 in ipairs(Infrastructure_IISAmsiRequestTargets()) do
  local l_0_2 = Infrastructure_IISQueryDetails(l_0_1)
  if l_0_2.base_trigger then
    mp.set_mpattribute("Lua:IISMemLeak.BaseTrigger")
  end
  if l_0_2.probe_only then
    mp.set_mpattribute("Lua:IISMemLeak.CookielessQueryProbe")
  end
  if l_0_2.variant and l_0_2.variant ~= "" then
    mp.set_mpattribute("Lua:IISMemLeak." .. l_0_2.variant)
  end
end
return mp.CLEAN
