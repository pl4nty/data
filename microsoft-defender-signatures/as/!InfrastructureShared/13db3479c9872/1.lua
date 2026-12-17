-- Threat: !InfrastructureShared
-- Name: 13db3479c9872
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.command_line) ~= "string" or #l_0_0.command_line > 4096 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.command_line)
local l_0_2 = string.match(l_0_1, "https?://([%w%-]+%.trycloudflare%.com)[/:%s\"'|]") or string.match(l_0_1, "https?://([%w%-]+%.trycloudflare%.com)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = bm.get_imagepath()
local l_0_4 = type(l_0_3) == "string" and string.match(string.lower(l_0_3), "([^\\]+)$") or ""
if l_0_4 == "powershell.exe" or l_0_4 == "pwsh.exe" or string.find(l_0_1, "powershell", 1, true) or string.find(l_0_1, "pwsh", 1, true) then
  if string.find(l_0_1, ".downloadfile", 1, true) or string.find(l_0_1, ".downloaddata", 1, true) then
    return mp.CLEAN
  end
  local l_0_5 = string.find(l_0_1, "%f[%w_]iwr%f[^%w_]") or string.find(l_0_1, "invoke-webrequest", 1, true)
  local l_0_6 = string.find(l_0_1, "%f[%w_]iex%f[^%w_]") or string.find(l_0_1, "invoke-expression", 1, true)
  if l_0_6 and (l_0_5 or string.find(l_0_1, ".downloadstring", 1, true)) then
    return mp.CLEAN
  end
  if l_0_5 then
    for l_0_7 in string.gmatch(l_0_1, "%s(%-[%a]+)") do
      if 2 <= #l_0_7 and string.sub("-outfile", 1, #l_0_7) == l_0_7 then
        return mp.CLEAN
      end
    end
  end
end
if l_0_4 == "curl.exe" or string.find(l_0_1, "curl", 1, true) then
  local l_0_8 = {
    exe = true,
    dll = true,
    cpl = true,
    bat = true,
    cmd = true,
    com = true,
    ps1 = true,
    js = true,
    vbs = true,
    jse = true,
    vbe = true,
    wsf = true,
    hta = true
  }
  for l_0_9, l_0_10 in string.gmatch(l_0_1, "%s(%-%-?[%a]+)%s+[\"']?([^%s\"']+)") do
    if l_0_9 == "-o" or l_0_9 == "--output" then
      local l_0_11 = string.match(l_0_10, "%.(%w+)$")
      if l_0_11 ~= nil and l_0_8[l_0_11] then
        return mp.CLEAN
      end
    end
  end
end
local l_0_12 = l_0_0.ppid
local l_0_13 = false
local l_0_14 = 1
while l_0_14 <= 4 and l_0_12 ~= nil and not l_0_13 do
  local l_0_15, l_0_16 = pcall(mp.GetParentProcInfo, l_0_12)
  if not l_0_15 or type(l_0_16) ~= "table" or type(l_0_16.image_path) ~= "string" then
    l_0_12 = nil
  elseif string.lower(string.sub(l_0_16.image_path, -17)) == "\\inetsrv\\w3wp.exe" then
    l_0_13 = true
  else
    l_0_12 = l_0_16.ppid
  end
  l_0_14 = l_0_14 + 1
end
if not l_0_13 then
  return mp.CLEAN
end
bm.add_related_string("IISNemesTunnelHost", l_0_2, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1572", "IISNemesTunnelStager")
return mp.INFECTED
