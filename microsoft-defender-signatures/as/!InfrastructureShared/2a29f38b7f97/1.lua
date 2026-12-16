-- Threat: !InfrastructureShared
-- Name: 2a29f38b7f97
-- Type: 21

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 and (string.find(l_0_0, "%.as[ac]x$") or string.find(l_0_0, "%.cshtml$")) then
  mp.set_mpattribute("Lua:ArtexSm.AspNetExt")
end
return mp.INFECTED
