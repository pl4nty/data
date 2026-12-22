-- Threat: !InfrastructureShared
-- Name: 19b3651525b4
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not l_0_0.matched or type(l_0_0.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = versioning.GetOrgID()
if type(l_0_1) ~= "string" or string.lower(l_0_1) ~= "38353bae-3349-448e-8c54-6c83a0d73a01" then
  return mp.CLEAN
end
if versioning.IsSampled(25000, false, false, false) ~= true then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  if type(l_1_0) ~= "string" or l_1_0 == "" then
    return nil
  end
  local l_1_1, l_1_2 = pcall(MpCommon.PathToWin32Path, l_1_0)
  if l_1_1 and type(l_1_2) == "string" and l_1_2 ~= "" then
    l_1_0 = l_1_2
  end
  if l_1_0:sub(1, 4) == "\\\\?\\" or l_1_0:sub(1, 4) == "\\??\\" then
    l_1_0 = l_1_0:sub(5)
  end
  if not l_1_0:match("^%a:\\") then
    return nil
  end
  return string.lower(l_1_0)
end

local l_0_3 = l_0_2(l_0_0.utf8p1)
local l_0_4 = l_0_2(bm.get_imagepath())
if not l_0_3 or not l_0_4 then
  return mp.CLEAN
end
local l_0_5, l_0_6 = l_0_3:match("^(.*)\\([^\\]+)$")
local l_0_7, l_0_8 = l_0_4:match("^(.*)\\([^\\]+)$")
if not (l_0_5 and l_0_7) or l_0_6 ~= "wcldll.dll" or l_0_5 ~= l_0_7 then
  return mp.CLEAN
end
local l_0_9
if l_0_8 ~= "atmgr.exe" and l_0_8 ~= "atmngr.exe" then
  local l_0_10 = MpCommon.GetOriginalFileName(l_0_4)
  if type(l_0_10) ~= "string" then
    local l_0_11, l_0_12 = pcall(sysio.GetPEVersionInfo, l_0_4)
    if l_0_11 and type(l_0_12) == "table" then
      l_0_9 = l_0_12
      l_0_10 = l_0_12.OriginalFilename
    end
  end
  if type(l_0_10) ~= "string" or string.lower(l_0_10) ~= "atmgr.exe" then
    return mp.CLEAN
  end
end
local l_0_13, l_0_14 = pcall(mp.IsKnownFriendlyFile, l_0_3, true, false)
if not l_0_13 or l_0_14 then
  return mp.CLEAN
end
local l_0_15 = l_0_5 .. "\\"
local l_0_17 = string.find(l_0_15, "\\appdata\\local\\webex\\", 1, true) ~= nil
local l_0_18 = 0
local l_0_19 = 0
if not l_0_17 and not l_0_15:match("^%a:\\program files\\webex\\webex\\") and not l_0_15:match("^%a:\\program files %(x86%)\\webex\\webex\\") and not string.find(l_0_15, "\\wbxcache\\", 1, true) and not string.find(l_0_15, "\\webexdelta\\", 1, true) then
  l_0_18, l_0_19 = l_0_18 + 1, l_0_19 + 1
end
local l_0_20 = "-"
local l_0_21 = "-"
local l_0_22 = bm.get_current_process_startup_info()
if type(l_0_22) == "table" and type(l_0_22.command_line) == "string" then
  l_0_20 = string.find(string.lower(l_0_22.command_line), "/module=", 1, true) and "1" or "0"
end
local l_0_23, l_0_24 = pcall(mp.GetParentProcInfo)
if l_0_23 and type(l_0_24) == "table" and type(l_0_24.image_path) == "string" then
  l_0_21 = string.lower(l_0_24.image_path):match("([^\\]+)$") or "-"
end
if l_0_20 == "0" or l_0_21 ~= "-" and l_0_21 ~= "webexhost.exe" and l_0_21 ~= "ciscowebexstart.exe" and l_0_21 ~= "msiexec.exe" then
  l_0_18, l_0_19 = l_0_18 + 2, l_0_19 + 1
end
local l_0_25, l_0_26 = pcall(sysio.IsFileExists, l_0_5 .. "\\manifest.json")
if l_0_25 and l_0_26 == true then
  l_0_18, l_0_19 = l_0_18 + 4, l_0_19 + 1
end
local l_0_27 = "-"
if not l_0_17 then
  if not l_0_9 then
    local l_0_28, l_0_29 = pcall(sysio.GetPEVersionInfo, l_0_4)
    if l_0_28 and type(l_0_29) == "table" then
      l_0_9 = l_0_29
    end
  end
  if l_0_9 and type(l_0_9.ProductVersion) == "string" then
    l_0_27 = l_0_9.ProductVersion
    if l_0_27:match("^%s*4211[,%.]") then
      l_0_18, l_0_19 = l_0_18 + 8, l_0_19 + 1
    end
  end
end
if l_0_19 < 2 then
  return mp.CLEAN
end
bm.add_related_string("AtmgrWclSideLoadEvidence", string.format("B=0x%x|n=%d|host=%s|parent=%s|module=%s|pv=%s", l_0_18, l_0_19, l_0_8, l_0_21, l_0_20, string.sub(l_0_27, 1, 32)), bm.RelatedStringBMReport)
if not string.find(l_0_15, "^%a:\\users\\") or string.find(l_0_15, "^%a:\\users\\public\\") then
  bm.add_related_file(l_0_3)
end
return mp.INFECTED
