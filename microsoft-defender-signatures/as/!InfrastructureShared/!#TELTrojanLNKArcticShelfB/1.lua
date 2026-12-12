-- Threat: !InfrastructureShared
-- Name: !#TEL:Trojan:LNK/ArcticShelf.B
-- Type: 13
-- Includes: BMLuaLib
-- MpAttributes: RPF:TopLevelFile & BM_LNK_FILE

local l_0_0 = mp.GetLnkInfo()
if not l_0_0 or type(l_0_0.Arguments) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = l_0_0.Arguments:lower():gsub("%s+", " ")
for l_0_2, l_0_3 in ipairs({"curl", "schtasks"}) do
  if not l_0_1:find("%f[%w_]" .. l_0_3 .. "%f[^%w_.]") and not l_0_1:find("%f[%w_]" .. l_0_3 .. "%.exe%f[^%w_.]") then
    return mp.CLEAN
  end
end
local l_0_4 = {
  " /create",
  " /tr",
  "pythonw.exe",
  ".py"
}
if not containsall(l_0_1, l_0_4) then
  return mp.CLEAN
end
if not l_0_1:find("%s%-o%s") and not l_0_1:find("%s%-%-output[=%s]") then
  return mp.CLEAN
end
if not l_0_1:find("%localappdata%\\", 1, true) and not l_0_1:find("\\appdata\\local\\", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
