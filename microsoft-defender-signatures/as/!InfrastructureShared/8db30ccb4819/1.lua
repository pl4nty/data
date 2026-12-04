-- Threat: !InfrastructureShared
-- Name: 8db30ccb4819
-- Type: 21

local l_0_0 = this_sigattrlog[5]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
if #l_0_1 < 32 then
  return mp.CLEAN
end
local l_0_2 = {}
for l_0_3, l_0_4, l_0_5 in string.gmatch(l_0_1, "()%f[%w]echo%s+[\"']?(%x+)[\"']?()") do
  local l_0_6 = l_0_1:sub(l_0_5, l_0_5)
  if #l_0_4 == 8 and l_0_6:match("[;&%s]") then
    local l_0_7 = l_0_4:sub(1, 4)
    l_0_2[l_0_7] = l_0_2[l_0_7] and l_0_2[l_0_7] ~= l_0_4 and "*" or l_0_4
  elseif #l_0_4 == 12 and not l_0_6:match("[%w_]") then
    local l_0_8 = l_0_2[l_0_4:sub(9)]
    local l_0_9 = l_0_3 - 1
    while 0 < l_0_9 and l_0_1:sub(l_0_9, l_0_9):match("%s") do
      l_0_9 = l_0_9 - 1
    end
    if l_0_8 and l_0_8 ~= l_0_4:sub(1, 8) and 0 < l_0_9 and l_0_1:sub(l_0_9, l_0_9):match("[;&]") then
      bm.add_related_string("ArtexHexFrame", "paired", bm.RelatedStringBMReport)
      return mp.INFECTED
    end
  end
end
return mp.CLEAN
