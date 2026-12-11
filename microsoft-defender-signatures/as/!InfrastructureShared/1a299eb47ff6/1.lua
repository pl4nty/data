-- Threat: !InfrastructureShared
-- Name: 1a299eb47ff6
-- Type: 21

local l_0_0, l_0_1 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_PATH), mp.FILEPATH_QUERY_LOWERCASE))
if l_0_1 == nil or l_0_1 == "" or l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
if string.find(l_0_1, ".compiled", 1, true) and l_0_0 and string.find(l_0_0, "\\temporary asp.net files", 1, true) then
  return mp.INFECTED
end
return mp.CLEAN
