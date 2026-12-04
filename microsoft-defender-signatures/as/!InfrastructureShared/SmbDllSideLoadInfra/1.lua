-- Threat: !InfrastructureShared
-- Name: SmbDllSideLoadInfra
-- Type: 1
-- Includes: FileCreationMetadataInfra

function Infrastructure_IsSmbDllCohortEnabled()
  local l_1_0 = versioning.GetOrgID()
  
  if type(l_1_0) == "string" and string.lower(l_1_0) == "73284de8-51d8-4472-a3a4-7d73a30b7aef" then
    return true
  end
  return versioning.IsSampled(10000, false, false, false) == true
end

local function l_0_0()
  return 7200
end

local function l_0_1()
  return 512
end

local function l_0_2()
  return 8388608
end

local function l_0_3()
  return "SmbDllFiles_v1"
end

local function l_0_4()
  return "SmbDllWinrmRoots_v1"
end

local function l_0_5()
  return "SmbDllFortiProcesses_v1"
end

local function l_0_6()
  return "SmbDllNetworkLogons_v1"
end

local function l_0_7(l_9_0)
  mp.set_mpattribute("MpInternal_researchdata=SmbDllSideLoadStatus=" .. l_9_0)
end

local function l_0_8(l_10_0)
  local l_10_1 = rmmAgePath(l_10_0)
  if not l_10_1 or 1024 < #l_10_1 or l_10_1:find(":", 3, true) or l_10_1:find("\\.\\", 1, true) or l_10_1:find("\\..\\", 1, true) or l_10_1:find("\\\\", 1, true) or l_10_1:sub(-1) == "\\" then
    return nil
  end
  return l_10_1
end

