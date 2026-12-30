-- Threat: !InfrastructureShared
-- Name: 5bb3175bf395
-- Type: 21

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[1]
if not (l_0_0 and l_0_0.matched) or l_0_1 and l_0_1.matched then
  return mp.INFECTED
end
local l_0_2 = string.lower(bm.get_imagepath() or "")
local l_0_3 = string.match(l_0_2, "([^\\]+)$") or l_0_2
local l_0_5 = l_0_3 == "microsoft.office.editor.servicefabric.contextspeller.service.exe" or l_0_3 == "microsoft.office.editor.servicefabric.orthospeller.service.exe"
if not (not (l_0_5 and l_0_2:match("^s:\\svcfab\\_app\\")) or l_0_2:find("\\..\\", 1, true)) or l_0_2 == "c:\\app\\nerclassificationgrpcentrypoint.exe" or l_0_2 == "c:\\app\\entrypoint.express.exe" then
  return mp.CLEAN
end
if l_0_3 == "webcached.exe" or l_0_3 == "jstack.exe" or l_0_3 == "monitorw.exe" then
  return mp.CLEAN
end
if l_0_2:find("\\svcfab\\_app\\", 1, true) or l_0_2:match("^\\device\\vhdharddisk{[^}]+}\\app\\") ~= nil then
  return mp.CLEAN
end
return mp.INFECTED
