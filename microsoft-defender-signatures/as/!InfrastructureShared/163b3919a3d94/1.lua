-- Threat: !InfrastructureShared
-- Name: 163b3919a3d94
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not l_0_0 or not l_0_0.matched then
  l_0_0 = this_sigattrlog[2]
end
if not (l_0_0 and l_0_0.matched) or type(l_0_0.utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = this_sigattrlog[3]
if not l_0_1 or not l_0_1.matched then
  return mp.CLEAN
end
local l_0_2 = this_sigattrlog[4]
local l_0_3 = this_sigattrlog[5]
local l_0_4 = this_sigattrlog[6]
if not (l_0_2 and l_0_2.matched and type(l_0_2.utf8p1) == "string" and l_0_3 and l_0_3.matched and type(l_0_3.utf8p2) == "string" and l_0_4 and l_0_4.matched) or type(l_0_4.utf8p1) ~= "string" then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_2.timestamp) ~= "number" or type(l_0_3.timestamp) ~= "number" or type(l_0_4.timestamp) ~= "number" then
  return mp.CLEAN
end
if not (l_0_0.timestamp > 0 and l_0_0.timestamp <= l_0_2.timestamp and l_0_2.timestamp <= l_0_3.timestamp and l_0_3.timestamp <= l_0_4.timestamp) or not (l_0_4.timestamp - l_0_0.timestamp <= 3000000000) then
  return mp.CLEAN
end
local l_0_5 = l_0_0.utf8p2
local l_0_6 = l_0_3.utf8p2
if 32768 < #l_0_5 or 32768 < #l_0_6 then
  return mp.CLEAN
end
l_0_5 = string.lower(l_0_5)
l_0_6 = string.lower(l_0_6)
local l_0_7 = {
  string.match(l_0_5, "%.downloadfile%s*%(%s*(['\"])(https?://[^'\"]+)%1%s*,%s*(['\"])([^'\"]+)%3%s*%)")
}
local l_0_8 = l_0_7[2]
local l_0_9 = l_0_7[4]
if not (l_0_8 and string.match(l_0_8, "^https?://[^/%s?#]+/[^%s]*$") and l_0_9) or not string.match(l_0_9, "^%a:\\programdata\\[%w_.%-]+%.bat$") then
  return mp.CLEAN
end
local l_0_10 = MpCommon.PathToWin32Path(l_0_2.utf8p1)
local l_0_11 = MpCommon.PathToWin32Path(l_0_4.utf8p1)
if type(l_0_10) ~= "string" or type(l_0_11) ~= "string" then
  return mp.CLEAN
end
if string.lower(l_0_10) ~= l_0_9 or string.lower(l_0_11) ~= l_0_9 then
  return mp.CLEAN
end
local l_0_12, l_0_13 = string.match(l_0_6, "^%s*\"([^\"]+)\"%s+(.+)$")
if not l_0_12 then
  l_0_12, l_0_13 = string.match(l_0_6, "^%s*(%S+)%s+(.+)$")
end
if not l_0_12 or not l_0_13 then
  return mp.CLEAN
end
if l_0_12 ~= "cmd" and l_0_12 ~= "cmd.exe" and not string.match(l_0_12, "\\cmd%.exe$") then
  return mp.CLEAN
end
for l_0_14 = 1, 3 do
  local l_0_15, l_0_16 = string.match(l_0_13, "^(/[dqs])%s+(.+)$")
  if not l_0_15 then
    break
  end
  l_0_13 = l_0_16
end
local l_0_17 = string.match(l_0_13, "^/c%s+(.+)$")
if not l_0_17 then
  return mp.CLEAN
end
l_0_17 = string.gsub(l_0_17, "%s+$", "")
if string.sub(l_0_17, 1, 1) == "\"" and string.sub(l_0_17, -1) == "\"" then
  l_0_17 = string.sub(l_0_17, 2, -2)
end
if l_0_17 ~= l_0_9 then
  return mp.CLEAN
end
bm.add_related_string("IisBatchChain", "LiteralDownload_Create_Launch_Delete_300s", bm.RelatedStringBMReport)
return mp.INFECTED
