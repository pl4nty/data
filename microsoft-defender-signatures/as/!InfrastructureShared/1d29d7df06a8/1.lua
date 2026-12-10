-- Threat: !InfrastructureShared
-- Name: 1d29d7df06a8
-- Type: 21

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 and string.find(l_0_0, "\\temporary asp.net files", 1, true) then
  return mp.INFECTED
end
return mp.CLEAN
