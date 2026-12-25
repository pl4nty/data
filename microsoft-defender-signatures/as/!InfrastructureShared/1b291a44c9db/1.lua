-- Threat: !InfrastructureShared
-- Name: 1b291a44c9db
-- Type: 21

local l_0_0 = mp.getfilename()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
l_0_0 = string.lower(l_0_0)
if string.sub(l_0_0, -3) ~= ".js" and string.sub(l_0_0, -4) ~= ".mjs" and string.sub(l_0_0, -4) ~= ".cjs" then
  return mp.CLEAN
end
local l_0_1 = mp.getfilesize()
if type(l_0_1) ~= "number" or l_0_1 <= 0 or 1048576 < l_0_1 then
  return mp.CLEAN
end
mp.set_mpattribute("MpIsExhaustiveScriptScan")
return mp.INFECTED
