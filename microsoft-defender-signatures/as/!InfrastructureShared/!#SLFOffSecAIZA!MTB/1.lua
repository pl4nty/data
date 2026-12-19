-- Threat: !InfrastructureShared
-- Name: !#SLF:OffSecAI.ZA!MTB
-- Type: 13

local l_0_0 = mp.get_mpattribute("ALF:Backdoor:PowerShell/AddTypeCSObject.A!MTB") or mp.get_mpattribute("ALFPER:PowerShell/TCPClient.GetStream") or mp.get_mpattribute("ALF:HackTool:PowerShell/EmpireGetScreenshot.C1") or mp.get_mpattribute("TEL:Script/TelegramBotSndMsg.A") or mp.get_mpattribute("SLF:PS/TcpRevShell.gen!A") or mp.get_mpattribute("ALF:VirTool:PowerShell/MpExclusionReset") or mp.get_mpattribute("TEL:SCPT:PSDllImportKernel32") or mp.get_mpattribute("TEL:PowerShell/SuspAmsiViaCmdLine.A") or mp.get_mpattribute("SLF:Trojan:PowerShell/Downloader.SZA") or mp.get_mpattribute("ALF:HackTool:PowerSploit.A3") or mp.get_mpattribute("SLF:AGGR:O97M/ObfShellLaunch.A!amsi")
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = mp.get_contextdata(mp.CONTEXT_DATA_FILENAME)
if l_0_1 == nil then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1):gsub("/", "\\")
local l_0_2 = l_0_1:match("^(.*)\\[^\\]+$")
if l_0_2 == nil then
  return mp.CLEAN
end
if not l_0_2:find("\\artex", 1, true) and not l_0_2:find("\\artix", 1, true) and not l_0_2:find("\\artx", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
