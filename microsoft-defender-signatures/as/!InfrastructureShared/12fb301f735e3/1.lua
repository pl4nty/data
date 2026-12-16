-- Threat: !InfrastructureShared
-- Name: 12fb301f735e3
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not l_0_0 or not l_0_0.matched then
  l_0_0 = this_sigattrlog[2]
end
if not l_0_0 or not l_0_0.matched then
  return mp.CLEAN
end
local l_0_1 = this_sigattrlog[3]
if not l_0_1 or not l_0_1.matched then
  return mp.CLEAN
end
local l_0_2 = this_sigattrlog[7]
if not l_0_2 or not l_0_2.matched then
  l_0_2 = this_sigattrlog[8]
end
if not l_0_2 or not l_0_2.matched then
  return mp.CLEAN
end
local l_0_3 = this_sigattrlog[4]
local l_0_4 = this_sigattrlog[5]
local l_0_5 = this_sigattrlog[6]
if not (l_0_3 and l_0_3.matched and type(l_0_3.utf8p1) == "string" and l_0_4 and l_0_4.matched and type(l_0_4.utf8p2) == "string" and l_0_5 and l_0_5.matched) or type(l_0_5.utf8p1) ~= "string" then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_2.timestamp) ~= "number" or type(l_0_3.timestamp) ~= "number" or type(l_0_4.timestamp) ~= "number" or type(l_0_5.timestamp) ~= "number" then
  return mp.CLEAN
end
if not (l_0_0.timestamp > 0 and l_0_0.timestamp <= l_0_3.timestamp and l_0_0.timestamp <= l_0_2.timestamp and l_0_2.timestamp <= l_0_4.timestamp and l_0_3.timestamp <= l_0_4.timestamp and l_0_4.timestamp <= l_0_5.timestamp) or not (l_0_5.timestamp - l_0_0.timestamp <= 3000000000) then
  return mp.CLEAN
end
local l_0_6 = l_0_4.utf8p2
if 32768 < #l_0_6 then
  return mp.CLEAN
end
l_0_6 = string.lower(l_0_6)
local l_0_7 = MpCommon.PathToWin32Path(l_0_3.utf8p1)
local l_0_8 = MpCommon.PathToWin32Path(l_0_5.utf8p1)
if type(l_0_7) ~= "string" or type(l_0_8) ~= "string" then
  return mp.CLEAN
end
local l_0_9 = string.lower(l_0_7)
if not (string.match(l_0_9, "%.bat$") or string.match(l_0_9, "%.cmd$")) or string.lower(l_0_8) ~= l_0_9 then
  return mp.CLEAN
end
local l_0_10, l_0_11 = string.match(l_0_6, "^%s*\"([^\"]+)\"%s+(.+)$")
if not l_0_10 then
  l_0_10, l_0_11 = string.match(l_0_6, "^%s*(%S+)%s+(.+)$")
end
if not l_0_10 or not l_0_11 then
  return mp.CLEAN
end
if l_0_10 ~= "cmd" and l_0_10 ~= "cmd.exe" and not string.match(l_0_10, "\\cmd%.exe$") then
  return mp.CLEAN
end
for l_0_12 = 1, 3 do
  local l_0_13, l_0_14 = string.match(l_0_11, "^(/[dqs])%s+(.+)$")
  if not l_0_13 then
    break
  end
  l_0_11 = l_0_14
end
local l_0_15 = string.match(l_0_11, "^/c%s+(.+)$")
if not l_0_15 then
  return mp.CLEAN
end
l_0_15 = string.gsub(l_0_15, "%s+$", "")
for l_0_16 = 1, 2 do
  if string.sub(l_0_15, 1, 1) ~= "\"" or string.sub(l_0_15, -1) ~= "\"" then
    break
  end
  l_0_15 = string.sub(l_0_15, 2, -2)
end
if l_0_15 ~= l_0_9 then
  return mp.CLEAN
end
bm.add_related_string("IisBatchChain", "Network_Create_Launch_Delete_300s", bm.RelatedStringBMReport)
return mp.INFECTED
