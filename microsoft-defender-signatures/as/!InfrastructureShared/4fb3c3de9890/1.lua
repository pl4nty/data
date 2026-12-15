-- Threat: !InfrastructureShared
-- Name: 4fb3c3de9890
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
if this_sigattrlog[1] ~= nil and this_sigattrlog[1].matched then
  l_0_0 = this_sigattrlog[1].utf8p1
elseif this_sigattrlog[2] ~= nil and this_sigattrlog[2].matched then
  l_0_0 = this_sigattrlog[2].utf8p1
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
local l_0_2, l_0_3 = string.match(l_0_1, "^(.*)\\([^\\]+)$")
if l_0_2 == nil or l_0_3 == nil then
  return mp.CLEAN
end
local l_0_4 = string.gsub(l_0_3, "%.gz$", "")
if not string.match(l_0_4, "%.hiv$") and not string.match(l_0_4, "%.save$") then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_4, "(sam)%.%a+$") or string.match(l_0_4, "(system)%.%a+$") or string.match(l_0_4, "(security)%.%a+$") or string.match(l_0_4, "(sys)%.%a+$") or string.match(l_0_4, "(sec)%.%a+$") or string.match(l_0_4, "^(sam)%d%d%d%d+%.") or string.match(l_0_4, "^(sys)%d%d%d%d+%.") or string.match(l_0_4, "^(sec)%d%d%d%d+%.") or string.match(l_0_4, "^(system)%d%d%d%d+%.")
if l_0_5 == nil then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_2, "\\([^\\]+)$") or ""
local l_0_7 = string.match(l_0_4, "^_?i%d%d%d+_") or string.match(l_0_4, "^%a+_i%d%d%d+_") or string.match(l_0_4, "^%a+%d%d%d%d+%.") or string.match(l_0_4, "^artx_") or string.match(l_0_4, "^artex_") or string.match(l_0_4, "^artx%d+_") or string.match(l_0_4, "^zz%d%d%d+_") or string.match(l_0_6, "^_?i%d%d%d+$") or string.match(l_0_6, "^%a+_i%d%d%d+$") or string.match(l_0_6, "^zz%d%d%d+$") or string.match(l_0_6, "^a%d%d%d%d+$")
if not l_0_7 then
  return mp.CLEAN
end

local function l_0_8(l_1_0)
  if type(l_1_0) ~= "string" then
    return false
  end
  l_1_0 = string.lower(l_1_0)
  return string.match(l_1_0, "\\ir_agent%.exe$") ~= nil or string.match(l_1_0, "\\arcgispro%.exe$") ~= nil
end

if l_0_8(bm.get_imagepath()) then
  return mp.CLEAN
end
local l_0_9 = bm.get_current_process_startup_info()
local l_0_10 = type(l_0_9) == "table" and l_0_9.ppid or nil
for l_0_11 = 1, 2 do
  if l_0_10 == nil then
    break
  end
  local l_0_12, l_0_13 = pcall(mp.GetParentProcInfo, l_0_10)
  if not l_0_12 or type(l_0_13) ~= "table" then
    break
  end
  if l_0_8(l_0_13.image_path) then
    return mp.CLEAN
  end
  l_0_10 = l_0_13.ppid
end
bm.add_related_file(l_0_0)
bm.add_related_string("ArtexForkHive", l_0_5, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1003.002", "ArtexForkHiveDumpArtifact")
add_parents()
return mp.INFECTED
