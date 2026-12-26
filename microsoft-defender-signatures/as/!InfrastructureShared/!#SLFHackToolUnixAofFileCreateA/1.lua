-- Threat: !InfrastructureShared
-- Name: !#SLF:HackTool:Unix/AofFileCreate.A
-- Type: 24
-- MpAttributes: Lua:AofCreatedName.A & !SLF:HackTool:Script/ArtexNumberedWebHandler.A & !SLF:HackTool:Script/ArtexIncidentPage.A

if mp.get_mpattribute("SLF:OffSecAI.Z!MTB") then
  return mp.CLEAN
end
return mp.INFECTED
