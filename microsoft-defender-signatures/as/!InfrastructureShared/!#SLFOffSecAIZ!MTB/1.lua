-- Threat: !InfrastructureShared
-- Name: !#SLF:OffSecAI.Z!MTB
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.get_contextdata(mp.CONTEXT_DATA_FILENAME)
if l_0_0 == nil then
  return mp.CLEAN
end
l_0_0 = string.lower(l_0_0):match("([^\\/]+)$")
if l_0_0 == nil then
  return mp.CLEAN
end
if l_0_0:sub(1, 4) ~= "artx" and l_0_0:sub(1, 5) ~= "artex" and l_0_0:sub(1, 5) ~= "artix" then
  return mp.CLEAN
end
local l_0_1 = l_0_0:match("%.([^.]+)$")
if l_0_1 == nil then
  return mp.CLEAN
end
local l_0_2 = {
  aspx = true,
  php = true,
  ps1 = true,
  cmd = true,
  bat = true,
  jsp = true,
  exe = true,
  dll = true,
  msi = true,
  js = true,
  vbs = true,
  pdf = true
}
if not l_0_2[l_0_1] then
  return mp.CLEAN
end
return mp.INFECTED