local function l_0_9(l_11_0)
  return crypto.Sha256Buffer(l_11_0, 0, #l_11_0)
end

local function l_0_10(l_12_0, l_12_1)
  local l_12_2, l_12_3 = pcall(MpCommon.RollingQueueQueryKey, l_12_0, l_12_1)
  if not l_12_2 then
    l_0_7("QueueReadUnavailable")
    return nil
  end
  if l_12_2 and type(l_12_3) == "table" and type(l_12_3.value) == "string" then
    return l_12_3.value
  end
  return nil
end

local function l_0_11(l_13_0, l_13_1, l_13_2)
  if not pcall(MpCommon.RollingQueueCreate, l_13_0, l_0_1(), l_0_0(), 1) then
    l_0_7("QueueCreateFailed")
    return false
  end
  if not pcall(MpCommon.RollingQueueAppend, l_13_0, l_13_1, l_13_2, l_0_0()) then
    l_0_7("QueueAppendFailed")
    return false
  end
  if l_0_10(l_13_0, l_13_1) ~= l_13_2 then
    l_0_7("QueueWriteNotVerified")
    return false
  end
  return true
end

local function l_0_12()
  local l_14_0 = MpCommon.GetCurrentTimeT()
  if rmmAgeInteger(l_14_0) and 0 < l_14_0 then
    return l_14_0
  end
  return nil
end

local function l_0_13(l_15_0, l_15_1)
  if type(l_15_0) ~= "table" or l_15_0.matched ~= true or l_15_0.attribute ~= l_15_1 or type(l_15_0.timestamp) ~= "number" or l_15_0.timestamp - l_15_0.timestamp ~= 0 or l_15_0.timestamp % 1 ~= 0 or l_15_0.timestamp < 116444736000000000 then
    return nil
  end
  local l_15_2 = l_15_0.timestamp / 10000000
  l_15_2 = l_15_2 - l_15_2 % 1 - 11644473600
  local l_15_3 = l_0_12()
  if not l_15_3 or l_15_2 <= 0 or l_15_2 > l_15_3 or 60 < l_15_3 - l_15_2 then
    return nil
  end
  return l_15_2
end

local function l_0_14(l_16_0)
  if type(l_16_0) ~= "string" or 128 < #l_16_0 then
    return nil
  end
  local l_16_1, l_16_2 = l_16_0:match("^pid:(%d+),ProcessStart:(%x+)$")
  l_16_1 = tonumber(l_16_1)
  if not (l_16_1 and l_16_1 ~= 0 and not (4294967295 < l_16_1) and l_16_2) or 20 < #l_16_2 or not l_16_2:find("[1-9a-fA-F]") then
    return nil
  end
  return l_16_0
end

local function l_0_15(l_17_0, l_17_1, l_17_2)
  if type(l_17_0) ~= "string" or type(l_17_1) ~= "string" or type(l_17_2) ~= "string" then
    return nil
  end
  for l_17_3, l_17_4 in ipairs({
    l_17_0,
    l_17_1,
    l_17_2
  }) do
    if type(l_17_4) ~= "string" or l_17_4 == "" or l_17_4 == "-" or 256 < #l_17_4 or l_17_4:find("[%z%c;|]") then
      return nil
    end
  end
  l_17_0, l_17_1, l_17_2 = l_17_0:lower(), l_17_1:lower(), l_17_2:lower()
  local l_17_5, l_17_6 = l_17_0:match("^(%d+%.%d+%.%d+%.%d+):(%d+)$")
  if not l_17_5 then
    l_17_5, l_17_6 = l_17_0:match("^%[([%x:.%%]+)%]:(%d+)$")
  end
  if l_17_5 then
    l_17_6 = tonumber(l_17_6)
    if not l_17_6 or l_17_6 < 1 or 65535 < l_17_6 then
      return nil
    end
    l_17_0 = l_17_5
  elseif l_17_0:find("[%[%]]") or l_17_0:match("^%d+%.%d+%.%d+%.%d+:") then
    return nil
  end
  if l_17_0:sub(1, 7) == "::ffff:" and l_17_0:sub(8):match("^%d+%.%d+%.%d+%.%d+$") then
    l_17_0 = l_17_0:sub(8)
  end
  local l_17_7, l_17_8, l_17_9, l_17_10 = l_17_0:match("^(%d+)%.(%d+)%.(%d+)%.(%d+)$")
  if l_17_7 then
    l_17_7, l_17_8, l_17_9, l_17_10 = tonumber(l_17_7), tonumber(l_17_8), tonumber(l_17_9), tonumber(l_17_10)
    if 255 < l_17_7 or 255 < l_17_8 or 255 < l_17_9 or 255 < l_17_10 then
      return nil
    end
    l_17_0 = string.format("%d.%d.%d.%d", l_17_7, l_17_8, l_17_9, l_17_10)
  end
  if not (l_17_0:find("%S") and l_17_1:find("%S") and l_17_2:find("%S")) or l_17_0 == "0.0.0.0" or l_17_0:sub(1, 4) == "127." or l_17_0 == "::1" or l_17_0:sub(1, 11) == "::ffff:127." or l_17_1 == "nt authority" and l_17_2 == "anonymous logon" then
    return nil
  end
  return l_0_9(l_17_0 .. "\000" .. l_17_1 .. "\000" .. l_17_2)
end

local function l_0_16(l_18_0)
  local l_18_1 = sysio.GetFileLastWriteTime(l_18_0)
  local l_18_2 = sysio.GetFileSize(l_18_0)
  if not rmmAgeInteger(l_18_2) or l_18_2 <= 0 or l_18_2 > l_0_2() or type(l_18_1) ~= "number" or l_18_1 - l_18_1 ~= 0 or l_18_1 <= 0 or l_18_1 % 1 ~= 0 then
    return nil
  end
  return string.format("%.0f", l_18_1), l_18_2
end

local function l_0_17(l_19_0, l_19_1)
  if type(l_19_0) ~= "string" then
    return nil
  end
  local l_19_2, l_19_3, l_19_4, l_19_5, l_19_6, l_19_7, l_19_8, l_19_9 = l_19_0:match("^(%d+):(%d+):([^:]+):(%d+):(%x+):([01]):(%d+):([%x-]+)$")
  l_19_2, l_19_3, l_19_5, l_19_8 = tonumber(l_19_2), tonumber(l_19_3), tonumber(l_19_5), tonumber(l_19_8)
  local l_19_10 = tonumber(l_19_4)
  if not (rmmAgeInteger(l_19_2) and rmmAgeInteger(l_19_3) and not (l_19_3 < l_19_2) and not (l_19_1 < l_19_3) and not (l_19_1 - l_19_3 > l_0_0()) and rmmAgeInteger(l_19_5) and l_19_5 ~= 0 and not (l_19_5 > l_0_2()) and l_19_10 and not (l_19_10 <= 0) and l_19_10 - l_19_10 == 0 and l_19_10 % 1 == 0 and #l_19_6 == 64 and rmmAgeInteger(l_19_8)) or l_19_3 < l_19_8 or l_19_8 ~= 0 and (#l_19_9 ~= 64 or l_19_1 - l_19_8 > l_0_0()) or l_19_8 == 0 and l_19_9 ~= "-" then
    return nil
  end
  return {
    created = l_19_2,
    captured = l_19_3,
    written = l_19_4,
    size = l_19_5,
    digest = l_19_6,
    unsigned = l_19_7,
    dropped = l_19_8,
    identity = l_19_9
  }
end

local function l_0_18(l_20_0, l_20_1)
  local l_20_2 = l_0_17(l_0_10(l_0_3(), l_0_9(l_20_0)), l_20_1)
  if not l_20_2 then
    return nil
  end
  local l_20_3, l_20_4 = l_0_16(l_20_0)
  if l_20_3 ~= l_20_2.written or l_20_4 ~= l_20_2.size then
    return nil
  end
  local l_20_5 = sysio.ReadFile(l_20_0, 0, l_20_4)
  if type(l_20_5) ~= "string" or #l_20_5 ~= l_20_4 or l_0_9(l_20_5) ~= l_20_2.digest then
    return nil
  end
  local l_20_6, l_20_7 = l_0_16(l_20_0)
  if l_20_6 ~= l_20_3 or l_20_7 ~= l_20_4 then
    return nil
  end
  return l_20_2
end

function Infrastructure_ObserveSmbDllFile()
  local l_21_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
  if l_21_0 ~= mp.SCANREASON_ONOPEN and l_21_0 ~= mp.SCANREASON_ONMODIFIEDHANDLECLOSE then
    return mp.CLEAN
  end
  mp.set_mpattribute("MpDisableCaching")
  local l_21_1 = l_0_12()
  local l_21_2 = l_0_8(mp.getfilename(mp.FILEPATH_QUERY_FULL))
  if not l_21_1 or not l_21_2 then
    return mp.CLEAN
  end
  local l_21_4 = mp.get_mpattribute("BM_MZ_DLL") == true
  if not l_21_4 and mp.get_mpattribute("pea_isexe") ~= true then
    return mp.CLEAN
  end
  local l_21_5 = l_0_9(l_21_2)
  local l_21_6 = l_0_17(l_0_10(l_0_3(), l_21_5), l_21_1)
  if l_21_4 and l_21_0 == mp.SCANREASON_ONOPEN and (not l_21_6 or l_21_6.dropped == 0) then
    return mp.CLEAN
  end
  if not l_21_4 and (l_21_0 ~= mp.SCANREASON_ONOPEN or mp.get_contextdata(mp.CONTEXT_DATA_OPEN_CREATEPROCESS_HINT) ~= true) then
    return mp.CLEAN
  end
  local l_21_7
  if l_21_4 and l_21_0 == mp.SCANREASON_ONMODIFIEDHANDLECLOSE and mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_ID) == 4 then
    l_21_7 = l_0_15(mp.get_contextdata(mp.CONTEXT_DATA_REMOTE_SESSION_IP), mp.get_contextdata(mp.CONTEXT_DATA_REMOTE_SESSION_DOMAINNAME), mp.get_contextdata(mp.CONTEXT_DATA_REMOTE_SESSION_USERNAME))
  end
  if not l_0_11(l_0_3(), l_21_5, "invalid") then
    return mp.CLEAN
  end
  if l_21_4 and l_21_0 == mp.SCANREASON_ONMODIFIEDHANDLECLOSE and not l_21_7 then
    return mp.CLEAN
  end
  local l_21_8, l_21_9 = l_0_16(l_21_2)
  if not l_21_8 then
    return mp.CLEAN
  end
  local l_21_10 = mp.get_contextdata(mp.CONTEXT_DATA_FILE_AGE)
  local l_21_11 = 0
  if rmmAgeInteger(l_21_10) and l_21_1 > l_21_10 then
    l_21_11 = l_21_1 - l_21_10
  end
  mp.readprotection(false)
  local l_21_12, l_21_13 = pcall(mp.readfile, 0, l_21_9)
  mp.readprotection(true)
  if not l_21_12 or type(l_21_13) ~= "string" or #l_21_13 ~= l_21_9 then
    l_0_7("ScanReadUnavailable")
    return mp.CLEAN
  end
  local l_21_14 = l_0_9(l_21_13)
  local l_21_15, l_21_16 = l_0_16(l_21_2)
  if l_21_15 ~= l_21_8 or l_21_16 ~= l_21_9 then
    return mp.CLEAN
  end
  local l_21_17 = "0"
  if l_21_4 and mp.get_mpattribute("Lua:TopLevelUnsigned") == true then
    local l_21_18, l_21_19 = pcall(mp.IsTrustedFile, true, false)
    if not l_21_18 then
      l_0_7("TrustCheckUnavailable")
    end
    if l_21_18 and l_21_19 == false and mp.get_mpattribute("MpTrustChecked") == true and mp.get_mpattribute("MpTrustCheck_NotDigitallySigned") == true and mp.get_mpattribute("MpTrustCheck_CatalogSigned") ~= true and mp.get_mpattribute("MpTrustCheck_TrustedViaCodeIntegrity") ~= true and mp.get_mpattribute("MpTrustCheck_HasValidSignature") ~= true and mp.get_mpattribute("MpTrustCheck_HasInvalidSignature") ~= true and mp.get_mpattribute("MpTrustCheck_HasUnsupportedSignature") ~= true and mp.get_mpattribute("MpTrustCheck_Corrupt") ~= true then
      l_21_17 = "1"
    end
  end
  local l_21_20 = 0
  local l_21_21 = "-"
  local l_21_22 = false
  local l_21_24 = l_21_6 and (l_21_6.created == l_21_11 or 0 < l_21_6.created and 0 < l_21_11 and l_21_6.created - l_21_11 >= -1 and l_21_6.created - l_21_11 <= 1)
  if l_21_6 and l_21_6.digest == l_21_14 and l_21_6.written == l_21_8 and l_21_6.size == l_21_9 and l_21_24 and l_21_0 == mp.SCANREASON_ONOPEN then
    l_21_11 = l_21_6.created
    l_21_20, l_21_21 = l_21_6.dropped, l_21_6.identity
  end
  if l_21_7 then
    l_21_20, l_21_21, l_21_22 = l_21_1, l_21_7, true
  end
  local l_21_25 = string.format("%.0f:%.0f:%s:%.0f:%s:%s:%.0f:%s", l_21_11, l_21_1, l_21_8, l_21_9, l_21_14, l_21_17, l_21_20, l_21_21)
  if not l_0_11(l_0_3(), l_21_5, l_21_25) then
    return mp.CLEAN
  end
  if l_21_22 then
    mp.set_mpattribute("Lua:SmbDllStaged")
    if l_21_2:match("([^\\]+)$") == "utilsdll.dll" or l_21_17 == "1" and 0 < l_21_11 and l_21_1 - l_21_11 <= 300 then
      return mp.INFECTED
    end
  end
  return mp.CLEAN
end

function Infrastructure_ObserveSmbDllLogon(l_22_0)
  local l_22_1 = l_0_13(l_22_0, 16484)
  if not l_22_1 or type(l_22_0.utf8p1) ~= "string" or #l_22_0.utf8p1 > 512 or type(l_22_0.utf8p2) ~= "string" or #l_22_0.utf8p2 > 4096 then
    return mp.CLEAN
  end
  local l_22_2 = {}
  for l_22_3, l_22_4 in (l_22_0.utf8p2 .. ";"):gmatch("([^;:]+):([^;]*);") do
    l_22_3 = l_22_3:lower()
    if l_22_2[l_22_3] ~= nil then
      return mp.CLEAN
    end
    l_22_2[l_22_3] = l_22_4
  end
  if l_22_2.lt ~= "3" then
    return mp.CLEAN
  end
  local l_22_5 = l_0_15(l_22_0.utf8p1:match("^[Ii][Pp]:([^;]+)$"), l_22_2.tdn, l_22_2.tn)
  if not l_22_5 then
    return mp.CLEAN
  end
  local l_22_6 = {}
  local l_22_7 = 0
  local l_22_8 = l_0_10(l_0_6(), l_22_5)
  if l_22_8 and #l_22_8 <= 128 and l_22_8:match("^%d[%d,]*$") then
    for l_22_9 in l_22_8:gmatch("%d+") do
      local l_22_10 = tonumber(l_22_9)
      l_22_7 = l_22_7 + 1
      if 8 < l_22_7 then
        return mp.CLEAN
      end
      if rmmAgeInteger(l_22_10) and 0 < l_22_10 and l_22_10 ~= l_22_1 and l_22_1 >= l_22_10 and l_22_1 - l_22_10 <= l_0_0() then
        l_22_6[#l_22_6 + 1] = l_22_10
      end
    end
  end
  if #l_22_6 == 8 then
    table.remove(l_22_6, 1)
  end
  l_22_6[#l_22_6 + 1] = l_22_1
  l_0_11(l_0_6(), l_22_5, table.concat(l_22_6, ","))
  return mp.CLEAN
end

function Infrastructure_ObserveSmbDllProcess(l_23_0)
  local l_23_1 = l_0_13(l_23_0, 16401)
  if not l_23_1 then
    return mp.CLEAN
  end
  local l_23_2 = l_0_8(l_23_0.utf8p1)
  local l_23_3 = bm.get_current_process_startup_info()
  if not (l_23_2 and type(l_23_3) == "table" and l_0_14(l_23_3.ppid)) or l_0_8(bm.get_imagepath()) ~= l_23_2 then
    return mp.CLEAN
  end
  if l_23_2:match("([^\\]+)$") == "forticlientconsole.exe" then
    l_0_11(l_0_5(), l_23_3.ppid, string.format("%.0f:%s", l_23_1, l_0_9(l_23_2)))
    return mp.CLEAN
  end
  if l_23_3.integrity_level ~= MpCommon.SECURITY_MANDATORY_HIGH_RID and l_23_3.integrity_level ~= 16384 then
    return mp.CLEAN
  end
  local l_23_4 = l_0_8(MpCommon.ExpandEnvironmentVariables("%windir%"))
  if not l_23_4 then
    return mp.CLEAN
  end
  local l_23_5 = l_23_2:match("([^\\]+)$")
  if l_23_5 ~= "wsmprovhost.exe" and l_23_5 ~= "winrshost.exe" then
    return mp.CLEAN
  end
  if l_23_2 ~= l_23_4 .. "\\system32\\" .. l_23_5 and l_23_2 ~= l_23_4 .. "\\syswow64\\" .. l_23_5 then
    return mp.CLEAN
  end
  l_0_11(l_0_4(), l_23_3.ppid, string.format("%.0f:%s", l_23_1, l_0_9(l_23_2)))
  return mp.CLEAN
end

local function l_0_19(l_24_0, l_24_1, l_24_2)
  local l_24_3 = l_0_10(l_0_6(), l_24_0)
  if not l_24_3 or 128 < #l_24_3 or not l_24_3:match("^%d[%d,]*$") then
    return false
  end
  local l_24_4 = 0
  local l_24_5 = false
  local l_24_6 = {}
  for l_24_7 in l_24_3:gmatch("%d+") do
    l_24_4 = l_24_4 + 1
    if 8 < l_24_4 then
      return false
    end
    local l_24_8 = tonumber(l_24_7)
    if not rmmAgeInteger(l_24_8) or l_24_8 <= 0 then
      return false
    end
    l_24_6[l_24_4] = string.format("%.0f", l_24_8)
    if l_24_1 <= l_24_8 and l_24_2 >= l_24_8 then
      l_24_5 = true
    end
  end
  return l_24_5 and table.concat(l_24_6, ",") == l_24_3
end

function Infrastructure_ReportSmbDllLoad(l_25_0, l_25_1)
  local l_25_2 = l_0_13(l_25_0, 16404)
  if not l_25_2 then
    return mp.CLEAN
  end
  local l_25_3 = l_0_8(l_25_0.utf8p1)
  local l_25_4 = l_0_12()
  if not (l_25_4 and l_25_3) or l_25_3:sub(-4) ~= ".dll" then
    return mp.CLEAN
  end
  local l_25_5 = l_0_18(l_25_3, l_25_4)
  if not l_25_5 or l_25_2 < l_25_5.captured or l_25_5.dropped == 0 or l_25_2 < l_25_5.dropped then
    return mp.CLEAN
  end
  if l_25_1 and l_25_3:match("([^\\]+)$") ~= "utilsdll.dll" then
    return mp.CLEAN
  end
  if not l_25_1 and (l_25_5.unsigned ~= "1" or l_25_5.created == 0 or l_25_5.created > l_25_5.dropped or l_25_5.dropped - l_25_5.created > 300 or l_25_2 - l_25_5.created > l_0_0()) then
    return mp.CLEAN
  end
  local l_25_6 = bm.get_current_process_startup_info()
  if type(l_25_6) ~= "table" then
    return mp.CLEAN
  end
  local l_25_7 = l_0_14(l_25_6.ppid)
  local l_25_8 = l_0_8(bm.get_imagepath())
  local l_25_9, l_25_10, l_25_11
  local l_25_12 = {}
  for l_25_13 = 0, 16 do
    if not (l_25_7 and l_25_8) or l_25_12[l_25_7] then
      return mp.CLEAN
    end
    l_25_12[l_25_7] = true
    if l_25_13 == 0 and not l_25_1 then
      local l_25_14 = l_0_18(l_25_8, l_25_4)
      if not l_25_14 or l_25_2 < l_25_14.captured or l_25_14.created == 0 or l_25_14.created + 1 >= l_25_5.created then
        return mp.CLEAN
      end
    end
    if l_25_1 and l_25_8:match("([^\\]+)$") == "forticlientconsole.exe" then
      local l_25_15 = l_0_10(l_0_5(), l_25_7)
      if l_25_15 then
        local l_25_16, l_25_17 = l_25_15:match("^(%d+):(%x+)$")
        l_25_16 = tonumber(l_25_16)
        if l_25_16 and l_25_16 >= l_25_5.dropped and l_25_2 >= l_25_16 and l_25_17 == l_0_9(l_25_8) then
          l_25_9 = l_25_16
        end
      end
    end
    local l_25_18 = l_0_10(l_0_4(), l_25_7)
    if l_25_18 then
      local l_25_19, l_25_20 = l_25_18:match("^(%d+):(%x+)$")
      l_25_19 = tonumber(l_25_19)
      if not l_25_19 or l_25_19 < l_25_5.dropped or l_25_2 < l_25_19 or l_25_2 - l_25_19 > l_0_0() or l_25_20 ~= l_0_9(l_25_8) then
        return mp.CLEAN
      end
      l_25_10, l_25_11 = l_25_19, l_25_13
      break
    end
    local l_25_21, l_25_22 = pcall(mp.GetParentProcInfo, l_25_7)
    if not l_25_21 or type(l_25_22) ~= "table" then
      return mp.CLEAN
    end
    l_25_7, l_25_8 = l_0_14(l_25_22.ppid), l_0_8(l_25_22.image_path)
  end
  if not l_25_10 or l_25_11 == 0 or l_25_1 and (not l_25_9 or l_25_10 > l_25_9) or not l_0_19(l_25_5.identity, l_25_5.dropped, l_25_10 + 1) then
    return mp.CLEAN
  end
  bm.add_related_string("SmbDllSideLoadEvidence", string.format("%s|%.0f|%.0f|%d", l_25_1 and "FortiSequence" or "UnsignedOlderImage", l_25_2 - l_25_5.dropped, l_25_5.created, l_25_11), bm.RelatedStringBMReport)
  return mp.INFECTED
end
