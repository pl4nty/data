-- Threat: !InfrastructureShared
-- Name: bc8df9f1755f
-- Type: 21

local l_0_0, l_0_1 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_PATH), mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 == nil or l_0_1 == nil or l_0_0 == "" or l_0_1 == "" then
  return mp.CLEAN
end
if string.find(l_0_1, ".dylib", 1, true) then
  return mp.CLEAN
end
local l_0_2 = mp.GetCertificateInfo()
if l_0_2 ~= nil and 0 < #l_0_2 then
  return mp.CLEAN
end
if string.find(l_0_0, "/private/var/folders/", 1, true) == 1 or string.find(l_0_0, "/var/folders/", 1, true) == 1 or string.find(l_0_0, "/private/var/tmp/", 1, true) == 1 or string.find(l_0_0, "/var/tmp/", 1, true) == 1 or string.find(l_0_0, "/private/tmp/", 1, true) == 1 or string.find(l_0_0, "/tmp/", 1, true) == 1 or string.find(l_0_0, "/users/shared/", 1, true) == 1 then
  return mp.INFECTED
end
return mp.CLEAN
