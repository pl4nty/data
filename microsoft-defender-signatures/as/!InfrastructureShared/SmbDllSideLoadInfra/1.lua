-- Threat: !InfrastructureShared
-- Name: SmbDllSideLoadInfra
-- Type: 1
-- Includes: FileCreationMetadataInfra

function Infrastructure_IsSmbDllCohortEnabled()
  local l_1_0 = versioning.GetOrgID()
  
  if type(l_1_0) == "string" and string.lower(l_1_0) == "73284de8-51d8-4472-a3a4-7d73a30b7aef" then
    return true
  end
  return versioning.IsSampled(100000, false, false, false) == true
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
  return "SmbDllFiles_v2"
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
  local l_13_3, l_13_4 = pcall(MpCommon.RollingQueueCreate, l_13_0, l_0_1(), l_0_0(), 1)
  if not l_13_3 or l_13_4 == false then
    l_0_7("QueueCreateFailed")
    return false
  end
  l_13_3, l_13_4 = pcall(MpCommon.RollingQueueAppend, l_13_0, l_13_1, l_13_2, l_0_0())
  if not l_13_3 or l_13_4 == false then
    l_0_7("QueueAppendFailed")
    return false
  end
  if l_0_10(l_13_0, l_13_1) ~= l_13_2 then
    l_0_7("QueueWriteNotVerified")
    return false
  end
  return true
end

local function l_0_12(l_14_0)
  local l_14_1 = "SmbDllReported_v1"
  local l_14_2 = l_0_0()
  local l_14_3, l_14_4 = pcall(MpCommon.RollingQueueCreate, l_14_1, l_0_1(), l_14_2, 1)
  if not l_14_3 or l_14_4 == false then
    l_0_7("QueueCreateFailed")
    return false
  end
  local l_14_5, l_14_6 = pcall(MpCommon.RollingQueueQueryKey, l_14_1, l_14_0)
  if not l_14_5 then
    l_0_7("QueueReadUnavailable")
    return false
  end
  if l_14_6 ~= nil then
    return false
  end
  local l_14_7, l_14_8 = pcall(MpCommon.RollingQueueCount, l_14_1)
  local l_14_9, l_14_10 = pcall(MpCommon.RollingQueueCapacity, l_14_1)
  if not (l_14_7 and l_14_9 and rmmAgeInteger(l_14_8) and rmmAgeInteger(l_14_10)) or l_14_8 < 0 or l_14_8 >= l_14_10 then
    l_0_7("ReportQueueUnavailableOrFull")
    return false
  end
  local l_14_11, l_14_12 = pcall(MpCommon.RollingQueueAppend, l_14_1, l_14_0, "1", l_14_2)
  if not l_14_11 or l_14_12 == false then
    l_0_7("QueueAppendFailed")
    return false
  end
  if l_0_10(l_14_1, l_14_0) ~= "1" then
    l_0_7("QueueWriteNotVerified")
    return false
  end
  return true
end

local function l_0_13()
  local l_15_0 = MpCommon.GetCurrentTimeT()
  if rmmAgeInteger(l_15_0) and 0 < l_15_0 then
    return l_15_0
  end
  return nil
end

local function l_0_14(l_16_0, l_16_1)
  if type(l_16_0) ~= "table" or l_16_0.matched ~= true or l_16_0.attribute ~= l_16_1 or type(l_16_0.timestamp) ~= "number" or l_16_0.timestamp - l_16_0.timestamp ~= 0 or l_16_0.timestamp % 1 ~= 0 or l_16_0.timestamp < 116444736000000000 then
    return nil
  end
  local l_16_2 = l_16_0.timestamp / 10000000
  l_16_2 = l_16_2 - l_16_2 % 1 - 11644473600
  local l_16_3 = l_0_13()
  if not l_16_3 or l_16_2 <= 0 or l_16_2 > l_16_3 or 60 < l_16_3 - l_16_2 then
    return nil
  end
  return l_16_2
end

