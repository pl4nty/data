-- Threat: !InfrastructureShared
-- Name: 21db38ba40cc7
-- Type: 21

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]
local l_0_2 = {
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
local l_0_3
for l_0_4, l_0_5 in ipairs(l_0_2) do
  if l_0_5 ~= nil and l_0_5.matched == true then
    l_0_3 = l_0_5
    break
  end
end

local function l_0_6(l_1_0)
  return l_1_0 ~= nil and l_1_0.matched == true and type(l_1_0.timestamp) == "number"
end

if not (l_0_6(l_0_0) and l_0_6(l_0_1) and l_0_6(l_0_3)) or type(l_0_3.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_7 = string.lower(l_0_3.utf8p1)
local l_0_8 = string.match(l_0_7, "([^\\/]+)$")
if l_0_8 == nil or l_0_8 == "" then
  return mp.CLEAN
end
local l_0_9 = 100000000
if l_0_3.timestamp < l_0_0.timestamp or l_0_9 < l_0_3.timestamp - l_0_0.timestamp then
  return mp.CLEAN
end
if l_0_3.timestamp < l_0_1.timestamp or l_0_9 < l_0_3.timestamp - l_0_1.timestamp then
  return mp.CLEAN
end
local l_0_10 = l_0_1.utf8p1
if type(l_0_10) == "string" and l_0_10 ~= "" and sysio.IsFileExists(l_0_10) then
  if mp.IsKnownFriendlyFile(l_0_10, true, false) then
    return mp.CLEAN
  end
  bm.add_related_file(l_0_10)
  local l_0_11 = 16777216
  local l_0_12 = sysio.GetFileSize(l_0_10)
  if type(l_0_12) == "number" and 0 < l_0_12 and l_0_11 >= l_0_12 then
    local l_0_13 = sysio.ReadFile(l_0_10, 0, l_0_12)
    local l_0_14 = sysio.GetLastResult()
    if l_0_13 ~= nil and l_0_14 ~= nil and l_0_14.Success then
      local l_0_15 = crypto.Sha256Buffer(l_0_13, 0, l_0_12)
      if type(l_0_15) == "string" and l_0_15 ~= "" then
        bm.add_related_string("IISNemesExecAssemblySha256", l_0_15, bm.RelatedStringBMReport)
      end
    end
  end
end
return mp.INFECTED
