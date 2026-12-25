-- Threat: !InfrastructureShared
-- Name: dbb351959398
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[3]
local l_0_1 = this_sigattrlog[4]
if not (l_0_0 and l_0_0.matched and type(l_0_0.utf8p1) == "string" and l_0_1 and l_0_1.matched) or type(l_0_1.utf8p2) ~= "string" then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_1.timestamp) ~= "number" then
  return mp.CLEAN
end
if l_0_0.timestamp <= 0 or l_0_1.timestamp < l_0_0.timestamp or l_0_1.timestamp - l_0_0.timestamp > 3000000000 or #l_0_1.utf8p2 > 32768 then
  return mp.CLEAN
end
local l_0_2, l_0_3 = pcall(MpCommon.CommandLineToArgv, l_0_1.utf8p2)
if not l_0_2 or type(l_0_3) ~= "table" or #l_0_3 < 2 or 128 < #l_0_3 then
  return mp.CLEAN
end
local l_0_4 = false
local l_0_5, l_0_6
for l_0_7 = 2, #l_0_3 do
  if type(l_0_3[l_0_7]) ~= "string" then
    return mp.CLEAN
  end
  local l_0_8 = string.lower(l_0_3[l_0_7])
  if l_0_8 == "/create" then
    l_0_4 = true
  elseif l_0_8 == "/tr" then
    if l_0_5 ~= nil or type(l_0_3[l_0_7 + 1]) ~= "string" then
      return mp.CLEAN
    end
    l_0_5 = l_0_3[l_0_7 + 1]
  elseif l_0_8 == "/ru" then
    if l_0_6 ~= nil or type(l_0_3[l_0_7 + 1]) ~= "string" then
      return mp.CLEAN
    end
    l_0_6 = string.lower(l_0_3[l_0_7 + 1])
  end
end
if not (l_0_4 and l_0_5) or l_0_6 ~= "system" and l_0_6 ~= "nt authority\\system" then
  return mp.CLEAN
end
local l_0_9, l_0_10 = pcall(MpCommon.CommandLineToArgv, l_0_5)
if not l_0_9 or type(l_0_10) ~= "table" or type(l_0_10[1]) ~= "string" then
  return mp.CLEAN
end
local l_0_11 = MpCommon.PathToWin32Path(l_0_0.utf8p1)
local l_0_12 = MpCommon.PathToWin32Path(l_0_10[1])
if type(l_0_11) ~= "string" or type(l_0_12) ~= "string" then
  return mp.CLEAN
end
l_0_11, l_0_12 = string.lower(l_0_11), string.lower(l_0_12)
if not string.match(l_0_11, "^%a:\\windows\\system\\[^\\]+%.exe$") or l_0_11 ~= l_0_12 then
  return mp.CLEAN
end
bm.add_related_string("IisBrokeredStage", "SamePath_Create_SYSTEM_Task_300s", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1053.005", "IisBrokeredTaskStage")
return mp.INFECTED
