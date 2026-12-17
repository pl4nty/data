-- Threat: !InfrastructureShared
-- Name: 21db38ba40cc7
-- Type: 21

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]

local function l_0_2(l_1_0)
  return l_1_0 ~= nil and l_1_0.matched == true and type(l_1_0.timestamp) == "number"
end

if not l_0_2(l_0_0) or not l_0_2(l_0_1) then
  return mp.CLEAN
end
local l_0_3 = {
  this_sigattrlog[4],
  this_sigattrlog[5],
  this_sigattrlog[6],
  this_sigattrlog[7],
  this_sigattrlog[8],
  this_sigattrlog[9],
  this_sigattrlog[10],
  this_sigattrlog[11],
  this_sigattrlog[12]
}
local l_0_4 = 100000000
local l_0_5
for l_0_6 = 1, 9 do
  local l_0_7 = l_0_3[l_0_6]
  if l_0_2(l_0_7) and type(l_0_7.utf8p1) == "string" then
    local l_0_8 = string.match(string.lower(l_0_7.utf8p1), "([^\\/]+)$")
    local l_0_9 = l_0_7.timestamp - l_0_0.timestamp
    local l_0_10 = l_0_7.timestamp - l_0_1.timestamp
    if l_0_8 ~= nil and l_0_8 ~= "" and 0 <= l_0_9 and l_0_4 >= l_0_9 and 0 <= l_0_10 and l_0_4 >= l_0_10 then
      l_0_5 = l_0_7
      break
    end
  end
end
if l_0_5 == nil then
  return mp.CLEAN
end
local l_0_11 = string.lower(l_0_5.utf8p1)
local l_0_12 = string.match(l_0_11, "([^\\/]+)$")
if l_0_12 == nil or l_0_12 == "" then
  return mp.CLEAN
end
local l_0_13 = 100000000
if l_0_5.timestamp < l_0_0.timestamp or l_0_13 < l_0_5.timestamp - l_0_0.timestamp then
  return mp.CLEAN
end
if l_0_5.timestamp < l_0_1.timestamp or l_0_13 < l_0_5.timestamp - l_0_1.timestamp then
  return mp.CLEAN
end
local l_0_14 = l_0_1.utf8p1
if type(l_0_14) == "string" and l_0_14 ~= "" and sysio.IsFileExists(l_0_14) then
  if mp.IsKnownFriendlyFile(l_0_14, true, false) then
    return mp.CLEAN
  end
  bm.add_related_file(l_0_14)
  local l_0_15 = 16777216
  local l_0_16 = sysio.GetFileSize(l_0_14)
  if type(l_0_16) == "number" and 0 < l_0_16 and l_0_15 >= l_0_16 then
    local l_0_17 = sysio.ReadFile(l_0_14, 0, l_0_16)
    local l_0_18 = sysio.GetLastResult()
    if l_0_17 ~= nil and l_0_18 ~= nil and l_0_18.Success then
      local l_0_19 = crypto.Sha256Buffer(l_0_17, 0, l_0_16)
      if type(l_0_19) == "string" and l_0_19 ~= "" then
        bm.add_related_string("IISNemesExecAssemblySha256", l_0_19, bm.RelatedStringBMReport)
      end
    end
  end
end
return mp.INFECTED
