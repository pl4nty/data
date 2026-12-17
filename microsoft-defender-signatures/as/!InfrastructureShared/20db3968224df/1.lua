-- Threat: !InfrastructureShared
-- Name: 20db3968224df
-- Type: 21

local l_0_0 = this_sigattrlog[11]
local l_0_1 = this_sigattrlog[13]

local function l_0_2(l_1_0)
  return l_1_0 ~= nil and l_1_0.matched == true and type(l_1_0.utf8p1) == "string" and l_1_0.utf8p1 ~= "" and type(l_1_0.timestamp) == "number"
end

if not (l_0_2(l_0_0) and l_0_2(l_0_1)) or type(l_0_1.utf8p2) ~= "string" then
  return mp.CLEAN
end

local function l_0_3(l_2_0)
  if type(l_2_0) ~= "string" or l_2_0 == "" then
    return nil
  end
  local l_2_1 = MpCommon.PathToWin32Path(l_2_0)
  if type(l_2_1) == "string" and l_2_1 ~= "" then
    l_2_0 = l_2_1
  end
  local l_2_2 = string.lower(string.gsub(l_2_0, "/", "\\"))
  if string.sub(l_2_2, 1, 4) == "\\\\?\\" then
    l_2_2 = string.sub(l_2_2, 5)
  end
  return l_2_2
end

local l_0_4 = l_0_3(l_0_0.utf8p1)
if l_0_4 == nil then
  return mp.CLEAN
end
if string.sub(l_0_4, -4) ~= ".exe" or string.find(l_0_4, "\\temp\\", 1, true) == nil and string.find(l_0_4, "\\appdata\\", 1, true) == nil then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_1.utf8p2)
local l_0_6 = string.find(l_0_5, "process", 1, true)
local l_0_7 = string.find(l_0_5, "call", 1, true)
local l_0_8 = string.find(l_0_5, "create", 1, true)
if l_0_6 == nil or l_0_7 == nil or l_0_8 == nil or l_0_6 >= l_0_7 or l_0_7 >= l_0_8 then
  return mp.CLEAN
end
local l_0_9 = 3000000000
if l_0_1.timestamp < l_0_0.timestamp or l_0_9 < l_0_1.timestamp - l_0_0.timestamp then
  return mp.CLEAN
end
bm.add_related_file(l_0_0.utf8p1)
return mp.INFECTED
