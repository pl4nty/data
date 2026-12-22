-- Threat: !InfrastructureShared
-- Name: 25b3dedcf303
-- Type: 21

local l_0_0 = bm.get_imagepath()
if type(l_0_0) ~= "string" or l_0_0:lower():match("([^\\]+)$") ~= "ykman.exe" then
  return mp.CLEAN
end
local l_0_1 = versioning.GetOrgID()
if type(l_0_1) ~= "string" then
  return mp.CLEAN
end
l_0_1 = l_0_1:lower()
if l_0_1 ~= "26e8b179-9fbe-40fd-8f34-37cdee8c4766" and l_0_1 ~= "e6e2b814-cd64-4ac3-9e16-91753ff30617" and l_0_1 ~= "bcfa1838-fccc-4999-9d5b-5ec1ac1a4776" then
  return mp.CLEAN
end
if versioning.IsSampled(25000, false, false, false) ~= true then
  return mp.CLEAN
end
local l_0_2 = bm.get_connection_string()
if type(l_0_2) ~= "string" then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_2, "^DestIp=([^;]+);") or string.match(l_0_2, ";%s*DestIp=([^;]+);")
if type(l_0_3) ~= "string" or l_0_3 == "" then
  return mp.CLEAN
end
l_0_3 = string.lower(l_0_3)
l_0_3 = string.gsub(l_0_3, "^%[", "")
l_0_3 = string.gsub(l_0_3, "%]$", "")
if string.match(l_0_3, "^127%.") or string.match(l_0_3, "^::ffff:127%.") or l_0_3 == "::1" or l_0_3 == "0:0:0:0:0:0:0:1" or l_0_3 == "0.0.0.0" or l_0_3 == "::" then
  return mp.CLEAN
end
bm.add_related_string("YkmanProxyPort1080Evidence", "TCP destination port 1080; port heuristic, not SOCKS confirmation", bm.RelatedStringBMReport)
return mp.INFECTED
