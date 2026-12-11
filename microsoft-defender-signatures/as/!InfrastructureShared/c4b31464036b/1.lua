-- Threat: !InfrastructureShared
-- Name: c4b31464036b
-- Type: 21

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]
local l_0_2 = this_sigattrlog[4]

local function l_0_3(l_1_0)
  return l_1_0 ~= nil and l_1_0.matched == true and type(l_1_0.timestamp) == "number"
end

if not (l_0_3(l_0_0) and l_0_3(l_0_1) and l_0_3(l_0_2)) or type(l_0_2.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_2.utf8p1)
local l_0_5 = string.match(l_0_4, "([^\\/]+)$")
if l_0_5 == nil or l_0_5 == "" then
  return mp.CLEAN
end
local l_0_6 = {
  ["vbc.exe"] = true,
  ["csc.exe"] = true,
  ["cvtres.exe"] = true,
  ["conhost.exe"] = true,
  ["werfault.exe"] = true,
  ["wermgr.exe"] = true
}
if l_0_6[l_0_5] then
  return mp.CLEAN
end
local l_0_7 = 100000000
if l_0_2.timestamp < l_0_0.timestamp or l_0_7 < l_0_2.timestamp - l_0_0.timestamp then
  return mp.CLEAN
end
if l_0_2.timestamp < l_0_1.timestamp or l_0_7 < l_0_2.timestamp - l_0_1.timestamp then
  return mp.CLEAN
end
return mp.INFECTED
