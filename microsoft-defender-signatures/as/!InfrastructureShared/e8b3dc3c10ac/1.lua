-- Threat: !InfrastructureShared
-- Name: e8b3dc3c10ac
-- Type: 21

local l_0_0 = this_sigattrlog[1]
local l_0_1 = this_sigattrlog[2]
local l_0_2 = this_sigattrlog[3]
local l_0_3 = this_sigattrlog[4]
local l_0_4 = this_sigattrlog[5]

local function l_0_5(l_1_0)
  return l_1_0 ~= nil and (type(l_1_0) ~= "string" or l_1_0 ~= "")
end

local function l_0_6(l_2_0)
  return l_2_0 ~= nil and l_2_0.matched == true and l_0_5(l_2_0.ppid) and type(l_2_0.utf8p1) == "string" and l_2_0.utf8p1 ~= "" and type(l_2_0.timestamp) == "number"
end

if not (l_0_6(l_0_0) and l_0_6(l_0_1) and l_0_6(l_0_2) and l_0_6(l_0_3)) or not l_0_6(l_0_4) then
  return mp.CLEAN
end
if l_0_1.ppid ~= l_0_0.ppid or l_0_2.ppid ~= l_0_3.ppid then
  return mp.CLEAN
end

local function l_0_7(l_3_0)
  if type(l_3_0) ~= "string" or l_3_0 == "" then
    return nil
  end
  local l_3_1 = MpCommon.PathToWin32Path(l_3_0)
  if type(l_3_1) == "string" and l_3_1 ~= "" then
    l_3_0 = l_3_1
  end
  local l_3_2 = string.lower(string.gsub(l_3_0, "/", "\\"))
  if string.sub(l_3_2, 1, 4) == "\\\\?\\" then
    l_3_2 = string.sub(l_3_2, 5)
  end
  return l_3_2
end

local l_0_8 = l_0_7(l_0_2.utf8p1)
local l_0_9 = l_0_7(l_0_3.utf8p1)
local l_0_10 = l_0_7(l_0_4.image_path)
if l_0_8 == nil or l_0_9 == nil or l_0_10 == nil or l_0_8 ~= l_0_9 or l_0_8 ~= l_0_10 then
  return mp.CLEAN
end
if string.sub(l_0_8, -4) ~= ".exe" or string.find(l_0_8, "\\temp\\", 1, true) == nil and string.find(l_0_8, "\\appdata\\", 1, true) == nil then
  return mp.CLEAN
end
if type(l_0_3.utf8p2) ~= "string" or string.find(string.lower(l_0_3.utf8p2), "--bypass", 1, true) == nil then
  return mp.CLEAN
end
local l_0_11 = 300000000
if l_0_2.timestamp < l_0_1.timestamp or l_0_3.timestamp < l_0_2.timestamp or l_0_4.timestamp < l_0_2.timestamp or l_0_11 < l_0_4.timestamp - l_0_1.timestamp then
  return mp.CLEAN
end
local l_0_12 = bm.RELATIONSHIPEX_REASON_FLAG_CREATED
if type(l_0_12) ~= "number" then
  l_0_12 = 1
end

local function l_0_13(l_4_0, l_4_1)
  local l_4_2, l_4_3 = bm.get_process_relationships(l_4_0)
  if type(l_4_3) ~= "table" then
    return nil
  end
  for l_4_4, l_4_5 in ipairs(l_4_3) do
    local l_4_6 = l_4_5 and l_4_5.ppid
    if l_4_5 ~= nil and l_0_5(l_4_6) and type(l_4_5.reason_ex) == "number" and mp.bitand(l_4_5.reason_ex, l_0_12) == l_0_12 and l_0_7(l_4_5.image_path) == l_4_1 then
      return l_4_6
    end
  end
  return nil
end

local l_0_14 = l_0_7(l_0_1.utf8p1)
local l_0_15 = l_0_13(l_0_0.ppid, l_0_14)
if l_0_15 == nil or l_0_15 ~= l_0_2.ppid then
  return mp.CLEAN
end
local l_0_16 = l_0_13(l_0_3.ppid, l_0_8)
if l_0_16 == nil or l_0_16 ~= l_0_4.ppid then
  return mp.CLEAN
end
bm.add_threat_file(l_0_2.utf8p1)
bm.add_related_process(l_0_16)
return mp.INFECTED
