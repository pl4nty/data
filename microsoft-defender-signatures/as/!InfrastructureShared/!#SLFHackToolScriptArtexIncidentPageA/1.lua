-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Script/ArtexIncidentPage.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 ~= "cl1217.jsp" and l_0_0 ~= "f1219a.jsp" and l_0_0 ~= "z1219.jsp" and l_0_0 ~= "zzartx0000.php" and l_0_0 ~= "qz3n8.aspx" then
  return mp.CLEAN
end
return mp.INFECTED
