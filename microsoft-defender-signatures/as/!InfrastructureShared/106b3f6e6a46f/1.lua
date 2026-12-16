-- Threat: !InfrastructureShared
-- Name: 106b3f6e6a46f
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[3]
if not l_0_0 or not l_0_0.matched then
  l_0_0 = this_sigattrlog[4]
end
local l_0_1 = this_sigattrlog[5]
local l_0_2 = this_sigattrlog[7]
if not (l_0_0 and l_0_0.matched and l_0_1 and l_0_1.matched and type(l_0_1.utf8p1) == "string" and l_0_2 and l_0_2.matched) or type(l_0_2.utf8p1) ~= "string" then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_1.timestamp) ~= "number" or type(l_0_2.timestamp) ~= "number" then
  return mp.CLEAN
end
if not (l_0_0.timestamp > 0 and l_0_1.timestamp > 0 and l_0_2.timestamp >= l_0_0.timestamp and l_0_2.timestamp >= l_0_1.timestamp and l_0_2.timestamp - l_0_0.timestamp <= 3000000000) or not (l_0_2.timestamp - l_0_1.timestamp <= 3000000000) then
  return mp.CLEAN
end
local l_0_3 = MpCommon.PathToWin32Path(l_0_1.utf8p1)
local l_0_4 = MpCommon.PathToWin32Path(l_0_2.utf8p1)
if type(l_0_3) ~= "string" or l_0_3 == "" or type(l_0_4) ~= "string" or l_0_4 == "" then
  return mp.CLEAN
end
if string.lower(l_0_3) ~= string.lower(l_0_4) then
  return mp.CLEAN
end
if mp.IsKnownFriendlyFile(l_0_4, true, false) then
  return mp.CLEAN
end
if not IsProcNameInParentProcessTree("BM", {"\\w3wp.exe"}, 2) then
  return mp.CLEAN
end
bm.add_related_string("IisStagedPayload", l_0_4, bm.RelatedStringBMReport)
return mp.INFECTED