local function l_0_15(l_17_0)
  if type(l_17_0) ~= "string" or 128 < #l_17_0 then
    return nil
  end
  local l_17_1, l_17_2 = l_17_0:match("^pid:(%d+),ProcessStart:(%x+)$")
  l_17_1 = tonumber(l_17_1)
  if not (l_17_1 and l_17_1 ~= 0 and not (4294967295 < l_17_1) and l_17_2) or 20 < #l_17_2 or not l_17_2:find("[1-9a-fA-F]") then
    return nil
  end
  return l_17_0
end

local function l_0_16(l_18_0, l_18_1, l_18_2)
  if type(l_18_0) ~= "string" or type(l_18_1) ~= "string" or type(l_18_2) ~= "string" then
    return nil
  end
  for l_18_3, l_18_4 in ipairs({
    l_18_0,
    l_18_1,
    l_18_2
  }) do
    if type(l_18_4) ~= "string" or l_18_4 == "" or l_18_4 == "-" or 256 < #l_18_4 or l_18_4:find("[%z%c;|]") then
      return nil
    end
  end
  l_18_0, l_18_1, l_18_2 = l_18_0:lower(), l_18_1:lower(), l_18_2:lower()
  local l_18_5, l_18_6 = l_18_0:match("^(%d+%.%d+%.%d+%.%d+):(%d+)$")
  if not l_18_5 then
    l_18_5, l_18_6 = l_18_0:match("^%[([%x:.%%]+)%]:(%d+)$")
  end
  if l_18_5 then
    l_18_6 = tonumber(l_18_6)
    if not l_18_6 or l_18_6 < 1 or 65535 < l_18_6 then
      return nil
    end
    l_18_0 = l_18_5
  elseif l_18_0:find("[%[%]]") or l_18_0:match("^%d+%.%d+%.%d+%.%d+:") then
    return nil
  end
  if l_18_0:sub(1, 7) == "::ffff:" and l_18_0:sub(8):match("^%d+%.%d+%.%d+%.%d+$") then
    l_18_0 = l_18_0:sub(8)
  end
  local l_18_7, l_18_8, l_18_9, l_18_10 = l_18_0:match("^(%d+)%.(%d+)%.(%d+)%.(%d+)$")
  if l_18_7 then
    l_18_7, l_18_8, l_18_9, l_18_10 = tonumber(l_18_7), tonumber(l_18_8), tonumber(l_18_9), tonumber(l_18_10)
    if 255 < l_18_7 or 255 < l_18_8 or 255 < l_18_9 or 255 < l_18_10 then
      return nil
    end
    l_18_0 = string.format("%d.%d.%d.%d", l_18_7, l_18_8, l_18_9, l_18_10)
  end
  if not (l_18_0:find("%S") and l_18_1:find("%S") and l_18_2:find("%S")) or l_18_0 == "0.0.0.0" or l_18_0:sub(1, 4) == "127." or l_18_0 == "::1" or l_18_0:sub(1, 11) == "::ffff:127." or l_18_1 == "nt authority" and l_18_2 == "anonymous logon" then
    return nil
  end
  return l_0_9(l_18_0 .. "\000" .. l_18_1 .. "\000" .. l_18_2)
end

local function l_0_17(l_19_0)
  local l_19_1 = sysio.GetFileLastWriteTime(l_19_0)
  local l_19_2 = sysio.GetFileSize(l_19_0)
  if not rmmAgeInteger(l_19_2) or l_19_2 <= 0 or l_19_2 > l_0_2() or type(l_19_1) ~= "number" or l_19_1 - l_19_1 ~= 0 or l_19_1 <= 0 or l_19_1 % 1 ~= 0 then
    return nil
  end
  return string.format("%.0f", l_19_1), l_19_2
end

