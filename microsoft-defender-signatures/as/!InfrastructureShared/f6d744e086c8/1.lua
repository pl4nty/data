-- Threat: !InfrastructureShared
-- Name: f6d744e086c8
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 == 0 or 16384 < #l_0_1 then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
local l_0_2 = {
  "[a-z]:\\windows\\fonts\\",
  "%%windir%%\\fonts\\",
  "%%systemroot%%\\fonts\\"
}
for l_0_3, l_0_4 in ipairs(l_0_2) do
  local l_0_5 = string.match(l_0_1, "\"" .. l_0_4 .. "([^%s\"':*?<>|;&][^\"':*?<>|;&]*)%.exe\\?\"")
  if l_0_5 ~= nil and string.find(l_0_5, "..\\", 1, true) == nil then
    return mp.INFECTED
  end
  local l_0_6, l_0_7 = string.match(l_0_1, l_0_4 .. "([^%s\"':*?<>|;&]+)%.exe(.?)")
  if l_0_6 ~= nil and string.find(l_0_6, "..\\", 1, true) == nil and (l_0_7 == "" or string.find(l_0_7, "[%s\"';&|,)<>]") ~= nil) then
    return mp.INFECTED
  end
end
return mp.CLEAN
