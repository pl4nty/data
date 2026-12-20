-- Threat: !InfrastructureShared
-- Name: 10fd7a51c382d
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if not l_0_0 or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = sysio.GetFileNameFromProcess(l_0_0)
if type(l_0_1) ~= "string" then
  return mp.CLEAN
end
if string.lower(l_0_1):match("[^\\/]+$") ~= "msiexec.exe" then
  return mp.CLEAN
end
local l_0_2 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_2) ~= "string" or 32768 < #l_0_2 then
  return mp.CLEAN
end
local l_0_3, l_0_4 = pcall(MpCommon.CommandLineToArgv, l_0_2)
if not l_0_3 then
  return mp.CLEAN
end
if type(l_0_4) ~= "table" then
  return mp.CLEAN
end
local l_0_5 = {}
local l_0_6 = {}
local l_0_7 = false
for l_0_8 = 2, #l_0_4 do
  local l_0_9 = string.lower(l_0_4[l_0_8])
  l_0_5[l_0_9] = true
  if l_0_9 == "/i" or l_0_9 == "/package" then
    local l_0_10 = l_0_4[l_0_8 + 1]
    l_0_7 = l_0_10 ~= nil and string.lower(l_0_10):match("%.msi$") ~= nil
  elseif l_0_9:sub(1, 2) == "/i" and l_0_9:sub(-4) == ".msi" then
    l_0_7 = true
  end
  local l_0_11, l_0_12 = l_0_9:match("^([%w_]+)=(.*)$")
  if l_0_11 then
    l_0_6[l_0_11] = l_0_12
  end
end
if not (l_0_7 and l_0_5["/qn"]) or not l_0_5["/norestart"] then
  return mp.CLEAN
end
if l_0_6.enablesilent ~= "yes" or l_0_6.reboot ~= "reallysuppress" or l_0_6.installsource ~= "manual" then
  return mp.CLEAN
end
for l_0_13, l_0_14 in ipairs({
  "server_root_crt",
  "ds_root_crt"
}) do
  local l_0_15 = l_0_6[l_0_14]
  if not l_0_15 or not l_0_15:find("\\downloads\\", 1, true) then
    return mp.CLEAN
  end
end
local l_0_16 = mp.GetParentProcInfo(l_0_0)
if not (l_0_16 and l_0_16.ppid) or l_0_16.ppid == "" then
  return mp.CLEAN
end
local l_0_17 = mp.GetProcessCommandLine(l_0_16.ppid)
if type(l_0_17) ~= "string" or not string.lower(l_0_17):find("expand", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
