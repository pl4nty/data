-- Threat: !InfrastructureShared
-- Name: e3b3dd45bed5
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.command_line) ~= "string" or #l_0_0.command_line > 4096 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.command_line)
if not string.find(l_0_1, "azureconnectedmachineagent\\tokens\\", 1, true) then
  return mp.CLEAN
end
local l_0_2 = l_0_0.ppid
local l_0_3 = false
local l_0_4 = 1
while l_0_4 <= 4 and l_0_2 ~= nil and not l_0_3 do
  local l_0_5, l_0_6 = pcall(mp.GetParentProcInfo, l_0_2)
  if not l_0_5 or type(l_0_6) ~= "table" or type(l_0_6.image_path) ~= "string" then
    l_0_2 = nil
  elseif string.lower(string.sub(l_0_6.image_path, -17)) == "\\inetsrv\\w3wp.exe" then
    l_0_3 = true
  else
    l_0_2 = l_0_6.ppid
  end
  l_0_4 = l_0_4 + 1
end
if not l_0_3 then
  return mp.CLEAN
end
bm.add_related_string("ImdsTokenRequest", "arc-himds-key-read", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1552.005", "ServerArcHimdsTokenTheft")
return mp.INFECTED
