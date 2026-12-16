-- Threat: !InfrastructureShared
-- Name: 7bd73b786899
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 == 0 or 1024 < #l_0_1 then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
local l_0_2 = string.find(l_0_1, " start ", 1, true)
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.sub(l_0_1, l_0_2)
local l_0_4 = {
  "[a-z]:\\users\\public\\",
  "%%public%%\\"
}
for l_0_5, l_0_6 in ipairs(l_0_4) do
  if string.match(l_0_3, "\"" .. l_0_6 .. "[^%s\\/\"':*?<>|;&][^\\/\"':*?<>|;&]*%.exe\\?\"") ~= nil then
    return mp.INFECTED
  end
  local l_0_7, l_0_8 = string.match(l_0_3, l_0_6 .. "([^%s\\/\"':*?<>|;&]+)%.exe(.?)")
  if l_0_7 ~= nil and (l_0_8 == "" or string.find(l_0_8, "[%s\"';&|,)<>]") ~= nil) then
    return mp.INFECTED
  end
end
return mp.CLEAN
