-- Threat: !InfrastructureShared
-- Name: 16db3b4928d8f
-- Type: 21

local l_0_0 = string.match(string.lower(bm.get_imagepath() or ""), "([^\\]+)$") or ""
if l_0_0 == "tcpbridge.exe" or l_0_0 == "html5service.exe" or l_0_0 == "brooklyngatewayservice.exe" then
  return mp.CLEAN
end
local l_0_1 = {
  this_sigattrlog[8].matched and this_sigattrlog[8].timestamp,
  this_sigattrlog[9].matched and this_sigattrlog[9].timestamp,
  this_sigattrlog[10].matched and this_sigattrlog[10].timestamp,
  this_sigattrlog[11].matched and this_sigattrlog[11].timestamp,
  this_sigattrlog[12].matched and this_sigattrlog[12].timestamp,
  this_sigattrlog[13].matched and this_sigattrlog[13].timestamp,
  this_sigattrlog[14].matched and this_sigattrlog[14].timestamp,
  this_sigattrlog[15].matched and this_sigattrlog[15].timestamp,
  this_sigattrlog[16].matched and this_sigattrlog[16].timestamp,
  this_sigattrlog[17].matched and this_sigattrlog[17].timestamp,
  this_sigattrlog[18].matched and this_sigattrlog[18].timestamp
}
local l_0_2
for l_0_3, l_0_4 in pairs(l_0_1) do
  if type(l_0_4) == "number" and (l_0_2 == nil or l_0_4 > l_0_2) then
    l_0_2 = l_0_4
  end
end
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_5 = {
  this_sigattrlog[1].matched and this_sigattrlog[1].timestamp,
  this_sigattrlog[2].matched and this_sigattrlog[2].timestamp,
  this_sigattrlog[3].matched and this_sigattrlog[3].timestamp,
  this_sigattrlog[4].matched and this_sigattrlog[4].timestamp,
  this_sigattrlog[5].matched and this_sigattrlog[5].timestamp,
  this_sigattrlog[6].matched and this_sigattrlog[6].timestamp,
  this_sigattrlog[7].matched and this_sigattrlog[7].timestamp
}
local l_0_6
for l_0_7, l_0_8 in pairs(l_0_5) do
  if type(l_0_8) == "number" and l_0_2 >= l_0_8 and (l_0_6 == nil or l_0_8 > l_0_6) then
    l_0_6 = l_0_8
  end
end
if l_0_6 == nil or 600000000 < l_0_2 - l_0_6 then
  return mp.CLEAN
end
bm.add_related_string("ArtexInfraTier", "T1-inbound-then-child", bm.RelatedStringBMReport)
return mp.INFECTED