local function l_0_18(l_20_0, l_20_1)
  if type(l_20_0) ~= "string" then
    return nil
  end
  local l_20_2, l_20_3, l_20_4, l_20_5, l_20_6, l_20_7, l_20_8, l_20_9 = l_20_0:match("^(%d+):(%d+):([^:]+):(%d+):(%x+):([01]):(%d+):([%x-]+)$")
  l_20_2, l_20_3, l_20_5, l_20_8 = tonumber(l_20_2), tonumber(l_20_3), tonumber(l_20_5), tonumber(l_20_8)
  local l_20_10 = tonumber(l_20_4)
  if not (rmmAgeInteger(l_20_2) and rmmAgeInteger(l_20_3) and not (l_20_3 < l_20_2) and not (l_20_1 < l_20_3) and not (l_20_1 - l_20_3 > l_0_0()) and rmmAgeInteger(l_20_5) and l_20_5 ~= 0 and not (l_20_5 > l_0_2()) and l_20_10 and not (l_20_10 <= 0) and l_20_10 - l_20_10 == 0 and l_20_10 % 1 == 0 and #l_20_6 == 64 and rmmAgeInteger(l_20_8)) or l_20_3 < l_20_8 or l_20_8 ~= 0 and (#l_20_9 ~= 64 or l_20_1 - l_20_8 > l_0_0()) or l_20_8 == 0 and l_20_9 ~= "-" then
    return nil
  end
  return {
    created = l_20_2,
    captured = l_20_3,
    written = l_20_4,
    size = l_20_5,
    digest = l_20_6,
    unsigned = l_20_7,
    dropped = l_20_8,
    identity = l_20_9
  }
end

local function l_0_19(l_21_0, l_21_1)
  local l_21_2 = l_0_18(l_0_10(l_0_3(), l_0_9(l_21_0)), l_21_1)
  if not l_21_2 then
    return nil
  end
  local l_21_3, l_21_4 = l_0_17(l_21_0)
  if l_21_3 ~= l_21_2.written or l_21_4 ~= l_21_2.size then
    return nil
  end
  local l_21_5 = sysio.ReadFile(l_21_0, 0, l_21_4)
  if type(l_21_5) ~= "string" or #l_21_5 ~= l_21_4 or l_0_9(l_21_5) ~= l_21_2.digest then
    return nil
  end
  local l_21_6, l_21_7 = l_0_17(l_21_0)
  if l_21_6 ~= l_21_3 or l_21_7 ~= l_21_4 then
    return nil
  end
  return l_21_2
end

function Infrastructure_ObserveSmbDllFile()
  local l_22_0 = mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON)
  local l_22_2 = l_22_0 == mp.SCANREASON_ONMODIFIEDHANDLECLOSE
  if not l_22_2 and l_22_0 ~= mp.SCANREASON_ONOPEN then
    return mp.CLEAN
  end
  local l_22_4 = mp.get_mpattribute("BM_MZ_DLL") == true
  if not l_22_2 and (l_22_4 or mp.get_contextdata(mp.CONTEXT_DATA_OPEN_CREATEPROCESS_HINT) ~= true) then
    return mp.CLEAN
  end
  if not l_22_4 and mp.get_mpattribute("pea_isexe") ~= true then
    return mp.CLEAN
  end
  local l_22_5 = l_0_13()
  local l_22_6 = l_0_8(mp.getfilename(mp.FILEPATH_QUERY_FULL))
  if not l_22_5 or not l_22_6 then
    return mp.CLEAN
  end
  local l_22_7 = l_22_6:match("^(.*)\\[^\\]+$")
  if not l_22_7 then
    return mp.CLEAN
  end
  local l_22_8 = "SmbDllStageDirs_v1"
  if not l_22_2 then
    local l_22_9 = tonumber(l_0_10(l_22_8, l_0_9(l_22_7)))
    if not rmmAgeInteger(l_22_9) or l_22_9 <= 0 or l_22_5 < l_22_9 or l_22_5 - l_22_9 > l_0_0() then
      return mp.CLEAN
    end
  end
  local l_22_10 = l_0_9(l_22_6)
  local l_22_11 = l_0_18(l_0_10(l_0_3(), l_22_10), l_22_5)
  local l_22_12
  if l_22_4 and l_22_2 and mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_ID) == 4 then
    l_22_12 = l_0_16(mp.get_contextdata(mp.CONTEXT_DATA_REMOTE_SESSION_IP), mp.get_contextdata(mp.CONTEXT_DATA_REMOTE_SESSION_DOMAINNAME), mp.get_contextdata(mp.CONTEXT_DATA_REMOTE_SESSION_USERNAME))
  end
  if l_22_2 then
    if (l_22_11 or l_22_12) and not l_0_11(l_0_3(), l_22_10, "invalid") then
      return mp.CLEAN
    end
    if not l_22_12 then
      return mp.CLEAN
    end
  end
  local l_22_14 = l_22_12 and l_22_6:match("([^\\]+)$") == "utilsdll.dll"
  local l_22_15 = "0"
  if l_22_12 and not l_22_14 then
    local l_22_16 = l_22_6:lower()
    if l_22_16:sub(-4) ~= ".dll" then
      return mp.CLEAN
    end
    if l_22_16:find("\\[^\\]*backup[^\\]*\\") or l_22_16:find("\\windows\\btexecservice", 1, true) or l_22_16:find("\\windows\\rbexecservice", 1, true) then
      return mp.CLEAN
    end
    if mp.get_mpattribute("Lua:TopLevelUnsigned") ~= true then
      return mp.CLEAN
    end
    local l_22_17, l_22_18 = pcall(mp.IsKnownFriendlyFile, l_22_6, true, false)
    if not l_22_17 or l_22_18 == true then
      return mp.CLEAN
    end
    local l_22_19, l_22_20 = pcall(mp.IsTrustedFile, true, false)
    if not l_22_19 then
      l_0_7("TrustCheckUnavailable")
      return mp.CLEAN
    end
    if l_22_20 ~= false or mp.get_mpattribute("MpTrustChecked") ~= true or mp.get_mpattribute("MpTrustCheck_NotDigitallySigned") ~= true then
      return mp.CLEAN
    end
    for l_22_21, l_22_22 in ipairs({
      "MpTrustCheck_CatalogSigned",
      "MpTrustCheck_TrustedViaCodeIntegrity",
      "MpTrustCheck_HasValidSignature",
      "MpTrustCheck_HasInvalidSignature",
      "MpTrustCheck_HasUnsupportedSignature",
      "MpTrustCheck_Corrupt"
    }) do
      if mp.get_mpattribute(l_22_22) == true then
        return mp.CLEAN
      end
    end
    l_22_15 = "1"
  end
  local l_22_23, l_22_24 = l_0_17(l_22_6)
  if not l_22_23 then
    return mp.CLEAN
  end
  local l_22_25 = mp.get_contextdata(mp.CONTEXT_DATA_FILE_AGE)
  local l_22_26 = 0
  if rmmAgeInteger(l_22_25) and l_22_5 > l_22_25 then
    l_22_26 = l_22_5 - l_22_25
  end
  if not l_22_14 and (l_22_26 == 0 or l_22_12 and 300 < l_22_25) then
    return mp.CLEAN
  end
  if not l_22_2 and l_22_11 and l_22_11.dropped == 0 and 0 < l_22_26 and 0 < l_22_11.created and l_22_11.created >= l_22_26 - 1 and l_22_11.created <= l_22_26 + 1 and l_22_11.written == l_22_23 and l_22_11.size == l_22_24 then
    return mp.CLEAN
  end
  if not l_22_2 and l_22_11 and not l_0_11(l_0_3(), l_22_10, "invalid") then
    return mp.CLEAN
  end
  mp.readprotection(false)
  local l_22_27, l_22_28 = pcall(mp.readfile, 0, l_22_24)
  mp.readprotection(true)
  if not l_22_27 or type(l_22_28) ~= "string" or #l_22_28 ~= l_22_24 then
    l_0_7("ScanReadUnavailable")
    return mp.CLEAN
  end
  local l_22_29 = l_0_9(l_22_28)
  local l_22_30, l_22_31 = l_0_17(l_22_6)
  if l_22_30 ~= l_22_23 or l_22_31 ~= l_22_24 then
    return mp.CLEAN
  end
  if l_22_14 and mp.get_mpattribute("Lua:TopLevelUnsigned") == true then
    local l_22_32, l_22_33 = pcall(mp.IsTrustedFile, true, false)
    if not l_22_32 then
      l_0_7("TrustCheckUnavailable")
    end
    if l_22_32 and l_22_33 == false and mp.get_mpattribute("MpTrustChecked") == true and mp.get_mpattribute("MpTrustCheck_NotDigitallySigned") == true and mp.get_mpattribute("MpTrustCheck_CatalogSigned") ~= true and mp.get_mpattribute("MpTrustCheck_TrustedViaCodeIntegrity") ~= true and mp.get_mpattribute("MpTrustCheck_HasValidSignature") ~= true and mp.get_mpattribute("MpTrustCheck_HasInvalidSignature") ~= true and mp.get_mpattribute("MpTrustCheck_HasUnsupportedSignature") ~= true and mp.get_mpattribute("MpTrustCheck_Corrupt") ~= true then
      l_22_15 = "1"
    end
  end
  local l_22_34 = 0
  local l_22_35 = "-"
  local l_22_37 = l_22_11 and l_22_11.dropped ~= 0 and l_22_11.digest == l_22_29 and l_22_11.size == l_22_24
  if l_22_12 then
    l_22_34, l_22_35 = l_22_5, l_22_12
  end
  local l_22_38 = string.format("%.0f:%.0f:%s:%.0f:%s:%s:%.0f:%s", l_22_26, l_22_5, l_22_23, l_22_24, l_22_29, l_22_15, l_22_34, l_22_35)
  if not l_0_11(l_0_3(), l_22_10, l_22_38) then
    return mp.CLEAN
  end
  local l_22_40 = l_22_12 and l_22_15 == "1" and 0 < l_22_26 and l_22_5 - l_22_26 <= 300
  if l_22_40 then
    l_0_11(l_22_8, l_0_9(l_22_7), tostring(l_22_5))
  end
  if l_22_12 and not l_22_37 then
    mp.set_mpattribute("Lua:SmbDllStaged")
    if l_22_14 or l_22_40 then
      return mp.INFECTED
    end
  end
  return mp.CLEAN
