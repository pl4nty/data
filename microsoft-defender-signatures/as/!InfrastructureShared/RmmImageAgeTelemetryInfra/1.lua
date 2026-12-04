-- Threat: !InfrastructureShared
-- Name: RmmImageAgeTelemetryInfra
-- Type: 1
-- Includes: HIPSRmmToolInfra, FileCreationMetadataInfra

local function l_0_0(l_1_0)
  return "RmmImageCreation_v1:" .. crypto.Sha1Buffer(l_1_0, 0, #l_1_0)
end

local function l_0_1(l_2_0)
  local l_2_1 = MpCommon.GetPersistContextNoPath(l_2_0)
  if type(l_2_1) ~= "table" or type(l_2_1[1]) ~= "string" or l_2_1[2] ~= nil then
    return nil
  end
  return l_2_1[1]
end

local function l_0_2(l_3_0, l_3_1, l_3_2)
  MpCommon.OverwritePersistContextNoPath(l_3_0, {l_3_1}, l_3_2)
  if l_0_1(l_3_0) ~= l_3_1 then
    mp.set_mpattribute("MpInternal_researchdata=RmmImageAgeCacheStatus=SnapshotWriteFailed")
    return false
  end
  return true
end

local function l_0_3(l_4_0)
  if IsRmmToolFilePath(l_4_0) then
    return "Path"
  end
  if IsRmmToolVersionInfo(l_4_0) then
    return "Version"
  end
  if IsRmmToolOFN(l_4_0) then
    return "OFN"
  end
  return nil
end

local function l_0_4(l_5_0)
  if not rmmAgeInteger(l_5_0) then
    return nil
  end
  local l_5_1 = {
    60,
    300,
    600,
    1200,
    1800,
    3600,
    14400,
    28800,
    43200,
    86400,
    172800,
    259200,
    604800,
    1209600,
    1814400,
    2419200
  }
  for l_5_2, l_5_3 in ipairs(l_5_1) do
    if l_5_0 < l_5_3 then
      return l_5_2
    end
  end
  return nil
end

function Infrastructure_CacheRmmImageCreation()
  local l_6_0 = rmmAgePath(mp.getfilename(mp.FILEPATH_QUERY_FULL))
  if not l_6_0 then
    return false
  end
  local l_6_1 = l_0_0(l_6_0)
  local l_6_2 = l_0_1(l_6_1)
  if not l_0_3(l_6_0) then
    if l_6_2 ~= nil then
      l_0_2(l_6_1, "invalid", 60)
    end
    return false
  end
  mp.set_mpattribute("MpDisableCaching")
  local l_6_3 = mp.get_contextdata(mp.CONTEXT_DATA_FILE_AGE)
  local l_6_4 = MpCommon.GetCurrentTimeT()
  local l_6_5 = sysio.GetFileLastWriteTime(l_6_0)
  local l_6_6 = sysio.GetFileSize(l_6_0)
  if not (rmmAgeInteger(l_6_3) and rmmAgeInteger(l_6_4)) or l_6_3 >= l_6_4 or type(l_6_5) ~= "number" or l_6_5 - l_6_5 ~= 0 or l_6_5 <= 0 or l_6_5 % 1 ~= 0 or not rmmAgeInteger(l_6_6) then
    l_0_2(l_6_1, "invalid", 60)
    mp.set_mpattribute("MpInternal_researchdata=RmmImageAgeCacheStatus=InvalidMetadata")
    return false
  end
  local l_6_7 = 2419200 - l_6_3
  if l_6_7 <= 0 then
    l_0_2(l_6_1, "invalid", 60)
    return false
  end
  local l_6_8 = string.format("%.0f:%.0f:%s:%.0f", l_6_4 - l_6_3, l_6_4, tostring(l_6_5), l_6_6)
  return l_0_2(l_6_1, l_6_8, l_6_7)
end

local function l_0_5(l_7_0)
  local l_7_1 = l_7_0:lower():match("%.([^\\%.]+)$")
  if l_7_1 == "dll" or l_7_1 == "pyd" then
    return false
  end
  local l_7_2 = sysio.GetFileAttributes(l_7_0)
  if type(l_7_2) == "number" and mp.bitand(l_7_2, 16) ~= 0 then
    return false
  end
  local l_7_3 = {
    bat = true,
    cmd = true,
    ps1 = true,
    psm1 = true,
    psd1 = true,
    vbs = true,
    vbe = true,
    js = true,
    jse = true,
    wsf = true,
    wsh = true,
    hta = true,
    py = true,
    pyw = true,
    pyc = true,
    sh = true,
    pl = true,
    rb = true,
    lua = true,
    tcl = true,
    r = true,
    groovy = true,
    mjs = true,
    cjs = true,
    php = true,
    asp = true,
    aspx = true,
    ashx = true,
    jsp = true
  }
  if l_7_3[l_7_1] then
    return true
  end
  local l_7_4 = sysio.ReadPEHeader(l_7_0)
  if type(l_7_4) == "table" and type(l_7_4.Characteristics) == "number" then
    return mp.bitand(l_7_4.Characteristics, 8194) == 2
  end
  return l_7_1 == "exe" or l_7_1 == "com" or l_7_1 == "scr" or l_7_1 == "pif"
end

local function l_0_6(l_8_0)
  bm.add_related_string("RmmImageAgeStatus", l_8_0, bm.RelatedStringBMReport)
end

local function l_0_7(l_9_0, l_9_1)
  if l_9_0 ~= "ProcessLaunch" and l_9_0 ~= "FileCreate" then
    l_0_6("InvalidActivityKind")
    return nil
  end
  if not l_9_1.matched or type(l_9_1.utf8p1) ~= "string" or l_9_1.utf8p1 == "" or l_9_1.utf8p1:find("|", 1, true) or l_9_1.utf8p1:find("\000", 1, true) then
    l_0_6("InvalidActivity")
    return nil
  end
  local l_9_2 = l_9_1.timestamp
  if type(l_9_2) ~= "number" or l_9_2 - l_9_2 ~= 0 or l_9_2 % 1 ~= 0 or l_9_2 < 116444736000000000 then
    l_0_6("InvalidEventTime")
    return nil
  end
  local l_9_3 = l_9_2 / 10000000
  local l_9_4 = l_9_3 - l_9_3 % 1 - 11644473600
  local l_9_5 = MpCommon.GetCurrentTimeT()
  if not rmmAgeInteger(l_9_5) or l_9_4 <= 0 or l_9_4 > l_9_5 then
    l_0_6("InvalidEventTime")
    return nil
  end
  local l_9_6 = bm.get_current_process_startup_info()
  if type(l_9_6) ~= "table" or type(l_9_6.ppid) ~= "string" or l_9_6.ppid == "" then
    l_0_6("InitiatorUnavailable")
    return nil
  end
  local l_9_7 = l_9_6.ppid
  local l_9_8 = "RmmImageAgeEvent_v1"
  local l_9_9 = l_9_0 .. "|" .. string.format("%.0f", l_9_2) .. "|" .. l_9_1.utf8p1:lower() .. "|"
  local l_9_10 = MpCommon.GetProcessAttributeValue(l_9_7, l_9_8)
  if type(l_9_10) == "string" and l_9_10:sub(1, #l_9_9) == l_9_9 then
    local l_9_11, l_9_12, l_9_13, l_9_14, l_9_15, l_9_16 = l_9_10:sub(#l_9_9 + 1):match("^(%d+)|(%d+)|(%d+)|(%d+)|([^|]+)|(.+)$")
    l_9_11, l_9_12, l_9_13, l_9_14 = tonumber(l_9_11), tonumber(l_9_12), tonumber(l_9_13), tonumber(l_9_14)
    if l_9_11 == 0 then
      return nil
    end
    if l_9_11 and l_0_4(l_9_12) == l_9_11 and l_9_13 == l_9_4 - l_9_12 and l_9_14 and l_9_14 <= 3 and l_9_16 ~= "-" then
      return {
        bucket = l_9_11,
        age = l_9_12,
        created = l_9_13,
        hops = l_9_14,
        signal = l_9_15,
        path = l_9_16
      }
    end
    l_0_6("InvalidEventMemo")
    return nil
  end
  
  local function l_9_17(l_10_0)
    local l_10_1 = "0|0|0|0|None|-"
    if l_10_0 then
      l_10_1 = string.format("%d|%.0f|%.0f|%d|%s|%s", l_10_0.bucket, l_10_0.age, l_10_0.created, l_10_0.hops, l_10_0.signal, l_10_0.path)
    end
    local l_10_2 = pcall(MpCommon.AddProcessAttribute, l_9_7, l_9_8, l_9_9 .. l_10_1, false)
    if not l_10_2 then
      l_0_6("EventMemoWriteFailed")
    end
    return l_10_0
  end
  
  if l_9_0 == "FileCreate" and not l_0_5(l_9_1.utf8p1) then
    return l_9_17(nil)
  end
  local l_9_18 = l_9_7
  local l_9_19 = rmmAgePath(bm.get_imagepath())
  local l_9_20 = {}
  for l_9_21 = 0, 3 do
    if type(l_9_18) ~= "string" or l_9_18 == "" or not l_9_19 then
      l_0_6("AncestryUnavailable")
      return l_9_17(nil)
    end
    if l_9_20[l_9_18] then
      l_0_6("AncestryCycle")
      return l_9_17(nil)
    end
    l_9_20[l_9_18] = true
    local l_9_22 = l_0_3(l_9_19)
    if l_9_22 then
      local l_9_23 = l_0_1(l_0_0(l_9_19))
      local l_9_24, l_9_25, l_9_26, l_9_27
      if type(l_9_23) == "string" then
        l_9_24, l_9_25, l_9_26, l_9_27 = l_9_23:match("^(%d+):(%d+):([^:]+):(%d+)$")
        l_9_24, l_9_25, l_9_27 = tonumber(l_9_24), tonumber(l_9_25), tonumber(l_9_27)
      end
      local l_9_28 = tonumber(l_9_26)
      if not (l_9_24 and not (l_9_24 <= 0) and l_9_25 and not (l_9_25 < l_9_24) and l_9_28) or l_9_28 <= 0 or l_9_28 - l_9_28 ~= 0 or not l_9_27 then
        l_0_6("CreationSnapshotInvalid")
        return l_9_17(nil)
      end
      if l_9_4 < l_9_25 then
        l_0_6("CreationSnapshotAfterEvent")
        return l_9_17(nil)
      end
      if tostring(sysio.GetFileLastWriteTime(l_9_19)) ~= l_9_26 then
        l_0_6("CreationLastWriteChanged")
        return l_9_17(nil)
      end
      if sysio.GetFileSize(l_9_19) ~= l_9_27 then
        l_0_6("CreationSizeChanged")
        return l_9_17(nil)
      end
      local l_9_29 = l_9_4 - l_9_24
      local l_9_30 = l_0_4(l_9_29)
      if not l_9_30 then
        return l_9_17(nil)
      end
      return l_9_17({
        bucket = l_9_30,
        age = l_9_29,
        created = l_9_24,
        hops = l_9_21,
        signal = l_9_22,
        path = l_9_19
      })
    end
    if l_9_21 < 3 then
      local l_9_31 = mp.GetParentProcInfo(l_9_18)
      if type(l_9_31) ~= "table" then
        l_0_6("AncestryUnavailable")
        return l_9_17(nil)
      end
      l_9_18 = l_9_31.ppid
      l_9_19 = rmmAgePath(l_9_31.image_path)
    end
  end
  return l_9_17(nil)
end

function Infrastructure_ReportRmmImageAgeActivity(l_11_0, l_11_1, l_11_2)
  if not (type(l_11_2) == "table" and rmmAgeInteger(l_11_1)) or l_11_1 < 1 or 16 < l_11_1 then
    l_0_6("InvalidReportInput")
    return mp.CLEAN
  end
  local l_11_3 = l_0_7(l_11_0, l_11_2)
  if not l_11_3 or l_11_3.bucket ~= l_11_1 then
    return mp.CLEAN
  end
  local l_11_4 = crypto.Sha1Buffer(l_11_3.path, 0, #l_11_3.path)
  local l_11_5 = string.format("%s|%.0f|%.0f|%d|%s|%s", l_11_0, l_11_3.age, l_11_3.created, l_11_3.hops, l_11_3.signal, l_11_4)
  bm.add_related_string("RmmImageAgeMetadata", l_11_5, bm.RelatedStringBMReport)
  return mp.INFECTED
end
