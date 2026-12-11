-- Threat: !InfrastructureShared
-- Name: abd76151a516
-- Type: 21

local l_0_0 = mp.hstr_full_log()
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = l_0_0[1]
local l_0_2 = l_0_0[2]
local l_0_3 = l_0_0[3]
local l_0_4 = l_0_0[4]
local l_0_5 = l_0_0[5]
local l_0_6 = l_0_0[6]
if not (l_0_1 and l_0_2 and l_0_3 and l_0_4 and l_0_5) or not l_0_6 then
  return mp.CLEAN
end
local l_0_7 = l_0_1.matched or l_0_2.matched
if not l_0_7 then
  return mp.CLEAN
end
local l_0_8 = l_0_3.matched or l_0_4.matched or l_0_5.matched or l_0_6.matched
if not l_0_8 then
  return mp.CLEAN
end
local l_0_9 = mp.GetParentProcInfo()
if l_0_9 ~= nil then
  local l_0_10 = string.lower(l_0_9.image_path)
  if string.find(l_0_10, "w3wp.exe", 1, true) or string.find(l_0_10, "php-cgi.exe", 1, true) or string.find(l_0_10, "iisexpress.exe", 1, true) then
    return mp.INFECTED
  end
end
return mp.CLEAN
