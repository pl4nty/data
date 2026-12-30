-- Threat: !InfrastructureShared
-- Name: 42b3a0e889c5
-- Type: 21

local l_0_0 = {
  ["cmd.exe"] = true,
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true,
  ["cscript.exe"] = true,
  ["wscript.exe"] = true,
  ["mshta.exe"] = true
}
local l_0_1 = string.lower(bm.get_imagepath() or "")
local l_0_2 = string.match(l_0_1, "([^\\]+)$") or l_0_1
if not l_0_0[l_0_2] then
  return mp.CLEAN
end
local l_0_3 = this_sigattrlog[1]
if not (l_0_3 ~= nil and l_0_3.matched) or type(l_0_3.utf8p2) ~= "string" or #l_0_3.utf8p2 > 4096 then
  return mp.CLEAN
end
local l_0_4 = MpCommon.CommandLineToArgv(l_0_3.utf8p2)
if type(l_0_4) ~= "table" then
  return mp.CLEAN
end
local l_0_5 = false
local l_0_6
local l_0_7 = 2
while l_0_7 <= #l_0_4 do
  local l_0_8 = l_0_4[l_0_7]
  if type(l_0_8) ~= "string" then
    return mp.CLEAN
  end
  l_0_8 = string.lower(l_0_8)
  if l_0_8 == "/create" then
    l_0_5 = true
  elseif l_0_8 == "/tn" then
    if l_0_6 ~= nil or type(l_0_4[l_0_7 + 1]) ~= "string" then
      return mp.CLEAN
    end
    l_0_6 = string.lower(l_0_4[l_0_7 + 1])
    l_0_7 = l_0_7 + 1
  elseif l_0_8 == "/tr" then
    l_0_7 = l_0_7 + 1
  end
  l_0_7 = l_0_7 + 1
end
if not l_0_5 or l_0_6 == nil then
  return mp.CLEAN
end
local l_0_9 = string.match(l_0_6, "([^\\]+)$") or l_0_6
if string.find(l_0_9, "%s") then
  return mp.CLEAN
end
local l_0_10 = string.match(l_0_9, "^artx%d%d+") or string.match(l_0_9, "^arx%d%d+") or string.match(l_0_9, "^artex%d%d+") or string.match(l_0_9, "^artxheal%d") or string.match(l_0_9, "^artxr%d") or string.match(l_0_9, "^artx%x%x%x%x%x%x") or string.match(l_0_9, "^artexwinagent") or string.match(l_0_9, "^artxsys") or string.match(l_0_9, "^pm_i%d%d%d")
if not l_0_10 then
  return mp.CLEAN
end
if string.find(l_0_6, "microsoft\\office\\", 1, true) then
  local l_0_11 = bm.get_current_process_startup_info()
  local l_0_12 = type(l_0_11) == "table" and l_0_11.ppid or nil
  local l_0_13 = 1
  while l_0_13 <= 2 and l_0_12 ~= nil do
    local l_0_14, l_0_15 = pcall(mp.GetParentProcInfo, l_0_12)
    if not l_0_14 or type(l_0_15) ~= "table" or type(l_0_15.image_path) ~= "string" then
      l_0_12 = nil
    else
      local l_0_16 = string.lower(l_0_15.image_path)
      if string.find(l_0_16, "\\program files\\common files\\microsoft shared\\clicktorun\\officeclicktorun.exe", 1, true) or string.match(l_0_16, "\\program files\\microsoft office\\root\\.+\\integrator%.exe$") or string.match(l_0_16, "\\program files %(x86%)\\microsoft office\\root\\.+\\integrator%.exe$") then
        return mp.CLEAN
      end
      l_0_12 = l_0_15.ppid
    end
    l_0_13 = l_0_13 + 1
  end
end
bm.add_related_string("ArtexTaskName", l_0_6, bm.RelatedStringBMReport)
bm.add_related_string("SafeKillTarget", l_0_2, bm.RelatedStringBMReport)
return mp.INFECTED
