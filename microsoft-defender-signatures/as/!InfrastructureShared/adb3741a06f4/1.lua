-- Threat: !InfrastructureShared
-- Name: adb3741a06f4
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = "AIPromptProbe.Hits.v2"
local l_0_1 = "AIPromptProbe.HitCooldown.v1"
local l_0_2
if this_sigattrlog[1].matched then
  l_0_2 = "SuspPromptA"
elseif this_sigattrlog[2].matched then
  l_0_2 = "SuspPromptB"
elseif this_sigattrlog[3].matched then
  l_0_2 = "SuspPromptC"
elseif this_sigattrlog[4].matched then
  l_0_2 = "MLSuspDetectA"
else
  return mp.CLEAN
end
if not AppendToRollingQueue(l_0_0, l_0_2, 1, 300, 3, 0) then
  return mp.CLEAN
end
local l_0_3 = GetRollingQueueKeys(l_0_0)
if not l_0_3 or #l_0_3 ~= 3 then
  return mp.CLEAN
end
if IsKeyInRollingQueue(l_0_1, "reported") then
  return mp.CLEAN
end
local l_0_4 = {
  SuspPromptA = 0,
  SuspPromptB = 0,
  SuspPromptC = 0,
  MLSuspDetectA = 0
}
for l_0_5, l_0_6 in ipairs(l_0_3) do
  if not l_0_4[l_0_6] then
    return mp.CLEAN
  end
  l_0_4[l_0_6] = l_0_4[l_0_6] + 1
end
if not AppendToRollingQueue(l_0_1, "reported", 1, 300, 1, 1) then
  return mp.CLEAN
end
if not IsKeyInRollingQueue(l_0_1, "reported") then
  return mp.CLEAN
end
local l_0_7 = string.format("HitCount=3;WindowSeconds=300;SuspPromptA=%d;SuspPromptB=%d;SuspPromptC=%d;MLSuspDetectA=%d", l_0_4.SuspPromptA, l_0_4.SuspPromptB, l_0_4.SuspPromptC, l_0_4.MLSuspDetectA)
bm.add_related_string("PromptProbeBurst", l_0_7, bm.RelatedStringBMReport)
return mp.INFECTED
