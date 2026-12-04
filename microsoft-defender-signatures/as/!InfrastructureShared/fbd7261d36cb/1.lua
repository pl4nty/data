-- Threat: !InfrastructureShared
-- Name: fbd7261d36cb
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 32 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
local l_0_3 = {}
for l_0_4, l_0_5 in string.gmatch(l_0_2, "()%f[%w]echo%s+[\"']?(%x%x%x%x%x%x%x%x)[\"']?[;&%s]") do
  local l_0_6 = string.sub(l_0_5, 1, 4)
  local l_0_7 = l_0_3[l_0_6]
  if l_0_7 == nil then
    l_0_7 = {}
    l_0_3[l_0_6] = l_0_7
  end
  l_0_7[#l_0_7 + 1] = {pos = l_0_4, hex = l_0_5}
end
for l_0_8, l_0_9, l_0_10 in string.gmatch(l_0_2, "()[;&]%s*echo%s+[\"']?(%x%x%x%x%x%x%x%x)(%x%x%x%x)%f[%W]") do
  local l_0_11 = l_0_3[l_0_10]
  if l_0_11 ~= nil then
    for l_0_12 = 1, #l_0_11 do
      local l_0_13 = l_0_11[l_0_12]
      if l_0_8 > l_0_13.pos and l_0_13.hex ~= l_0_9 then
        return mp.INFECTED
      end
    end
  end
end
return mp.CLEAN