end

function Infrastructure_ObserveSmbDllLogon(l_23_0)
  local l_23_1 = l_0_14(l_23_0, 16484)
  if not l_23_1 or type(l_23_0.utf8p1) ~= "string" or #l_23_0.utf8p1 > 512 or type(l_23_0.utf8p2) ~= "string" or #l_23_0.utf8p2 > 4096 then
    return mp.CLEAN
  end
  local l_23_2 = {}
  for l_23_3, l_23_4 in (l_23_0.utf8p2 .. ";"):gmatch("([^;:]+):([^;]*);") do
    l_23_3 = l_23_3:lower()
    if l_23_2[l_23_3] ~= nil then
      return mp.CLEAN
    end
    l_23_2[l_23_3] = l_23_4
  end
  if l_23_2.lt ~= "3" then
    return mp.CLEAN
  end
  local l_23_5 = l_0_16(l_23_0.utf8p1:match("^[Ii][Pp]:([^;]+)$"), l_23_2.tdn, l_23_2.tn)
  if not l_23_5 then
    return mp.CLEAN
  end
  local l_23_6 = {}
  local l_23_7 = 0
  local l_23_8 = l_0_10(l_0_6(), l_23_5)
  if l_23_8 and #l_23_8 <= 128 and l_23_8:match("^%d[%d,]*$") then
    for l_23_9 in l_23_8:gmatch("%d+") do
      local l_23_10 = tonumber(l_23_9)
      l_23_7 = l_23_7 + 1
      if 8 < l_23_7 then
        return mp.CLEAN
      end
      if rmmAgeInteger(l_23_10) and 0 < l_23_10 and l_23_10 ~= l_23_1 and l_23_1 >= l_23_10 and l_23_1 - l_23_10 <= l_0_0() then
        l_23_6[#l_23_6 + 1] = l_23_10
      end
    end
  end
  if #l_23_6 == 8 then
    table.remove(l_23_6, 1)
  end
  l_23_6[#l_23_6 + 1] = l_23_1
  l_0_11(l_0_6(), l_23_5, table.concat(l_23_6, ","))
  return mp.CLEAN
end

function Infrastructure_ObserveSmbDllProcess(l_24_0)
  local l_24_1 = l_0_14(l_24_0, 16401)
  if not l_24_1 then
    return mp.CLEAN
  end
  local l_24_2 = l_0_8(l_24_0.utf8p1)
  local l_24_3 = bm.get_current_process_startup_info()
  if not (l_24_2 and type(l_24_3) == "table" and l_0_15(l_24_3.ppid)) or l_0_8(bm.get_imagepath()) ~= l_24_2 then
    return mp.CLEAN
  end
  if l_24_2:match("([^\\]+)$") == "forticlientconsole.exe" then
    l_0_11(l_0_5(), l_24_3.ppid, string.format("%.0f:%s", l_24_1, l_0_9(l_24_2)))
    return mp.CLEAN
  end
  if l_24_3.integrity_level ~= MpCommon.SECURITY_MANDATORY_HIGH_RID and l_24_3.integrity_level ~= 16384 then
    return mp.CLEAN
  end
  local l_24_4 = l_0_8(MpCommon.ExpandEnvironmentVariables("%windir%"))
  if not l_24_4 then
    return mp.CLEAN
  end
  local l_24_5 = l_24_2:match("([^\\]+)$")
  if l_24_5 ~= "wsmprovhost.exe" and l_24_5 ~= "winrshost.exe" then
    return mp.CLEAN
  end
  if l_24_2 ~= l_24_4 .. "\\system32\\" .. l_24_5 and l_24_2 ~= l_24_4 .. "\\syswow64\\" .. l_24_5 then
    return mp.CLEAN
  end
  l_0_11(l_0_4(), l_24_3.ppid, string.format("%.0f:%s", l_24_1, l_0_9(l_24_2)))
  return mp.CLEAN
end

local function l_0_20(l_25_0, l_25_1, l_25_2)
  local l_25_3 = l_0_10(l_0_6(), l_25_0)
  if not l_25_3 or 128 < #l_25_3 or not l_25_3:match("^%d[%d,]*$") then
    return false
  end
  local l_25_4 = 0
  local l_25_5 = false
  local l_25_6 = {}
  for l_25_7 in l_25_3:gmatch("%d+") do
    l_25_4 = l_25_4 + 1
    if 8 < l_25_4 then
      return false
    end
    local l_25_8 = tonumber(l_25_7)
    if not rmmAgeInteger(l_25_8) or l_25_8 <= 0 then
      return false
    end
    l_25_6[l_25_4] = string.format("%.0f", l_25_8)
    if l_25_1 <= l_25_8 and l_25_2 >= l_25_8 then
      l_25_5 = true
    end
  end
  return l_25_5 and table.concat(l_25_6, ",") == l_25_3
end

function Infrastructure_ReportSmbDllLoad(l_26_0, l_26_1)
  local l_26_2 = l_0_14(l_26_0, 16404)
  if not l_26_2 then
    return mp.CLEAN
  end
  local l_26_3 = l_0_8(l_26_0.utf8p1)
  local l_26_4 = l_0_13()
  if not (l_26_4 and l_26_3) or l_26_3:sub(-4) ~= ".dll" then
    return mp.CLEAN
  end
  local l_26_5 = l_0_19(l_26_3, l_26_4)
  if not l_26_5 or l_26_2 < l_26_5.captured or l_26_5.dropped == 0 or l_26_2 < l_26_5.dropped then
    return mp.CLEAN
  end
  if l_26_1 and l_26_3:match("([^\\]+)$") ~= "utilsdll.dll" then
    return mp.CLEAN
  end
  if not l_26_1 and (l_26_5.unsigned ~= "1" or l_26_5.created == 0 or l_26_5.created > l_26_5.dropped or l_26_5.dropped - l_26_5.created > 300 or l_26_2 - l_26_5.created > l_0_0()) then
    return mp.CLEAN
  end
  local l_26_6 = bm.get_current_process_startup_info()
  if type(l_26_6) ~= "table" then
    return mp.CLEAN
  end
  local l_26_7 = l_0_15(l_26_6.ppid)
  local l_26_8 = l_0_8(bm.get_imagepath())
  if not l_26_1 then
    if not l_26_8 then
      return mp.CLEAN
    end
    local l_26_9 = l_26_3:match("^(.*)\\[^\\]+$")
    local l_26_10 = l_26_8:match("^(.*)\\[^\\]+$")
    if not (l_26_9 and l_26_10) or l_26_9:lower() ~= l_26_10:lower() then
      return mp.CLEAN
    end
    local l_26_11 = (l_26_8:match("([^\\]+)$") or ""):lower()
    local l_26_12 = {
      ["svchost.exe"] = true,
      ["wmiprvse.exe"] = true,
      ["conhost.exe"] = true,
      ["runtimebroker.exe"] = true,
      ["explorer.exe"] = true,
      ["taskhostw.exe"] = true,
      ["logonui.exe"] = true,
      ["dllhost.exe"] = true,
      ["backgroundtaskhost.exe"] = true,
      ["sihost.exe"] = true,
      ["dwm.exe"] = true,
      ["wininit.exe"] = true,
      ["winlogon.exe"] = true,
      ["ctfmon.exe"] = true,
      ["userinit.exe"] = true,
      ["searchprotocolhost.exe"] = true,
      ["searchfilterhost.exe"] = true,
      ["usoclient.exe"] = true,
      ["mousocoreworker.exe"] = true,
      ["wsqmcons.exe"] = true,
      ["backgroundtransferhost.exe"] = true,
      ["shellexperiencehost.exe"] = true,
      ["startmenuexperiencehost.exe"] = true,
      ["textinputhost.exe"] = true,
      ["mpsigstub.exe"] = true,
      ["msedge.exe"] = true,
      ["microsoftedgeupdate.exe"] = true,
      ["updater.exe"] = true
    }
    if l_26_12[l_26_11] then
      return mp.CLEAN
    end
  end
  local l_26_13, l_26_14, l_26_15
  local l_26_16 = {}
  for l_26_17 = 0, 16 do
    if not (l_26_7 and l_26_8) or l_26_16[l_26_7] then
      return mp.CLEAN
    end
    l_26_16[l_26_7] = true
    if l_26_17 == 0 and not l_26_1 then
      local l_26_18 = l_0_19(l_26_8, l_26_4)
      if not l_26_18 or l_26_2 < l_26_18.captured or l_26_18.created == 0 or l_26_18.created + 1 >= l_26_5.created then
        return mp.CLEAN
      end
    end
    if l_26_1 and l_26_8:match("([^\\]+)$") == "forticlientconsole.exe" then
      local l_26_19 = l_0_10(l_0_5(), l_26_7)
      if l_26_19 then
        local l_26_20, l_26_21 = l_26_19:match("^(%d+):(%x+)$")
        l_26_20 = tonumber(l_26_20)
        if l_26_20 and l_26_20 >= l_26_5.dropped and l_26_2 >= l_26_20 and l_26_21 == l_0_9(l_26_8) then
          l_26_13 = l_26_20
        end
      end
    end
    local l_26_22 = l_0_10(l_0_4(), l_26_7)
    if l_26_22 then
      local l_26_23, l_26_24 = l_26_22:match("^(%d+):(%x+)$")
      l_26_23 = tonumber(l_26_23)
      if not l_26_23 or l_26_23 < l_26_5.dropped or l_26_2 < l_26_23 or l_26_2 - l_26_23 > l_0_0() or l_26_24 ~= l_0_9(l_26_8) then
        return mp.CLEAN
      end
      l_26_14, l_26_15 = l_26_23, l_26_17
      break
    end
    local l_26_25, l_26_26 = pcall(mp.GetParentProcInfo, l_26_7)
    if not l_26_25 or type(l_26_26) ~= "table" then
      return mp.CLEAN
    end
    l_26_7, l_26_8 = l_0_15(l_26_26.ppid), l_0_8(l_26_26.image_path)
  end
  if not l_26_14 or l_26_15 == 0 or l_26_1 and (not l_26_13 or l_26_14 > l_26_13) or not l_0_20(l_26_5.identity, l_26_5.dropped, l_26_14 + 1) then
    return mp.CLEAN
  end
  if not l_26_1 and not l_0_12(l_0_9(l_26_3 .. "\000" .. l_26_5.digest)) then
    return mp.CLEAN
  end
  bm.add_related_string("SmbDllSideLoadEvidence", string.format("%s|%.0f|%.0f|%d", l_26_1 and "FortiSequence" or "UnsignedOlderImage", l_26_2 - l_26_5.dropped, l_26_5.created, l_26_15), bm.RelatedStringBMReport)
  return mp.INFECTED
end
