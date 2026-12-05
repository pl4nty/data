-- Threat: !InfrastructureShared
-- Name: 4178010dacf1
-- Type: 21

local l_0_0 = mp.getfilename(mp.FILEPATH_QUERY_FULL)
local l_0_1 = l_0_0:match("^(.*\\)")
local l_0_2 = l_0_1 .. "update.dat"
if sysio.IsFileExists(l_0_2) then
  mp.ReportLowfi(l_0_2, 2011394989)
end
return mp.INFECTED
