-- Threat: !InfrastructureShared
-- Name: 27d0c93a990e
-- Type: 21

local l_0_0, l_0_1 = mp.getfilename(mp.bitor(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_PATH), mp.FILEPATH_QUERY_LOWERCASE))
if l_0_1 == nil or l_0_1 == "" or l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
if string.match(l_0_1, "%.compiled$") and string.find(l_0_0 .. "\\", "\\temporary asp.net files\\", 1, true) then
  return mp.INFECTED
end
return mp.CLEAN
