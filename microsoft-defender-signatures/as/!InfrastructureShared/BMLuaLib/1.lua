-- Threat: !InfrastructureShared
-- Name: BMLuaLib
-- Type: 1
-- Includes: LuaFuncHelper, TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

-- [unluac error] diagnostic pseudocode: recovery errors; output may not recompile or preserve behavior

local function r0_0(p1_0)
  if p1_0 ~= nil and type(p1_0) == "table" then
    local r1_0, r1_1 = bm.get_process_relationships()
    for r1_2, r1_3 in ipairs(r1_0) do
      if r1_3.image_path ~= nil then
        local r1_4 = r1_3.image_path
        r1_4 = r1_4:match("\\([^\\]+)$")
        if p1_0[r1_4] or p1_0[string.lower(r1_4)] then
          return true
        end
      end
    end
  end
  return false
end

local function r0_1(p2_0, p2_1)
  if p2_0 ~= nil and p2_1 ~= nil and next(p2_1) ~= nil then
    local r2_0 = p2_0
    for r2_1, r2_2 in ipairs(p2_1) do
      if r2_2 ~= nil and r2_2 ~= "" then
        local r2_3 = scrubData(r2_2)
        if string.find(p2_0, r2_2) ~= nil then
          r2_0 = string.gsub(r2_0, r2_2, r2_3)
        end
      end
    end
    return r2_0
  end
  return nil
end

local function r0_2(p3_0)
  local r3_0, r3_1 = pcall(mp.GetUrlReputation, { p3_0 }, { TAG = "NOLOOKUP" })
  if r3_0 and r3_1 then
    local r3_2 = r3_1.urls
    for r3_3, r3_4 in ipairs(r3_2) do
      if r3_4.determination == 2 then
        local r3_5 = r3_4.urlresponsecontext
        if r3_5 then
          local r3_6 = ""
          for r3_7, r3_8 in ipairs(r3_5) do
            local r3_9 = r3_8.key
            local r3_10 = r3_8.value
            if r3_9 == "MaceFamily" then
              r3_6 = string.lower(r3_10)
              break
            end
          end
          if r3_6 ~= "" then
            return true, r3_6, r3_4.confidence
          end
        end
      end
    end
  end
  return false, nil, nil
end

local function r0_3(p4_0, p4_1)
  if type(p4_0) == "string" and type(p4_1) == "table" then
    for r4_0, r4_1 in pairs(p4_1) do
      if type(r4_1) == "string" and string.len(r4_1) == 1 then
        p4_0 = string.gsub(p4_0, "'%s*%" .. r4_1 .. "%s*'", "")
        p4_0 = string.gsub(p4_0, '"%s*%' .. r4_1 .. '%s*"', "")
      end
    end
    return p4_0
  end
  return p4_0
end

local function r0_4(p5_0, p5_1)
  local r5_0 = {
    [0] = {
      "yur", "tox", "how", "your", "motd", "more", "help", "desk", "where", "vault", "leame",
      "文件解密帮助", "пароль", "unlock", "ransom", "readme", "please", "locked", "warning", "restore",
      "recover", "rec0ver", "payment", "install", "h_e_l_p", "encrypt", "decrypt", "crjoker",
      "rarvault", "mensagem", "fs0ciety", "de-crypt", "criptoso", "beni oku", "_what_is",
      "zino_note", "wallpaper", "infection", "attention", "important!"
    },
    [1] = {
      "files_back", "dummy_file", "decryptage", "dale_files", "chip_files", "прочти_менѝ",
      "instruction", "getyoufiles", "enigma_encr", "_descifrado", "yougothacked", "shtodelatvam",
      "saving grace", "你的檔案被我們加密啦!!!", "thxforyurtyme", "desktoposiris", "buyunlockcode",
      "take_seriously", "me-enced-files", "instructionaga", "read-for-hellpp", "de_crypt_readme",
      "we-must-dec-files", "allfilesarelocked", "@_use_to_fix_jjny", "!!!!!atenção!!!!!",
      "try-read-me-to-dec", "desifrovani_pokyny", "leer_inmediatamente", "check-it-help-files",
      "sifre_cozme_talimati", "let-me-try-dec-files", "_files_are_encrypted",
      "whathappendtoyourfiles", "merry_i_love_you_bruce", "entschlusseln_hinweise",
      "no-problem-we-dec-files", "istruzioni_decrittazione", "как раѝшифровать файлы!!!",
      "oksowathappendtoyourfiles", "000-if-you-want-dec-files", "ontsleutelings_instructies",
      "nomoreransom_note_original", "if_want_files_back_pls_read", "comment débloquer mes fichiers",
      "recupere seus arquivos. leia-me!", "dosyalariniza ulaşmak İçİn açiniz",
      "wie_zum_wiederherstellen_von_dateien", "_adatok_visszaallitasahoz_utasitasok",
      "como descriptografar os seus arquivos"
    }
  }
  if p5_0 ~= nil and p5_0 ~= "" and r5_0[p5_1] ~= nil then
    local r5_1, r5_2, r5_3 = p5_0:match("[^>](.-)([^\\/]-%.?([^%.\\/]*))$")
    if r5_2 == nil then
      return nil
    end
    for r5_4, r5_5 in ipairs(r5_0[p5_1]) do
      if string.find(r5_2:lower(), r5_5, 1, true) then
        return true
      end
    end
    return false
  end
  return nil
end

local function r0_5(p6_0, p6_1, p6_2, p6_3)
  if p6_0 == nil or p6_0 == "" or p6_1 == nil or p6_1 == "" then
    return
  end
  local r6_0, r6_1 = string.match(p6_0, "pid:(%w+),ProcessStart:(%w+)")
  if r6_0 ~= nil and r6_1 ~= nil then
    local r6_2 = string.lower
    local r6_3 = r6_0
    local r6_4 = "_"
    local r6_5 = r6_1
    local r6_6, r6_7 = "_", p6_1
    r6_3 = r6_3 .. r6_4 .. r6_5 .. r6_6 .. r6_7
    r6_5 = nil
    r6_7 = nil
    r6_2 = r6_2(r6_3)
    p6_3 = p6_3 == 0 and 3600 or p6_3
    if #p6_2 > 0 then
      MpCommon.SetPersistContextNoPath(r6_2, p6_2, p6_3)
    end
  end
end

local function r0_6(p7_0, p7_1)
  if p7_0 == nil or p7_0 == "" or p7_1 == nil or p7_1 == "" then
    return
  end
  local r7_0, r7_1 = string.match(p7_0, "pid:(%w+),ProcessStart:(%w+)")
  if r7_0 ~= nil and r7_1 ~= nil then
    local r7_2 = string.lower
    local r7_3 = r7_0
    local r7_4 = "_"
    local r7_5 = r7_1
    local r7_6, r7_7 = "_", p7_1
    r7_3 = r7_3 .. r7_4 .. r7_5 .. r7_6 .. r7_7
    r7_5 = nil
    r7_7 = nil
    r7_2 = r7_2(r7_3)
    if MpCommon.GetPersistContextCountNoPath(r7_2) > 0 then
      local r7_8 = MpCommon.GetPersistContextNoPath
      local r7_9 = r7_2
      return r7_8(r7_9)
    end
  end
end

local function r0_7()
  return {
    { "/usr/bin/python", "/usr/bin/python /bin/yum" },
    { "/usr/bin/python", "/usr/bin/python /usr/bin/yum" },
    { "/usr/bin/python", "/usr/bin/python3 /bin/yum" },
    { "/usr/bin/python", "/usr/bin/python3 /usr/bin/yum" },
    { "/usr/libexec/platform-python", "/usr/libexec/platform-python /bin/yum" },
    { "/usr/libexec/platform-python", "/usr/libexec/platform-python /usr/bin/dnf" },
    { "/usr/libexec/platform-python", "/usr/libexec/platform-python /usr/bin/yum" },
    { "/usr/libexec/platform-python", "" }, { "/usr/bin/dpkg", "" }, { "/bin/rpm", "" },
    { "/usr/bin/rpm", "" }, { "/usr/bin/rpmkeys", "--checksig --root" },
    { "/usr/bin/bash", "/var/tmp/rpm-tmp." }, { "/bin/bash", "/var/tmp/rpm-tmp." },
    { "/usr/bin/sh", "/var/tmp/rpm-tmp." }, { "/bin/sh", "/var/tmp/rpm-tmp." },
    { "/usr/bin/python", "/usr/bin/dnf" }, { "/usr/bin/python", "/bin/dnf" },
    { "/usr/bin/python", "/bin/convert2rhel" }, { "/usr/bin/python", "/usr/bin/python /bin/dnf" },
    { "/usr/bin/python", "/usr/bin/python3 /bin/dnf" }, { "/usr/bin/python", "/usr/bin/pip" },
    { "", "pip install" }, { "", "/bin/pip list" }, { "", "/yum" }, { "", "/.ansible/" },
    { "", "AnsiballZ_dnf" }, { "/usr/libexec/platform-python", "/usr/bin/pip" },
    { "", "/usr/libexec/platform-python --" }, { "", "/usr/libexec/platform-python /usr/bin/dnf" },
    { "", "/usr/libexec/platform-python /bin/dnf" }, { "", "/usr/sbin/rhn_check" },
    { "", "/usr/sbin/osad --pid-file" }, { "", "/bin/etckeeper pre-install" },
    { "/usr/lib/snapd/snapd", "" }, { "/usr/bin/apt", "" }, { "/usr/bin/apt-get", "" },
    { "/usr/bin/pacman", "" }, { "/sbin/apk", "" }, { "/usr/bin/apk", "" },
    { "/bin/bash", "/var/lib/dpkg/info/" }, { "/bin/sh", "/var/lib/dpkg/info/" },
    { "/usr/bin/python", "/usr/bin/dpkg" },
    { "/usr/bin/python", "/usr/bin/python3 /usr/bin/unattended-upgrade" },
    { "", "unattended-upgrade" }, { "", "dnf-automatic" }, { "/usr/bin/node", "install" },
    { "/bin/node", "npm" }, { "/usr/lib/dracut/dracut-install", "" },
    { "/usr/sbin/hardlink", "/sbin/dracut -f /boot/initramfs" }, { "/usr/bin/zypper", "install" },
    { "/usr/bin/zypper", "remove" }, { "/usr/bin/zypper", "refresh" },
    { "/usr/bin/zypper", "verify" }, { "/usr/bin/zypper", "update" },
    { "/usr/bin/zypper", "upgrade" }, { "/usr/bin/zypper", "patch" },
    { "/usr/bin/python ", "/usr/bin/needs-restarting" }, { "/usr/bin/openssl", "openssl ca" },
    { "", "/usr/local/sbin/sysconfig -all" }, { "/usr/bin/tdnf", "" }, { "/usr/bin/microdnf", "" },
    { "/usr/bin/dnf5", "" }, { "", "convert-usrmerge" }, { "", "convert2rhel" },
    { "", "/usr/bin/dnf-automatic" }, { "", "/var/tmp/rpm-tmp." },
    { "", "rpmkeys --checksig --root" }, { "/usr/libexec/packagekitd", "" }
  }
end

local function r0_8(p9_0)
  local r9_0 = math_floor(p9_0 / 8)
  local r9_1 = math_floor((p9_0 - 8 * r9_0) / 2)
  return { r9_0, r9_1 }
end

local function r0_9(p10_0, p10_1, p10_2)
  local r10_0, r10_1 = pcall(MpCommon.TypoDistance, p10_0, p10_1)
  if r10_0 and r10_1 then
    return r10_1
  end
  return 1000
end

local function r0_10(p11_0)
  local r11_0 = split(p11_0, ".")
  for r11_1, r11_2 in ipairs(r11_0) do
    r11_0[r11_1] = tonumber(r11_2)
  end
  return r11_0
end

local function r0_11()
  local r12_0 = {}
  local r12_1 = {}
  local r12_2 = "HKLM\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\ProfileList"
  local r12_3 = sysio.RegOpenKey(r12_2)
  if r12_3 then
    local r12_4 = sysio.RegEnumKeys(r12_3)
    if r12_4 then
      for r12_5, r12_6 in ipairs(r12_4) do
        local r12_7 = sysio.RegOpenKey(string.format("%s\\%s", r12_2, r12_6))
        if r12_7 and sysio.GetRegValueAsDword(r12_7, "FullProfile") == 1 then
          if r12_6 ~= "" and #trim(r12_6) > 0 then
            local r12_8 = r12_6:lower()
            r12_6 = r12_8
            r12_0[r12_6] = 1
            r12_8 = AppendToRollingQueue
            r12_8("localUsers", r12_6, 1, 604800)
          end
          local r12_9 = sysio.GetRegValueAsString(r12_7, "ProfileImagePath")
          if r12_9 then
            local r12_10 = r12_9:match("[^\\]+$")
            if r12_10 and r12_10 ~= "" and #trim(r12_10) > 0 then
              r12_10 = r12_10:lower()
              r12_1[r12_10] = 1
              AppendToRollingQueue("localProfiles", r12_10, 1, 604800)
            end
          end
        end
      end
    end
  end
  return r12_0, r12_1
end

local function r0_12()
  local r13_0 = {
    ["2fb5b8cc8c2180d80aedb449adaaa118431999a3"] = 0, e2c28e74ecab690d701d0607f0fbbfaed5866b03 = 0,
    ["5a87af4ff7b535b6bd8dede9904102e044febccb"] = 0,
    ["3b4c664cc8dae08eed20c649d16cf7ddc91d4b8a"] = 0,
    ["26a5d0b18940cf045ab8ff65a4041c55ea6e7484"] = 0
  }
  local r13_1 = scrubData(string.lower(mp.GetMachineGUID()))
  r13_1 = r13_0[r13_1] ~= nil
  return r13_1
end

local function r0_13(p14_0)
  return (p14_0.LT == 3 or p14_0.LT == 10 or p14_0.LT == 11) and p14_0.Ip ~= "-"
end

local function r0_14(p15_0)
  return p15_0.LT == 2
end

local function r0_15(p16_0)
  return (p16_0.SLId == 30000000 or p16_0.SLId == 0)
    and (p16_0.LT == 3 or p16_0.LT == 10 or p16_0.LT == 11)
    and p16_0.TSid ~= "s-1-5-7"
end

local function r0_16(p17_0)
  AppendToRollingQueue("RDP-S-Ws", p17_0, 1, 31104000, 1000)
end

local function r0_17(p18_0)
  AppendToRollingQueue("RDP-S-IPs", p18_0.Ip, 1, 31104000, 1000)
  AppendToRollingQueue("RDP-S-IP-Wsn", p18_0.Ip .. "-" .. p18_0.Wsn, 1, 31104000, 1000)
  AppendToRollingQueue("RDP-S-IP-User", p18_0.Ip .. "-" .. p18_0.TFUN, 1, 31104000, 1000)
end

local function r0_18(p19_0)
  AppendToRollingQueue("RDP-S-User-Wsn", p19_0.TFUN .. "-" .. p19_0.Wsn, 1, 31104000, 1000)
end

local function r0_19()
  return GetRollingQueueKeys("RDP-S-IPs")
end

local function r0_20(p21_0, p21_1)
  return IsKeyInRollingQueue("RDP-S-IP-User", p21_0 .. "-" .. p21_1, true)
end

local function r0_21(p22_0)
  local r22_0 = {}
  local r22_1, r22_2 = pcall(MpCommon.RollingQueueQueryMultiKeyRegex, "RDP-F-IP", p22_0 .. "-")
  if r22_1 and r22_2 then
    for r22_3, r22_4 in ipairs(r22_2) do
      table.insert(r22_0, string.sub(r22_4.key, #p22_0 + 2))
    end
  end
  return r22_0
end

local function r0_22(p23_0)
  return IsKeyInRollingQueue("RDP-S-Ws", p23_0, true)
end

local function r0_23(p24_0, p24_1)
  return IsKeyInRollingQueue("RDP-S-IP-Wsn", p24_1 .. "-" .. p24_0, true)
end

local function r0_24(p25_0, p25_1)
  return IsKeyInRollingQueue("RDP-S-User-Wsn", p25_1 .. "-" .. p25_0, true)
end

local function r0_25(p26_0)
  return IsKeyInRollingQueue("RDP-S-IPs", p26_0, true)
end

local function r0_26(p27_0, p27_1, p27_2, p27_3, p27_4)
  p27_3 = p27_3 or 604800
  p27_4 = p27_4 or 100
  local r27_0 = "DecayingCounter_" .. p27_0
  local r27_1 = p27_1
  if p27_2 then
    local r27_2 = GetRollingQueue(r27_0)
    if r27_2 == nil then
      local r27_3 = pcall(MpCommon.RollingQueueCreate, r27_0, p27_4, p27_3, 0)
      if not r27_3 then
        return nil
      end
    end
    local r27_4 = MpCommon.RollingQueueSumOfValues(r27_0)
    if r27_4 then
      r27_1 = r27_4.sum + p27_1
    end
    AppendToRollingQueue(r27_0, p27_0, p27_1, p27_3, p27_4, 0)
  else
    local r27_5, r27_6 = pcall(MpCommon.AtomicCounterAdd, r27_0, p27_1)
    if r27_5 then
      r27_1 = p27_1 + r27_6
    else
      MpCommon.AtomicCounterSet(r27_0, p27_1, p27_3, 10, 1, 0)
    end
  end
  return r27_1
end

local function r0_27(p28_0, p28_1, p28_2, p28_3, p28_4)
  p28_2 = p28_2 or 1
  p28_3 = p28_3 or 604800
  p28_4 = p28_4 or 100
  local r28_0, r28_1 = pcall(MpCommon.RollingQueueQueryKey, p28_0, p28_1)
  if r28_0 and r28_1 then
    p28_2 = r28_1.value + p28_2
  end
  AppendToRollingQueue(p28_0, p28_1, p28_2, p28_3, p28_4, 1)
  return p28_2
end

local function r0_28()
  local r29_0 = "BruteForceProtectionCookieV3"
  local r29_1 = GetAtomicCounter(r29_0)
  if not r29_1 then
    r29_1 = MpCommon.GetCurrentTimeT()
    pcall(MpCommon.AtomicCounterSet, r29_0, r29_1, 3110400000)
  end
  if GetRollingQueueKeyValue("RDP-Successful-Counter", "counter")
    and MpCommon.GetCurrentTimeT() - r29_1 > 1209600 then
    return true
  end
  return false
end

local function r0_29()
  local r30_0 = { status = 0, learning_mode = true, block_local_ip = false }
  local r30_1, r30_2 = nil, nil
  if MpCommon.GetBehavioralNetworkBlocksSettings then
    r30_1, r30_2 = pcall(MpCommon.GetBehavioralNetworkBlocksSettings, 1)
  end
  if r30_1 and r30_2 then
    if r30_2.State then
      r30_0.status = r30_2.State
    else
      r30_0.status = 0
    end
    if r30_2.Exclusions then
      r30_0.ip_exclusion_list = r30_2.Exclusions
    end
    if r30_2.MaxTimeout then
      r30_0.MaxTimeout = r30_2.MaxTimeout
    end
    if r30_2.AggressiveLevel then
      r30_0.AggressiveLevel = r30_2.AggressiveLevel
    end
    if r30_2.Plugins then
      r30_0.Plugins = r30_2.Plugins
      if r30_0.Plugins then
        if mp.bitand(r30_0.Plugins, 2) == 2 then
          r30_0.learning_mode = false
        end
        if mp.bitand(r30_0.Plugins, 1) == 1 then
          r30_0.block_local_ip = true
        end
      end
    end
  end
  if r30_0.ip_exclusion_list then
    r30_0.ip_exclusion_list = split(r30_0.ip_exclusion_list, ",")
  end
  return r30_0
end

local function r0_30(p31_0, p31_1, p31_2)
  p31_1 = p31_1 or {}
  p31_2 = p31_2 or ""
  local r31_0 = sysio.RegOpenKey(p31_0)
  if r31_0 then
    local r31_1 = sysio.RegEnumValues(r31_0)
    if r31_1 then
      for r31_2, r31_3 in pairs(r31_1) do
        if not p31_1[r31_3] then
          p31_1[r31_3] = 0
          p31_2 = p31_2 .. "," .. r31_3
        end
      end
    end
  end
  return p31_1, p31_2
end

local function r0_31(p32_0)
  local r32_0 = scrubData(p32_0)
  r32_0 = "F0000" .. string.sub(r32_0, 6)
  local r32_1 = 220
  local r32_2, r32_3 = MpCommon.SNidSearch(r32_1, r32_0)
  if r32_2 and r32_3 then
    local r32_4 = string.sub(r32_3, 3)
    r32_4 = MpCommon.Base64Decode(r32_4)
    for r32_5, r32_6, r32_7 in r32_4:gmatch("I=(%d+)|V=(%d+)|S=(%d+)") do
      return true, tonumber(r32_5), tonumber(r32_6), tonumber(r32_7)
    end
  end
  return false, 0, 0, 0
end

local function r0_32(p33_0)
  local r33_0 = scrubData(p33_0)
  r33_0 = "00000" .. string.sub(r33_0, 6)
  local r33_1 = 220
  local r33_2, r33_3 = MpCommon.SNidSearch(r33_1, r33_0)
  if r33_2 and r33_3 then
    local r33_4 = string.sub(r33_3, 3)
    r33_4 = MpCommon.Base64Decode(r33_4)
    for r33_5, r33_6, r33_7 in r33_4:gmatch("I=(%d+)|V=(%d+)|S=(%d+)") do
      return true, tonumber(r33_5), tonumber(r33_6), tonumber(r33_7)
    end
  end
  return false, 0, 0, 0
end

local function r0_33(p34_0)
  local r34_0 = {}
  local r34_1 = 0
  local r34_2 = tonumber(GetRollingQueueKeyValue("RDP_Ip", p34_0.Ip))
  local r34_3 = tonumber(GetRollingQueueKeyValue("RDP_Usr", p34_0.TFUN))
  if r34_2 then
    local r34_4 = tonumber(r34_2)
    if r34_4 and r34_4 >= 100 then
      r34_1 = 1
    end
  end
  local r34_5 = { IpScore = r34_2, UserScore = r34_3, case = r34_1 }
  return r34_1, r34_5
end

local function r0_34(p35_0, p35_1)
  p35_1 = p35_1 or 7200
  if GetRollingQueueCount("FW-IPs") == 500 then
    AppendToRollingQueue("FW-IPs-Extended", p35_0, 1, p35_1, 1000)
  else
    AppendToRollingQueue("FW-IPs", p35_0, 1, p35_1, 500)
  end
end

local function r0_35(p36_0)
  return IsKeyInRollingQueue("FW-IPs", p36_0, true)
    or IsKeyInRollingQueue("FW-IPs-Extended", p36_0, true)
end

local function r0_36(p37_0)
  AppendToRollingQueue("RDP-S-User", p37_0, tostring(MpCommon.GetCurrentTimeT()), 31104000, 100)
end

local function r0_37(p38_0)
  return GetRollingQueueKeyValue("RDP-S-User", p38_0)
end

local function r0_38()
  local r39_0 = {
    "RDP-Ip-Successful-Counter", "RDP-WSN-Successful-Counter", "RDP-S-User-Wsn", "RDP-S-IPs",
    "RDP-S-IP-Wsn", "RDP-S-IP-User", "RDP-S-Ws", "RDP-Ip-Failed-Counter", "RDP-IP-Failed-Counter",
    "RDP-F-User", "RDP-F-IP", "RDP_Ip", "RDP_Usr", "RDP_blocked_IP", "FW-IPs", "RDP-S-User",
    "RDP-Event-Success", "RDP-Event-Fail", "RDP-Successful-Counter"
  }
  local r39_1 = { "BruteForceProtectionCookieV3", "RDP-Successful-Counter", "RDP-Failed-Counter" }
  local r39_2 = { "BruteForceProtectionCookieV3", "RDP-Successful-Counter", "FW-Usrs" }
  for r39_3, r39_4 in ipairs(r39_0) do
    pcall(MpCommon.RollingQueueErase, r39_4)
  end
  for r39_5, r39_6 in ipairs(r39_1) do
    pcall(MpCommon.AtomicCounterErase, r39_6)
  end
  for r39_7, r39_8 in ipairs(r39_2) do
    pcall(MpCommon.OverwritePersistContextNoPath, r39_8, {}, 1)
  end
end

local function r0_39(p40_0, p40_1, p40_2)
  p40_0 = tonumber(p40_0)
  p40_1 = tonumber(p40_1)
  p40_2 = tonumber(p40_2)
  if p40_0
    and p40_1
    and p40_2
    and p40_0 > 1900
    and p40_0 < 2040
    and p40_1 > 0
    and p40_1 <= 12
    and p40_2 > 0
    and p40_2 <= 31 then
    return true
  end
  local r40_0 = false
  return r40_0
end

local function r0_40()
  local r41_0, r41_1 = pcall(bm.get_current_process_startup_info)
  if not (r41_0 and r41_1) then
    return
  end
  return r41_1.ppid
end

local function r0_41()
  local r42_0, r42_1 = pcall(bm.get_imagepath)
  if not (r42_0 and r42_1) then
    return
  end
  return string.match(r42_1, "([^\\]+)$")
end

local function r0_42()
  local r43_0 = {}

  local function r43_1(p44_0)
    if r43_0[p44_0] ~= p44_0 then
      r43_0[p44_0] = r43_1(r43_0[p44_0])
    end
    return r43_0[p44_0]
  end

  local function r43_2(p45_0)
    r43_0[p45_0] = r43_0[p45_0] or p45_0
  end

  local function r43_3(p46_0, p46_1)
    r43_2(p46_0)
    r43_2(p46_1)
    local r46_0 = r43_1(p46_0)
    local r46_1 = r43_1(p46_1)
    if r46_0 ~= r46_1 then
      r43_0[r46_1] = r46_0
    end
  end

  return { find = r43_1, union = r43_3, ensure = r43_2 }
end

local function r0_43(p47_0)
  local r47_0, r47_1 = string.find(p47_0, "://", 1, true)
  local r47_2 = p47_0
  if r47_0 and r47_1 then
    r47_2 = string.sub(p47_0, r47_1 + 1)
  end
  r47_0, r47_1 = string.find(r47_2, "/", 1, true)
  if r47_0 then
    r47_2 = string.sub(r47_2, 1, r47_0 - 1)
  end
  return (string.match(r47_2, "[%.%w%d-]+"))
end

local function r0_44()
  local r48_0 = bm.get_current_process_startup_info()
  if r48_0 == nil then
    return {}
  end
  local r48_1 = { User = {}, Session = {} }
  local r48_2 = { UserName = MpCommon.WTSUserName, Domain = MpCommon.WTSDomainName }
  local r48_3 = {
    ClientIP = MpCommon.WTSClientAddress, ClientName = MpCommon.WTSClientName,
    WinStationName = MpCommon.WTSWinStationName, Id = MpCommon.WTSSessionId,
    ClientBuildNumber = MpCommon.WTSClientBuildNumber, ClientProductId = MpCommon.WTSClientProductId,
    ClientProtocolType = MpCommon.WTSClientProtocolType,
    ClientConnectState = MpCommon.WTSConnectState, ClientInfo = MpCommon.WTSClientInfo,
    ClientSessionInfo = MpCommon.WTSSessionInfo, ConfigInfo = MpCommon.WTSConfigInfo,
    IsRemoteSession = MpCommon.WTSIsRemoteSession
  }
  r48_1.User = querySessionInformation(r48_0.ppid, r48_2)
  r48_1.Session = querySessionInformation(r48_0.ppid, r48_3)
  local r48_4 = r48_1.User
  if r48_4 and r48_1.Session then
    local r48_5 = {}
    local r48_6 = r48_1.User.UserName
    local r48_7 = r48_1.User.Domain
    local r48_8 = r48_1.Session.ClientName
    local r48_9 = r48_1.Session.WinStationName
    -- [unluac error] HIR proto#48 still contains residual table-set-list during AST lowering
    r48_6 = r48_1.Session.ClientIP
    if r48_6 ~= nil and type(r48_1.Session.ClientIP) == "table" then
      r48_1.Session.ClientIP = r48_1.Session.ClientIP.Address
    end
    r48_6 = ""
    r48_7 = false
    r48_8 = pcall
    r48_9 = MpCommon
    local r48_10, r48_11 = r48_8(r48_9.GetUserAccountInfo, r48_1.User.Domain, r48_1.User.UserName)
    r48_6 = r48_11
    if r48_10 and r48_6 then
      local r48_12 = scrubData(r48_6.Name)
      r48_6.Name = r48_12
      r48_12 = r48_1.User
      r48_12.Info = r48_6
      r48_12 = r48_1.User.Info
      local r48_13 = r0_1(r48_1.User.Info.HomeDir, r48_5)
      r48_12.HomeDir = r48_13
      r48_12 = r48_1.User.Info
      r48_13 = r0_1
      r48_13 = r48_13(r48_1.User.Info.ProfilePath, r48_5)
      r48_12.ProfilePath = r48_13
    end
    local r48_14, r48_15 = pcall(MpCommon.GetUserAccountGroups, r48_1.User.Domain,
      r48_1.User.UserName)
    r48_6 = r48_15
    if r48_14 and r48_6 then
      local r48_16 = r48_1.User
      local r48_17 = {}
      r48_16.Groups = r48_17
      r48_16 = ipairs
      r48_17 = r48_6
      for r48_18, r48_19 in r48_16(r48_17) do
        table.insert(r48_1.User.Groups, scrubData(r48_19.Name))
      end
    end
    r48_14 = r48_1.User
    local r48_20 = scrubData(r48_1.User.UserName)
    r48_14.UserName = r48_20
    r48_14 = r48_1.User
    r48_20 = scrubData
    r48_20 = r48_20(r48_1.User.Domain)
    r48_14.Domain = r48_20
    r48_14 = r48_1.Session
    r48_20 = scrubData
    r48_20 = r48_20(r48_1.Session.ClientName)
    r48_14.ClientName = r48_20
    r48_14 = r48_1.Session
    r48_20 = scrubData
    r48_20 = r48_20(r48_1.Session.WinStationName)
    r48_14.WinStationName = r48_20
    if r48_1.Session.ConfigInfo and type(r48_1.Session.ConfigInfo) ~= "string" then
      local r48_21 = r48_1.Session.ConfigInfo
      local r48_22 = scrubData(r48_1.Session.ConfigInfo.LogonDomain)
      r48_21.LogonDomain = r48_22
      r48_21 = r48_1.Session.ConfigInfo
      r48_22 = scrubData
      r48_22 = r48_22(r48_1.Session.ConfigInfo.LogonUserName)
      r48_21.LogonUserName = r48_22
      r48_21 = r48_1.Session.ConfigInfo
      r48_22 = r0_1
      r48_22 = r48_22(r48_1.Session.ConfigInfo.InitialProgram, r48_5)
      r48_21.InitialProgram = r48_22
      r48_21 = r48_1.Session.ConfigInfo
      r48_22 = r0_1
      r48_22 = r48_22(r48_1.Session.ConfigInfo.WorkDirectory, r48_5)
      r48_21.WorkDirectory = r48_22
    end
    if r48_1.Session.ClientInfo and type(r48_1.Session.ClientInfo) ~= "string" then
      local r48_23 = r48_1.Session.ClientInfo
      local r48_24 = r0_1(r48_1.Session.ClientInfo.InitialProgram, r48_5)
      r48_23.InitialProgram = r48_24
      r48_23 = r48_1.Session.ClientInfo
      r48_24 = r0_1
      r48_24 = r48_24(r48_1.Session.ClientInfo.WorkDirectory, r48_5)
      r48_23.WorkDirectory = r48_24
    end
  end
  return r48_1
end

local function r0_45(p49_0, p49_1, p49_2)
  if p49_0 ~= nil and p49_0 ~= "" and p49_1 ~= nil and p49_1 ~= "" then
    if p49_2 == nil then
      p49_2 = r0_7()
    end
    if p49_2 ~= nil and type(p49_2) == "table" then
      for r49_0, r49_1 in ipairs(p49_2) do
        if string.find(p49_0, r49_1[1], 1, true) and string.find(p49_1, r49_1[2], 1, true) then
          return true
        end
      end
      local r49_2 = p49_0 .. ":cmdline:" .. p49_1
      bm.add_related_string("proc_context_info", r49_2, bm.RelatedStringBMReport)
      return false
    end
    return false
  end
  local r49_3 = "Failed to fetch process details"
  bm.add_related_string("proc_context_info", r49_3, bm.RelatedStringBMReport)
  return false
end

local function r0_46(p50_0)
  local r50_0 = r0_10(p50_0)
  return mp.shl32(r50_0[1], 24) + mp.shl32(r50_0[2], 16) + mp.shl32(r50_0[3], 8) + r50_0[4]
end

local function r0_47()
  local r51_0 = GetRollingQueueKeys("localProfiles")
  if r51_0 == nil then
    _, r51_0 = r0_11()
  end
  return r51_0
end

local function r0_48(p52_0)
  r0_27("RDP-F-User", p52_0.TFUN .. "-" .. p52_0.Ip, 1, 172800, 300)
end

local function r0_49(p53_0)
  local r53_0 = p53_0.TFUN
  if p53_0.SubStatus ~= 3221225572 then
    r53_0 = scrubData(r53_0)
  end
  r0_27("RDP-F-IP", p53_0.Ip .. "-" .. r53_0, 1, 172800, 300)
end

local function r0_50(p54_0)
  local r54_0 = tostring(MpCommon.GetCurrentTimeT())
  r0_36(p54_0.TFUN)
end

local function r0_51()
  local r55_0 = GetRollingQueueKeyValue("DefenderExclusion", "IpAddresses")
  local r55_1
  if r55_0 then
    local r55_2 = split(r55_0, ",")
    local r55_3 = convert_to_hashtable(r55_2)
    r55_2 = r55_3
  else
    local r55_4, r55_5 = r0_30("HKLM\\SOFTWARE\\Microsoft\\Windows Defender\\Exclusions\\IpAddresses")
    r55_0 = r55_5
    r55_1 = r55_4
    r55_4 = r0_30
    r55_5 = "HKLM\\SOFTWARE\\Policies\\Microsoft\\Windows Defender\\Exclusions\\IpAddresses"
    local r55_6, r55_7 = r55_4(r55_5, r55_1, r55_0)
    r55_0 = r55_7
    r55_1 = r55_6
    r55_6 = AppendToRollingQueue
    r55_7 = "DefenderExclusion"
    r55_6(r55_7, "IpAddresses", r55_0, 3600, 2)
  end
  return r55_1
end

local function r0_52(p56_0, p56_1, p56_2)
  p56_2 = p56_2 or 50
  local r56_0 = 0
  local r56_1, r56_2, r56_3, r56_4 = r0_31(p56_0)
  local r56_5 = p56_0:lower()
  local r56_6, r56_7, r56_8, r56_9
  if p56_0 == r56_5 then
    r56_6, r56_7, r56_8, r56_9 = nil, r56_2, r56_3, r56_4
  else
    local r56_10, r56_11, r56_12, r56_13 = r0_31(r56_5)
    local r56_14, r56_15, r56_16 = r56_13, r56_12, r56_11
    r56_6 = r56_10
    if r56_6 then
      r56_7 = r56_1 and math_round((r56_2 + r56_16) / 2) or r56_16
      r56_8 = r56_1 and math_round((r56_3 + r56_15) / 2) or r56_15
      repeat
        if r56_1 then
          local r56_17 = math_round((r56_4 + r56_14) / 2)
          if r56_17 then
            r56_9 = r56_17
            break
          end
        end
        r56_9 = r56_14
      until true
    else
      r56_7, r56_8, r56_9 = r56_2, r56_3, r56_4
    end
  end
  if r56_1 or r56_6 then
    if p56_1 then
      r56_0 = p56_2 * (math_ln(r56_7 + r56_8) - math_ln(r56_9)) / 21
    else
      r56_0 = p56_2 * (math_ln(r56_7 + r56_8) - math_ln(r56_9)) / 19
    end
  end
  return r56_7 + r56_8 > 0 and r56_9 == 0, math_max(0, math_round(r56_0))
end

local function r0_53(p57_0, p57_1, p57_2)
  p57_2 = p57_2 or 50
  local r57_0 = 0
  local r57_1, r57_2, r57_3, r57_4 = r0_32(p57_0)
  local r57_5 = p57_0:lower()
  local r57_6, r57_7, r57_8, r57_9
  if p57_0 == r57_5 then
    r57_6, r57_7, r57_8, r57_9 = nil, r57_2, r57_3, r57_4
  else
    local r57_10, r57_11, r57_12, r57_13 = r0_32(r57_5)
    local r57_14, r57_15, r57_16 = r57_13, r57_12, r57_11
    r57_6 = r57_10
    if r57_6 then
      r57_7 = r57_1 and math_round((r57_2 + r57_16) / 2) or r57_16
      r57_8 = r57_1 and math_round((r57_3 + r57_15) / 2) or r57_15
      repeat
        if r57_1 then
          local r57_17 = math_round((r57_4 + r57_14) / 2)
          if r57_17 then
            r57_9 = r57_17
            break
          end
        end
        r57_9 = r57_14
      until true
    else
      r57_7, r57_8, r57_9 = r57_2, r57_3, r57_4
    end
  end
  if r57_1 or r57_6 then
    if p57_1 then
      r57_0 = p57_2 * (math_ln(r57_7 + r57_8) - math_ln(r57_9)) / 21
    else
      r57_0 = p57_2 * (math_ln(r57_7 + r57_8) - math_ln(r57_9)) / 19
    end
  end
  return r57_7 + r57_8 > 0, math_max(0, math_round(r57_0))
end

local function r0_54(p58_0, p58_1, p58_2)
  p58_0.current_event = deepCopy(p58_1)
  p58_0.IPF = r0_21(p58_1.Ip)
  if p58_2 and p58_1.SubStatus ~= 3221225572 and p58_0.current_event.TN then
    p58_0.current_event.TN = "username_" .. scrubData(p58_0.current_event.TN)
  end
  p58_0.current_event = safeJsonSerialize(p58_0.current_event)
  p58_0.IsServer = versioning.IsServer()
  local r58_0 = {}
  for r58_1, r58_2 in pairs(p58_0) do
    local r58_3 = type(r58_2)
    local r58_4 = r58_3 == "table" and safeJsonSerialize(r58_2)
    if r58_4 then
      r58_3 = r58_4
    elseif type(r58_2) == "string" then
      r58_3 = r58_2
    else
      r58_3 = tostring(r58_2) or r58_2
    end
    r58_0[r58_1] = r58_3
  end
  local r58_5 = {}
  r58_5["RDP-Successful-Counter"] = GetRollingQueueKeyValue("RDP-Successful-Counter", "counter")
  r58_5["RDP-Ip-Successful-Counter"] = GetRollingQueueKeyValue("RDP-Ip-Successful-Counter", p58_1.Ip)
  r58_5["RDP-WSN-Successful-Counter"] = GetRollingQueueKeyValue("RDP-WSN-Successful-Counter",
    p58_1.Wsn)
  r58_5["RDP-Ip-Failed-Counter"] = GetRollingQueueKeyValue("RDP-IP-Failed-Counter", p58_1.Ip)
  r58_5["All-Ip-Failed-Count"] = GetRollingQueueCount("RDP-IP-Failed-Counter")
  r58_5["RDP-blocked-IP-Counter"] = GetRollingQueueKeyValue("RDP_blocked_IP", p58_1.Ip)
  r58_5.NumberOfBlockedIPs = GetRollingQueueCount("FW-IPs")
  r58_5.NumberOfBlockedIPsExtended = GetRollingQueueCount("FW-IPs-Extended")
  r58_5["Unique-Ip-Success-Count"] = GetRollingQueueCount("RDP-Ip-Successful-Counter")
  r58_5.localProfilesCount = GetRollingQueueCount("localProfiles")
  r58_5["BF-HighVolumeRequest-IP"] = GetRollingQueueKeyValue("BF-HighVolumeRequest", p58_1.Ip)
  r58_5["BF-FailedCloudCalls-Counter"] = GetRollingQueueKeyValue("BF-FailedCloudCalls", "Counter")
  r58_5["BF-FailedCloudCalls-LastError"] = GetRollingQueueKeyValue("BF-FailedCloudCalls",
    "LastError")
  r58_5 = safeJsonSerialize(r58_5)
  if r58_5 then
    r58_0.detection_info = r58_5
  end
  r58_0.network_data = GetRollingQueueKeyValue("RDPIncomingConnection", p58_1.Ip)
  if r58_0.network_data then
    AppendToRollingQueue("RDPIncomingConnection", p58_1.Ip, "", 1, 100)
  end
  r58_0.defender_for_identity_version = GetRollingQueueKeyValue("DefenderForIdentity", "Version")
  r58_0.defender_for_identity_supported_users = GetRollingQueueKeyValue("DefenderForIdentity",
    "SupportedUsers")
  r58_0.AadTenantID = getAadTenantID()
  return r58_0
end

local function r0_55(p59_0)
  local r59_0 = r0_43(p59_0) or p59_0
  local r59_1 = is_valid_ip(r59_0)
  local r59_2
  if r59_1 then
    r59_2 = not isPublicIP(r59_0)
  else
    r59_2 = false
  end
  return r59_2
end

local function r0_56(p60_0, p60_1)
  local r60_0 = r0_46(p60_0)
  local r60_1 = r0_46(p60_1)
  if getIpAddressClass(r60_0) == getIpAddressClass(r60_1) then
    local r60_2 = math_base(mp.bitxor(r60_0, r60_1), 2)
    r60_2 = #r60_2
    return r60_2
  end
  return 32
end

local function r0_57(p61_0, p61_1)
  local r61_0 = r0_47()
  local r61_1, r61_2 = 1000, ""
  for r61_3 in pairs(r61_0) do
    local r61_4 = r0_9(p61_0, r61_3, p61_1)
    if r61_4 < r61_1 then
      r61_1 = r61_4
      r61_2 = r61_3
    end
  end
  return r61_1, r61_2
end

local function r0_58(p62_0, p62_1, p62_2)
  if r0_13(p62_0) then
    local r62_0 = deepCopy(p62_0)
    if p62_2 then
      r62_0.TN = "username_" .. scrubData(r62_0.TN)
    end
    if p62_1 then
      r0_50(p62_0)
      r0_18(p62_0)
      r0_16(p62_0.Wsn)
      r0_17(p62_0)
      r0_27("RDP-Successful-Counter", "counter", 1, 311040000, 1)
      r0_27("RDP-Ip-Successful-Counter", p62_0.Ip, 1, 311040000, 1000)
      r0_27("RDP-WSN-Successful-Counter", p62_0.Wsn, 1, 311040000, 1000)
      r0_27("RDP-Event-Success", safeJsonSerialize(r62_0), 1, 604800, 10)
    else
      r0_48(p62_0)
      r0_49(p62_0)
      r0_26("RDP-Failed-Counter", 1, false, 2419200)
      r0_27("RDP-IP-Failed-Counter", p62_0.Ip, 1, 2419200, 1000)
      r0_27("RDP-Event-Fail", safeJsonSerialize(r62_0), 1, 604800, 10)
    end
  end
end

local function r0_59(p63_0)
  local r63_0, r63_1 = r0_52(p63_0.Wsn, p63_0.SubStatus ~= 3221225572)
  return r63_0, r63_1
end

local function r0_60(p64_0)
  local r64_0, r64_1 = r0_53(p64_0.TN, p64_0.SubStatus ~= 3221225572)
  return r64_0, r64_1
end

local function r0_61(p65_0)
  local r65_0 = r0_43(p65_0) or p65_0
  local r65_1 = string.match(r65_0, "%.[a-zA-Z][a-zA-Z]+$")
  if string.match(r65_0, "%.local$") then
    return true
  end
  if isnull(r65_1) then
    if is_valid_ip(r65_0) then
      return r0_55(r65_0)
    end
    return true
  end
  return false
end

local function r0_62(p66_0)
  local r66_0 = r0_19()
  local r66_1, r66_2 = 4294967296, nil
  if r66_0 then
    for r66_3, r66_4 in ipairs(r66_0) do
      local r66_5 = r0_56(p66_0.Ip, r66_4)
      if r66_5 < r66_1 then
        r66_2 = r66_4
        r66_1 = r66_5
      end
    end
  else
    error("Unable to find any good IPs")
  end
  return r66_1, r66_2
end

local function r0_63(p67_0)
  local r67_0, r67_1, r67_2, r67_3, r67_4, r67_5, r67_6, r67_7, r67_8, r67_9, r67_10, r67_11, r67_12, r67_13, r67_14, r67_15, r67_16, r67_17, r67_18 = 0, 0, 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32568, 65536
  local r67_19 = isPublicIP(p67_0.Ip)

  local function r67_20(p68_0, p68_1, p68_2)
    if r0_23(p68_0.Ip, p68_0.Wsn) then
      p68_2 = mp.bitor(p68_2, r67_13)
      p68_1 = p68_1 - 10
    elseif r0_24(p68_0.TFUN, p68_0.Wsn) then
      p68_2 = mp.bitor(p68_2, r67_14)
      p68_1 = p68_1 - 10
    elseif r0_22(p68_0.Wsn) then
      p68_2 = mp.bitor(p68_2, r67_12)
      p68_1 = p68_1 - 5
    else
      local r68_0, r68_1 = r0_59(p68_0)
      if r68_0 then
        p68_2 = mp.bitor(p68_2, r67_8)
        p68_1 = p68_1 + r68_1
      elseif mp.bitand(p68_2, r67_7) == r67_7 and mp.bitand(p68_2, r67_6) == r67_6 then
        p68_1 = p68_1 + 1
      else
        p68_1 = p68_1 + 10
      end
    end
    return p68_1, p68_2
  end

  local function r67_21(p69_0, p69_1, p69_2)
    if p69_0.SubStatus == 3221225572 then
      p69_2 = mp.bitor(p69_2, r67_7)
      local r69_0, r69_1 = r0_57(p69_0.TN, 3)
      if r69_0 < 3 then
        p69_2 = mp.bitor(p69_2, r67_6)
        p69_1 = math_min(math_floor(p69_1 * r69_0 / 4), p69_1 - 10)
        if r0_20(p69_0.Ip, r69_1) then
          p69_2 = mp.bitor(p69_2, r67_3)
          p69_1 = p69_1 - 10
        end
      else
        p69_1 = p69_1 + 10
        local r69_2, r69_3 = r0_60(p69_0)
        if r69_2 then
          p69_2 = mp.bitor(p69_2, r67_5)
          p69_1 = p69_1 + r69_3
        end
        if #p69_0.TDN and p69_0.TDN ~= "" then
          local r69_4 = isValidLocalDomain(p69_0.TDN)
          if r69_4 > 0 then
            p69_2 = mp.bitor(p69_2, r67_17)
            if r69_4 == 1 then
              p69_2 = mp.bitor(p69_2, r67_18)
            end
            p69_1 = p69_1 - 10
          end
        end
      end
    else
      p69_2 = mp.bitor(p69_2, r67_4)
      p69_1 = p69_1 - 1
    end
    return p69_1, p69_2
  end

  local function r67_22(p70_0, p70_1, p70_2)
    if r0_13(p70_0) then
      p70_2 = mp.bitor(p70_2, r67_2)
      if r67_19 then
        p70_2 = mp.bitor(p70_2, r67_15)
        if r0_25(p70_0.Ip) then
          p70_2 = mp.bitor(p70_2, r67_11)
          p70_1 = p70_1 - 20
          if r0_20(p70_0.Ip, p70_0.TFUN) then
            p70_2 = mp.bitor(p70_2, r67_3)
            p70_1 = p70_1 - 10
          end
        else
          local r70_0, r70_1, r70_2 = pcall(r0_62, p70_0)
          if r70_0 then
            if r70_1 < 16 then
              p70_2 = mp.bitor(p70_2, r67_9)
              p70_1 = p70_1 + r70_1 - 8
              if r0_20(r70_2, p70_0.TFUN) then
                p70_2 = mp.bitor(p70_2, r67_3)
                p70_1 = p70_1 - 10
              end
              if r0_23(p70_0.Wsn, r70_2) then
                p70_2 = mp.bitor(p70_2, r67_3)
                p70_1 = p70_1 - 10
              end
            else
              p70_1 = p70_1 + 10
            end
          end
        end
      else
        p70_1 = p70_1 + 10
      end
    end
    return p70_1, p70_2
  end

  local function r67_23(p71_0, ...)
    local r71_1 = { pcall(p71_0, ...) }
    if r71_1[1] then
      return r71_1[2], r71_1[3]
    end
    return 0, 0, r71_1[2]
  end

  local r67_24 = 0
  local r67_25, r67_26, r67_27 = r67_23(r67_22, p67_0, r67_24, r67_1)
  local r67_28 = r67_27
  r67_1 = r67_26
  r67_24 = r67_25
  r67_25 = r67_23
  r67_26 = r67_21
  r67_27 = p67_0
  local r67_29, r67_30, r67_31 = r67_25(r67_26, r67_27, r67_24, r67_1)
  r67_1 = r67_30
  r67_24 = r67_29
  local r67_32
  if r67_19 and p67_0.Wsn ~= "-" then
    local r67_33, r67_34, r67_35 = r67_23(r67_20, p67_0, r67_24, r67_1)
    r67_1, r67_24, r67_32 = r67_34, r67_33, r67_35
  else
    r67_32 = nil
  end
  if isValidLocalDomain(p67_0.TDN) ~= 0 then
    local r67_36 = r0_37(p67_0.TFUN)
    local r67_37
    if r67_36 == nil then
      r67_37 = nil
    else
      r67_37 = MpCommon.GetCurrentTimeT() - r67_36
    end
    if mp.bitand(r67_1, r67_7) == 0 then
      if versioning.IsServer() then
        if r67_36 == nil or r67_37 > 2592000 then
          r67_24 = r67_24 - 5
        end
      elseif r67_36 == nil or r67_37 > 604800 then
        r67_24 = r67_24 - 5
      end
    end
  end
  r67_24 = r67_19 and GetRollingQueueKeyValue("RDP-Ip-Successful-Counter", p67_0.Ip) and 0
    or math_max(r67_24, 1)
  local r67_38 = r0_27("RDP_Ip", p67_0.Ip, r67_24, 604800, 1000)
  local r67_39 = 0
  local r67_40 = mp.bitand(r67_1, r67_4)
  if r67_40 ~= r67_4 then
    r67_39 = r0_27("RDP_Usr", p67_0.TFUN, r67_24, 604800, 1000)
  end
  r67_0 = r67_38 >= 100 and 1 or r67_0
  if r67_39 >= 100 then
    r67_0 = mp.bitor(r67_0, 2)
  end
  r67_40 = {
    IpScore = r67_38, UserScore = r67_39, flags = r67_1, score = r67_24, case = r67_0,
    compute_ip_sore_error = r67_28, compute_user_score_error = r67_31,
    compute_wsn_score_error = r67_32
  }
  local r67_41 = r67_0
  local r67_42 = r67_40
  return r67_41, r67_42
end

function getService(p72_0)
  if p72_0 and p72_0 ~= "" then
    local r72_0 = sysio.EnumerateServices()
    if r72_0 then
      p72_0 = p72_0:lower()
      for r72_1, r72_2 in pairs(r72_0) do
        local r72_3 = r72_2.ServiceName
        if r72_3 and p72_0 == r72_3:lower() then
          return r72_2
        end
      end
      return
    end
    return false
  end
  return false
end

local function r0_64(p73_0)
  if p73_0 then
    local r73_0 = {}
    local r73_1, r73_2, r73_3 = nil, 8, 1
    local r73_4 = { 0, 0, 0, 0, 0, 0, 0, 0 }
    local r73_5 = 0
    local r73_6 = string.len(p73_0)
    if not (r73_6 < 2) and not (r73_6 > 39) then
      for r73_7 = r73_6, 1, -1 do
        local r73_8 = string.sub(p73_0, r73_7, r73_7)
        if r73_8 == ":" then
          r73_2 = r73_2 - 1
          if r73_2 < 1 then
            return nil
          end
          if r73_1 == ":" then
            r73_5 = r73_2
          end
          r73_3 = 1
        else
          if r73_3 >= 65536 then
            return nil
          end
          if r73_7 == r73_6 - 1 and r73_1 == ":" then
            return nil
          end
          r73_8 = tonumber(r73_8, 16)
          if not r73_8 then
            return nil
          end
          r73_4[r73_2] = r73_4[r73_2] + r73_8 * r73_3
          r73_3 = r73_3 * 16
        end
        r73_1 = r73_8
      end
      if r73_2 ~= 1 then
        for r73_9 = r73_2, r73_5 do
          r73_4[r73_9 - r73_2 + 1] = r73_4[r73_9]
          r73_4[r73_9] = 0
        end
      end
      if r73_2 > 6 then
        return nil
      end
      local r73_10, r73_11, r73_12, r73_13 = 0, 1, 0, nil
      for r73_14 = 1, 8 do
        local r73_15 = r73_4[r73_14]
        if r73_15 == 0 then
          r73_10 = r73_10 + 1
          if r73_10 == 1 then
            r73_11 = r73_14
          end
          if r73_12 < r73_10 then
            r73_12 = r73_10
            r73_13 = r73_11
          end
        else
          r73_10 = 0
        end
        r73_4[r73_14] = string.format("%x", r73_15)
      end
      local r73_16 = 0
      for r73_17 = 1, 8 do
        if r73_17 < r73_13 or r73_13 + r73_12 <= r73_17 then
          r73_0[#r73_0 + 1] = r73_4[r73_17]
          r73_16 = 0
        end
        if r73_16 < 2 and r73_17 < 8 then
          r73_0[#r73_0 + 1] = ":"
          r73_16 = r73_16 + 1
        end
      end
      return table.concat(r73_0, "")
    end
    return nil
  end
  return nil
end

local function r0_65(p74_0, p74_1)
  if p74_0 then
    local r74_0 = {}
    local r74_1 = string.len(p74_0)
    if r74_1 < 16 then
      return nil
    end
    local r74_2, r74_3 = nil, nil
    for r74_4 = 1, r74_1, 2 do
      r74_2, r74_3 = string.byte(p74_0, r74_4, r74_4 + 3)
      if not r74_2 or not r74_3 then
        return nil
      end
      r74_0[#r74_0 + 1] = string.format("%02x%02x", r74_2, r74_3)
      if #r74_0 == 8 then
        local r74_5 = table.concat(r74_0, ":")
        r74_5 = r0_64(r74_5)
        if r74_5 then
          p74_1[#p74_1 + 1] = r74_5
        end
        r74_0 = {}
      end
    end
    return
  end
  return nil
end

function updateSystemDNSServers()
  local r75_0 = {}
  local r75_1 = sysio.RegOpenKey("HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip\\Parameters")
  if r75_1 then
    r75_0 = split(sysio.GetRegValueAsString(r75_1, "DhcpNameServer"), " ",
      (split(sysio.GetRegValueAsString(r75_1, "NameServer"), ",", r75_0)))
  end
  r75_1 = sysio.RegOpenKey("HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip6\\Parameters")
  if r75_1 then
    local r75_2 = sysio.GetRegValueAsString(r75_1, "NameServer")
    r75_0 = split(r75_2, ",", r75_0)
    local r75_3 = sysio.GetRegValueAsBinary(r75_1, "Dhcpv6DNSServers")
    r0_65(r75_3, r75_0)
  end
  local r75_4 = "HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip\\Parameters\\Interfaces"
  local r75_5 = sysio.RegOpenKey(r75_4)
  if r75_5 then
    local r75_6 = sysio.RegEnumKeys(r75_5)
    if r75_6 then
      for r75_7, r75_8 in pairs(r75_6) do
        local r75_9 = sysio.RegOpenKey(string.format("%s\\%s", r75_4, r75_8))
        if r75_9 then
          local r75_10 = sysio.GetRegValueAsString(r75_9, "NameServer")
          r75_0 = split(r75_10, ",", r75_0)
          r75_10 = sysio.GetRegValueAsString(r75_9, "DhcpNameServer")
          r75_0 = split(r75_10, " ", r75_0)
        end
      end
    end
  end
  r75_4 = "HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip6\\Parameters\\Interfaces"
  r75_5 = sysio.RegOpenKey(r75_4)
  if r75_5 then
    local r75_11 = sysio.RegEnumKeys(r75_5)
    if r75_11 then
      for r75_12, r75_13 in pairs(r75_11) do
        local r75_14 = sysio.RegOpenKey(string.format("%s\\%s", r75_4, r75_13))
        if r75_14 then
          local r75_15 = sysio.GetRegValueAsString(r75_14, "NameServer")
          if r75_15 then
            local r75_16 = {}
            split(r75_15, ",", r75_16)
            for r75_17, r75_18 in ipairs(r75_16) do
              r75_18 = r0_64(r75_18)
              if r75_18 then
                r75_0[#r75_0 + 1] = r75_18
              end
            end
          end
          r75_15 = sysio.GetRegValueAsString(r75_14, "Dhcpv6DNSServers")
          r0_65(r75_15, r75_0)
        end
      end
    end
  end
  local r75_19 = GetRollingQueueKeyValues("rq_dnsServer", "dnsServers")
  if r75_19 ~= nil and #r75_19 > 0 then
    for r75_20, r75_21 in ipairs(r75_19) do
      AppendToRollingQueue("rq_dnsServer", "lastDnsServers", r75_21.value, 86400, 100, 0)
    end
  end
  AppendToMultiValueRollingQueue("rq_dnsServer", "dnsServers", r75_0, 86400, 100)
  return r75_0
end

function isAlternateDNSServer(p76_0, p76_1)
  local r76_0, r76_1, r76_2, r76_3 = false, false, false, false
  local r76_4 = IsKeyValuePairInRollingQueue("rq_dnsServer", "dnsServers", p76_0)
  local r76_5
  if r76_4 then
    r76_5 = r76_0
  else
    local r76_6 = GetRollingQueueCountForKey("rq_dnsServer", "dnsServers") or 0
    if 0 == r76_6 then
      local r76_7 = updateSystemDNSServers()
      local r76_8 = 0
      for r76_9, r76_10 in pairs(r76_7) do
        if r76_10 == p76_0 then
          r76_8 = 1
        end
      end
      if #r76_7 > 0 and r76_8 == 0 then
        r76_5 = true
      else
        r76_5 = r76_0
      end
    else
      r76_5 = true
    end
  end
  local r76_11
  if r76_5 then
    if IsKeyValuePairInRollingQueue("rq_dnsServer", "lastDnsServers", p76_0) then
      r76_11, r76_1 = false, true
    elseif p76_1 then
      updateSystemDNSServers()
      r76_5 = isAlternateDNSServer(p76_0)
      if r76_5 then
        r76_11 = r76_5
      else
        r76_11, r76_2 = r76_5, true
      end
    else
      r76_11 = r76_5
    end
  else
    r76_11 = r76_5
  end
  local r76_12 = r76_11
  local r76_13 = r76_1
  local r76_14 = r76_2
  return r76_12, r76_13, r76_14
end

local function r0_66(p77_0)
  local r77_0 = "aAeEiIoOuUyYwWbBcCdDfFgGHjJkKlLmMnNpPqQrRsStT"
  local r77_1 = r77_0:find(string.char(p77_0), 1, true)
  return r77_1 == nil and 0 or r77_1 > 14 and 2 or 1
end

function computeStringScores(p78_0)
  local r78_0, r78_1, r78_2 = 0, 0, 0
  if #p78_0 < 5 then
    return r78_0, 1, r78_1, r78_2
  end
  local r78_3 = 1
  local r78_4 = #p78_0
  for r78_5 = 2, r78_4 do
    local r78_6 = p78_0:byte(r78_5)
    local r78_7 = p78_0:byte(r78_5 - 1)
    local r78_8 = r78_6 > 47 and r78_6 < 58
    local r78_9 = r78_7 > 47 and r78_7 < 58
    if r78_8 ~= r78_9 then
      r78_2 = r78_2 + 1
    end
    if r78_6 > 64 and r78_6 < 91 and r78_7 > 96 and r78_7 < 123
      or r78_7 > 64 and r78_7 < 91 and r78_6 > 96 and r78_6 < 123 then
      r78_1 = r78_1 + 1
    end
    if r0_66(r78_6) == r0_66(r78_7) then
      r78_0 = r78_0 + r78_3
      r78_3 = r78_3 + 1
    else
      r78_3 = 1
    end
  end
  return r78_0, r78_0 / #p78_0, r78_1, r78_2
end

function reportPersistedContext(p79_0, p79_1, p79_2)
  local r79_0 = string.lower(bm.get_imagepath())
  local r79_1 = bm.get_current_process_startup_info()
  local r79_2 = r79_1.command_line
  local r79_3 = MpCommon.GetPersistContextNoPath(p79_0)
  if r79_3 then
    for r79_4, r79_5 in ipairs(r79_3) do
      bm.add_related_string(p79_1, r79_5, bm.RelatedStringBMReport)
    end
  end
end

function reportAndSinkholeDNSTelemetry(p80_0, p80_1, p80_2)
  local r80_0 = MpCommon.GetPersistContextNoPath(p80_0)
  if r80_0 and #r80_0 > 0 then
    for r80_1, r80_2 in ipairs(r80_0) do
      if r80_2 then
        local r80_3 = string.format("BM_%s_%s", p80_0, r80_2)
        if 0 == MpCommon.GetPersistContextCountNoPath(r80_3) then
          bm.add_related_string("bmurl", r80_2, bm.RelatedStringBMReport)
          local r80_4 = string.find(r80_2, "_", 1, true)
          local r80_5 = string.sub(r80_2, 1, r80_4 - 1)
          local r80_6, r80_7
          if p80_2 or r80_5 == "dns-exfil.net" then
            local r80_8, r80_9 = MpCommon.AddDnsBlockListDomain(r80_5, 600)
            r80_6, r80_7 = r80_8, r80_9
          else
            r80_6, r80_7 = nil, nil
          end
          local r80_10 = MpCommon.GetPersistContextNoPath(r80_2)
          if r80_10 then
            for r80_11, r80_12 in ipairs(r80_10) do
              local r80_13 = bm.add_related_string
              local r80_14 = r80_5
              local r80_15 = r80_12 .. "." .. r80_14
              local r80_16 = bm.RelatedStringBMReport
              r80_14 = nil
              r80_13("bmurl", r80_15, r80_16)
            end
            MpCommon.AppendPersistContextNoPath(r80_3, "1", 600)
          end
          local r80_17 = r80_5
          local r80_18 = r80_6
          local r80_19 = r80_7
          return r80_17, r80_18, r80_19
        end
      end
    end
  end
end

function extractCommonSuffix(p81_0, p81_1)
  local r81_0 = #p81_0
  local r81_1, r81_2 = false, p81_1
  repeat
    p81_1 = p81_1 + 1
    local r81_3 = p81_0[1]
    local r81_4 = r81_3
    r81_3 = r81_4.byte
    local r81_5 = p81_0[1]
    local r81_6 = r81_3(r81_4, #r81_5 - p81_1)
    if r81_6 == 46 then
      r81_2 = p81_1
    end
    local r81_7 = r81_1
    for r81_8 = 2, r81_0 do
      if #p81_0[r81_8] < p81_1 or p81_0[r81_8]:byte(#p81_0[r81_8] - p81_1) ~= r81_6 then
        r81_7 = true
        break
      end
    end
    r81_1 = r81_7
  until r81_7
  p81_1 = p81_1 - 1
  local r81_9 = string.sub
  local r81_10 = p81_0[1]
  local r81_11 = p81_0[1]
  r81_9 = r81_9(r81_10, #r81_11 - p81_1)
  r81_10 = r81_2
  r81_11 = r81_9
  return r81_10, r81_11
end

function computeDataLength(p82_0, p82_1)
  local r82_0 = 0
  local r82_1 = {}
  local r82_2 = #p82_0[1] - p82_1
  local r82_3 = 0
  for r82_4, r82_5 in ipairs(p82_0) do
    table.insert(r82_1, string.sub(r82_5, 0, #r82_5 - p82_1))
    r82_0 = r82_0 + #r82_5 - p82_1
  end
  return r82_0, r82_2, r82_1
end

function routeBasedOnProcess(p83_0, p83_1)
  local r83_0 = 0
  if string.find(p83_0, "svchost.exe", 1, true) then
    r83_0 = mp.bitor(r83_0, 1)
  end
  if versioning.GetCloudBlockLevel() > 3 then
    r83_0 = mp.bitor(r83_0, 2)
  end
  local r83_1 = {
    [0] = "Telemetry", [1] = "SystemResolver", [2] = "CloudBlock", [3] = "CBSsystemResolver"
  }
  local r83_2 = 805306720 + 4 * p83_1 + r83_0
  return r83_2, r83_1[r83_0]
end

function computeReponseLength(p84_0)
  local r84_0 = nri.GetRawResponseBlob()
  if r84_0 then
    local r84_1 = #r84_0
    local r84_2, r84_3 = 0, 13
    while r84_2 < p84_0 do
      if not (r84_2 < 20) or not (r84_3 <= r84_1) then
        break
      end
      if mp.bitand(string.byte(r84_0, r84_3), 192) == 192 then
        r84_3 = r84_3 + 6
      else
        local r84_4 = string.find(r84_0, "\000", r84_3, true)
        if r84_4 then
          r84_3 = r84_4 + 5
        end
      end
      r84_2 = r84_2 + 1
    end
    return r84_1 - r84_3
  end
  return mp.CLEAN
end

function add_parents(p85_0, p85_1, p85_2)
  local r85_0 = ""
  local r85_1 = {}
  p85_1 = (p85_1 == nil or p85_1 > 5) and 5 or p85_1
  if p85_1 == 0 then
    return r85_1
  end
  local r85_2, r85_3, r85_4
  if p85_0 == nil then
    r85_4 = bm.get_current_process_startup_info()
    local r85_5, r85_6 = pcall(bm.get_process_relationships, r85_4.ppid)
    r85_2, r85_3 = r85_5, r85_6
  else
    local r85_7, r85_8 = pcall(bm.get_process_relationships, p85_0)
    r85_2, r85_3, r85_4 = r85_7, r85_8, nil
  end
  if r85_2 then
    if r85_3 == nil then
      return r85_1
    end
    p85_2 = p85_2 == nil and 1 or p85_2
    for r85_9, r85_10 in ipairs(r85_3) do
      if mp.bitand(r85_10.reason_ex, p85_2) == p85_2 and r85_10.ppid ~= nil then
        if r85_10.cmd_line then
          pcall(bm_AddRelatedFileFromCommandLine, r85_10.cmd_line)
        end
        bm.add_related_process(r85_10.ppid)
        local r85_11 = add_parents(r85_10.ppid, p85_1 - 1, p85_2)
        r85_1 = r85_11
        table.insert(r85_1, r85_10)
      end
    end
    if p85_0 == nil then
      table.insert(r85_1, r85_4)
    end
    return r85_1
  end
  return r85_1
end

function is_excluded_parent_proc_auto()
  local r86_0 = {
    ["ccmexec.exe"] = true, ["gpscript.exe"] = true, ["mpcmdrun.exe"] = true, ["mssense.exe"] = true,
    ["senseir.exe"] = true
  }
  return r0_0(r86_0)
end

function sms_untrusted_process()
  local r87_0 = add_parents()
  local r87_1 = {}
  for r87_2, r87_3 in ipairs(r87_0) do
    local r87_4 = MpCommon.IsFriendlyProcess(r87_3.ppid)
    if not r87_4 then
      bm.request_SMS(r87_3.ppid, "H")
      table.insert(r87_1, r87_3)
    end
  end
  return #r87_1 > 0, r87_1
end

function sms_untrusted_process_pid(p88_0)
  local r88_0 = add_parents(p88_0)
  local r88_1 = {}
  for r88_2, r88_3 in ipairs(r88_0) do
    local r88_4 = MpCommon.IsFriendlyProcess(r88_3.ppid)
    if not r88_4 then
      bm.request_SMS(r88_3.ppid, "H")
      table.insert(r88_1, r88_3)
    end
  end
  return #r88_1 > 0, r88_1
end

function multi_match_regex(p89_0, p89_1)
  if p89_0 and p89_1 then
    local r89_0, r89_1 = MpCommon.StringRegExpSearch(p89_1, p89_0)
    local r89_2 = {}
    while r89_0 do
      table.insert(r89_2, r89_1)
      local r89_3, r89_4 = string.find(p89_0, r89_1, 1, true)
      p89_0 = string.sub(p89_0, r89_4)
      r89_0, r89_1 = MpCommon.StringRegExpSearch(p89_1, p89_0)
    end
    return r89_2
  end
  return {}
end

function extractRansomNote(p90_0)
  if p90_0 == nil then
    return
  end
  local r90_0, r90_1 = pcall(mp.ContextualExpandEnvironmentVariables, p90_0)
  if r90_0 then
    p90_0 = r90_1
  end
  if not sysio.IsFileExists(p90_0) then
    return
  end
  local r90_2 = sysio.GetFileSize(p90_0)
  if r90_2 > 50000 then
    return
  end
  bm.add_related_file(p90_0)
  local r90_3, r90_4, r90_5, r90_6, r90_7, r90_8, r90_9 = "(?:---BEGIN ID---|Company Key: )(?:\\x0d\\x0a| )?([A-Za-z0-9+/=]*)(?:\\x0d\\x0a| |<)", "(\\b[a-fA-F0-9]{76}\\b)", "(\\b([13]{1}[a-km-zA-HJ-NP-Z1-9]{26,33}|bc1[a-z0-9]{39,59}|((bitcoincash|bchreg|bchtest):)?[qp][a-z0-9]{41}|[48][0-9AB][1-9A-HJ-NP-Za-km-z]{93}|0x[a-fA-F0-9]{40})\\b)", "((?i)(?:[\\\\A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\\.[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+)*|\"(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21\\x23-\\x5b\\x5d-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])*\")@(?:(?:[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?\\.)+[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?|\\[(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?|[A-Za-z0-9-]*[A-Za-z0-9]:(?:[\\x01-\\x08\\x0b\\x0c\\x0e-\\x1f\\x21-\\x5a\\x53-\\x7f]|\\\\[\\x01-\\x09\\x0b\\x0c\\x0e-\\x7f])+)\\]))", "((?i)(?:http|ftp|https):\\/\\/(?:[\\w_-]+(?:(?:\\.[\\w_-]+)+))(?:[\\w.,@?^=%&:\\/~+#-]*[\\w@?^=%&\\/~+#-])?|([a-zA-Z2-7]{1,56}\\.onion)(?:[\\w.,@?^=%&:\\/~+#-]*[\\w@?^=%&\\/~+#-])?)", "(\\b05[a-fA-F0-9]{64}\\b)", nil
  r90_9 = sysio.ReadFile(p90_0, 0, r90_2)

  local function r90_10(p91_0, p91_1)
    local r91_0 = p91_0
    if p91_1 == "emails" then
      local r91_1 = 1
      while #r91_0 >= r91_1 do
        if string.match(r91_0[r91_1], "\\") then
          table.remove(r91_0, r91_1)
        else
          r91_1 = r91_1 + 1
        end
      end
    end
    if p91_1 == "urls" then
      for r91_2, r91_3 in ipairs(r91_0) do
        if r91_0[r91_2]:sub(-1, -1) == "/" then
          r91_0[r91_2] = r91_0[r91_2]:sub(1, -2)
        end
      end
    end
    return r91_0
  end

  local r90_11 = {
    wallets = table_dedup(multi_match_regex(r90_9, r90_5)),
    emails = table_dedup(r90_10(multi_match_regex(r90_9, r90_6), "emails")),
    urls = table_dedup(r90_10(multi_match_regex(r90_9, r90_7), "urls")),
    tox_ids = table_dedup(multi_match_regex(r90_9, r90_4)),
    victim_ids = table_dedup(multi_match_regex(r90_9, r90_3)),
    session_ids = table_dedup(multi_match_regex(r90_9, r90_8))
  }
  local r90_12 = safeJsonSerialize(r90_11)
  r90_12 = MpCommon.Base64Encode(r90_12)
  bm.trigger_sig("RansomNoteContent", p90_0)
  bm.add_related_string("RansomNoteContent", r90_12, bm.RelatedStringBMReport)
  bm.add_related_string("RansomNoteContentLength", tostring(#r90_12), bm.RelatedStringBMReport)
  return true
end

function reportHeaders(p92_0)
  local r92_0 = {}
  p92_0 = not p92_0 and { "User-Agent" } or type(p92_0) == "string" and { p92_0 } or p92_0
  local r92_1, r92_2, r92_3 = ipairs(p92_0)
  for r92_4, r92_5 in r92_1, r92_2, r92_3 do
    local r92_6 = string.gsub
    r92_6 = r92_6(r92_5:lower(), "-", "")
    local r92_7 = nri.GetHttpRequestHeader(r92_5)
    r92_0[r92_6] = r92_7
  end
  r92_1 = nri.GetURI()
  if r92_1 then
    r92_0.uri = r92_1
  end
  nri.AddTelemetry(mp.bitor(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH),
      nri.Telemetry_QUERY),
    r92_0)
end

function isTrustedDomain(p93_0, p93_1)
  local r93_0 = nil
  if p93_0 and type(p93_0) == "string" then
    local r93_1 = {}
    local r93_2 = { SIG_CONTEXT = "BM", CONTEXT_SOURCE = p93_1 }
    local r93_3 = string.find(p93_0, "://", 1, true)
    if r93_3 then
      local r93_4 = { p93_0 }
      r93_0 = p93_0
      r93_1 = r93_4
    else
      local r93_5 = p93_0
      r93_1[1] = "http://" .. r93_5
      r93_5 = p93_0
      r93_1[2] = "http://www." .. r93_5
      r93_1[3] = "https://" .. p93_0
      r93_0 = p93_0
      r93_1[4] = "https://www." .. r93_0
    end
    local r93_6 = pcall
    local r93_7 = mp
    r93_0 = nil
    r93_0 = nil
    local r93_8, r93_9 = r93_6(r93_7.GetUrlReputation, r93_1, r93_2)
    if r93_8 and r93_9 and r93_9.urls then
      for r93_10, r93_11 in ipairs(r93_9.urls) do
        if r93_11.determination == 1 then
          return true
        end
      end
      return
    end
    return false
  end
  return false
end

function isTamperProtectionOn(p94_0)
  local r94_0, r94_1 = 60, "MpTamperProtectionState"
  p94_0 = p94_0 == nil or p94_0
  if p94_0 then
    if MpCommon.QueryPersistContextNoPath(r94_1, "off") then
      return false
    end
    if MpCommon.QueryPersistContextNoPath(r94_1, "on") then
      return true
    end
  end
  local r94_2 = sysio.RegOpenKey("HKLM\\SOFTWARE\\Microsoft\\Windows Defender\\Features")
  if r94_2 then
    local r94_3 = sysio.GetRegValueAsDword(r94_2, "TamperProtection")
    if r94_3 then
      if mp.bitand(r94_3, 1) == 1 then
        MpCommon.SetPersistContextNoPath(r94_1, { "on" }, r94_0)
        return r94_3
      end
      MpCommon.SetPersistContextNoPath(r94_1, { "off" }, r94_0)
      return false
    end
  end
  return false
end

function getTamperProtectionSource()
  local r95_0 = sysio.RegOpenKey("HKLM\\SOFTWARE\\Microsoft\\Windows Defender\\Features")
  local r95_1
  if r95_0 then
    r95_1 = sysio.GetRegValueAsDword(r95_0, "TamperProtectionSource")
  end
  return r95_1
end

function scrubData(p96_0)
  if p96_0 == nil then
    return nil
  end
  if #p96_0 > 0 then
    return crypto.Sha1Buffer(p96_0, 0, #p96_0)
  end
  return "da39a3ee5e6b4b0d3255bfef95601890afd80709"
end

function querySessionInformation(p97_0, p97_1)
  local r97_0 = {}
  for r97_1, r97_2 in pairs(p97_1) do
    local r97_3, r97_4 = pcall(MpCommon.QuerySessionInformation, p97_0, r97_2)
    if r97_3 and r97_4 then
      r97_0[r97_1] = r97_4
    end
  end
  if next(r97_0) == nil then
    return {}
  end
  return r97_0
end

function reportSessionInformationInclusive()
  local r98_0, r98_1 = pcall(r0_44)
  if r98_0 and r98_1 then
    bm.add_related_string("sessionInfo", safeJsonSerialize(r98_1), bm.RelatedStringBMReport)
    return r98_1
  end
  bm.add_related_string("sessioninfofail", r98_1, bm.RelatedStringBMReport)
  return {}
end

function reportSessionInformation()
  local r99_0 = bm.get_current_process_startup_info()
  if r99_0 == nil then
    return {}
  end
  local r99_1, r99_2 = false, false
  r99_2, r99_1 = pcall(MpCommon.QuerySessionInformation, r99_0.ppid, MpCommon.WTSIsRemoteSession)
  if r99_2 and r99_1 then
    local r99_3, r99_4 = pcall(r0_44)
    if r99_3 and r99_4 then
      bm.add_related_string("sessionInfo", safeJsonSerialize(r99_4), bm.RelatedStringBMReport)
      return r99_4
    end
    bm.add_related_string("sessioninfofail", r99_4, bm.RelatedStringBMReport)
  end
  return {}
end

function reportRelevantUntrustedEntities(p100_0)
  p100_0 = p100_0 or 0
  local r100_0 = add_parents()
  local r100_1 = {}
  for r100_2, r100_3 in ipairs(r100_0) do
    if not MpCommon.IsFriendlyProcess(r100_3.ppid) then
      if r100_3.image_Path then
        table.insert(r100_1, r100_3.image_path)
        if p100_0 == 0 then
          bm.add_related_file(r100_3.image_path)
        end
      end
      pcall(bm.request_SMS, r100_3.ppid, "H")
    end
    local r100_4 = mp.GetProcessCommandLine(r100_3.ppid)
    if r100_4 then
      local r100_5, r100_6 = pcall(mp.GetExecutablesFromCommandLine, r100_4)
      if r100_5 and r100_6 then
        for r100_7, r100_8 in ipairs(r100_6) do
          r100_8 = mp.ContextualExpandEnvironmentVariables(r100_8)
          if r100_8 then
            local r100_9 = mp.IsKnownFriendlyFile(r100_8, true, true)
            if r100_9 == nil or r100_9 == false then
              if p100_0 == 1 then
                bm.add_threat_file(r100_8)
              end
              if p100_0 == 0 then
                bm.add_related_file(r100_8)
              end
              table.insert(r100_1, r100_8)
            end
          end
        end
      end
      local r100_10, r100_11 = pcall(mp.GetInlineScriptsFromCommandLine, r100_4)
      if r100_10 and r100_11 then
        for r100_12, r100_13 in ipairs(r100_11) do
          r100_13 = mp.ContextualExpandEnvironmentVariables(r100_13)
          if r100_13 and string.match(r100_13, "^[%a]:\\") then
            local r100_14 = mp.IsKnownFriendlyFile(r100_13, true, true)
            if r100_14 == nil or r100_14 == false then
              if p100_0 == 1 then
                bm.add_threat_file(r100_13)
              end
              if p100_0 == 0 then
                bm.add_related_file(r100_13)
              end
              table.insert(r100_1, r100_13)
            end
          end
        end
      end
    end
  end
  return r100_1
end

function reportRelevantUntrustedEntitiesForPid(p101_0)
  local r101_0 = {}
  while p101_0 do
    local r101_1 = MpCommon.GetImagePathFromPid(p101_0)
    local r101_2 = mp.GetProcessCommandLine(p101_0)
    local r101_3 = MpCommon.IsFriendlyProcess(p101_0)
    if not r101_3 and r101_1 then
      table.insert(r101_0, r101_1)
    end
    if r101_2 then
      local r101_4, r101_5 = pcall(mp.GetExecutablesFromCommandLine, r101_2)
      if r101_4 and r101_5 then
        for r101_6, r101_7 in ipairs(r101_5) do
          r101_7 = mp.ContextualExpandEnvironmentVariables(r101_7)
          if r101_7 then
            local r101_8 = mp.IsKnownFriendlyFile(r101_7, true, false)
            if r101_8 == nil or r101_8 == false then
              local r101_9, r101_10, r101_11 = false, 0, 0
              local r101_12 = MpCommon.PathToWin32Path(r101_7)
              if r101_12 and string.match(r101_12, "^[%a]:\\") then
                local r101_13 = sysio.IsPathAVExcluded(r101_12, false)
                local r101_14 = sysio.GetFileSize(r101_12)
                if sysio.IsFileExists(r101_12) then
                  local r101_15 = sysio.GetFileLastWriteTime(r101_12)
                  r101_15 = r101_15 / 10000000 - 11644473600
                  r101_11 = MpCommon.GetCurrentTimeT() - r101_15
                  local r101_16 = {}
                  r101_16.path = r101_7
                  r101_16.isAVExcluded = r101_13
                  r101_16.size = r101_14
                  r101_16.age = r101_11
                  table.insert(r101_0, r101_16)
                end
              end
            end
          end
        end
      end
      local r101_17, r101_18 = pcall(mp.GetInlineScriptsFromCommandLine, r101_2)
      if r101_17 and r101_18 then
        for r101_19, r101_20 in ipairs(r101_18) do
          r101_20 = mp.ContextualExpandEnvironmentVariables(r101_20)
          if r101_20 then
            local r101_21 = mp.IsKnownFriendlyFile(r101_20, true, false)
            if r101_21 == nil or r101_21 == false then
              local r101_22 = false
              local r101_23 = 0
              local r101_24 = 0
              local r101_25 = MpCommon.PathToWin32Path(r101_20)
              if r101_25 and string.find(r101_25, "^[%a]:\\") then
                local r101_26 = sysio.IsPathAVExcluded(r101_25, false)
                local r101_27 = sysio.GetFileSize(r101_25)
                if sysio.IsFileExists(r101_25) then
                  local r101_28 = sysio.GetFileLastWriteTime(r101_25)
                  r101_28 = r101_28 / 10000000 - 11644473600
                  r101_24 = MpCommon.GetCurrentTimeT() - r101_28
                  local r101_29 = {}
                  r101_29.path = r101_20
                  r101_29.isAVExcluded = r101_26
                  r101_29.size = r101_27
                  r101_29.age = r101_24
                  table.insert(r101_0, r101_29)
                end
              end
            end
          end
        end
      end
    end
    local r101_30 = mp.GetParentProcInfo(p101_0)
    if not r101_30 then
      break
    end
    p101_0 = r101_30.ppid
  end
  return r101_0
end

function reportAVExcludedEntities()
  local r102_0 = bm.get_current_process_startup_info()
  local r102_1 = add_parents(r102_0)
  table.insert(r102_1, r102_0)
  local r102_2 = {}
  for r102_3, r102_4 in ipairs(r102_1) do
    local r102_5 = mp.GetProcessCommandLine(r102_4.ppid)
    if r102_5 then
      local r102_6, r102_7 = pcall(mp.GetExecutablesFromCommandLine, r102_5)
      if r102_6 and r102_7 then
        for r102_8, r102_9 in ipairs(r102_7) do
          r102_9 = mp.ContextualExpandEnvironmentVariables(r102_9)
          if r102_9 then
            local r102_10 = MpCommon.PathToWin32Path(r102_9)
            if r102_10 then
              local r102_11 = sysio.IsPathAVExcluded(r102_10, false)
              if r102_11 then
                table.insert(r102_2, r102_10)
              end
            end
          end
        end
      end
      local r102_12, r102_13 = pcall(mp.GetInlineScriptsFromCommandLine, r102_5)
      if r102_12 and r102_13 then
        for r102_14, r102_15 in ipairs(r102_13) do
          r102_15 = mp.ContextualExpandEnvironmentVariables(r102_15)
          if r102_15 then
            local r102_16 = MpCommon.PathToWin32Path(r102_15)
            if r102_16 then
              local r102_17 = sysio.IsPathAVExcluded(r102_16, false)
              if r102_17 then
                table.insert(r102_2, r102_16)
              end
            end
          end
        end
      end
    end
  end
  if next(r102_2) then
    r102_2 = table_dedup_caseinsensitive(r102_2)
    bm.add_related_string("AVExcludedEntities", safeJsonSerialize(r102_2), bm.RelatedStringBMReport)
  end
  return r102_2
end

function recursiveTriggerSig(p103_0, p103_1, p103_2, p103_3)
  bm.trigger_sig(p103_0, p103_1, p103_2)
  local r103_0, r103_1 = bm.get_process_relationships(p103_2)
  if r103_1 ~= nil and next(r103_1) ~= nil then
    local r103_2 = 1
    for r103_3, r103_4 in ipairs(r103_1) do
      if r103_4.ppid ~= nil and mp.bitand(r103_4.reason_ex, 1) == 1 and p103_3 + r103_2 < 500 then
        local r103_5, r103_6 = recursiveTriggerSig, p103_1
        local r103_7 = r103_4.ppid
        r103_6 = r103_6 .. ";" .. r103_7
        r103_5 = r103_5(p103_0, r103_6, r103_4.ppid, p103_3 + r103_2)
        r103_2 = r103_2 + r103_5
      end
    end
    return r103_2
  end
  return 1
end

function reportGenericRansomware(p104_0, p104_1)
  local r104_0 = {}
  local r104_1 = safeJsonDeserialize(p104_0)
  r104_0.gen_ransom_meta = r104_1
  r104_0.session_info = reportSessionInformation()
  p104_1 = p104_1 or false
  if p104_1 and versioning.IsSeville() then
    bm.set_detection_string(safeJsonSerialize(r104_0))
  end
  add_parents()
  if r104_1 ~= nil
    and r104_1.file_list ~= nil
    and r104_1.appended_ext ~= nil
    and r104_1.proc_info ~= nil
    and r104_1.magic_mismatch ~= nil then
    local r104_2 = bm.get_current_process_startup_info()
    r104_2 = r104_2 == nil and -2 or r104_2.ppid
    local r104_3 = "FileChain_SubSet:"
    bm.add_related_file(r104_1.cur_image_path)
    local r104_4 = bm.add_related_string
    local r104_5, r104_6 = r104_1.proc_info, r104_2
    local r104_7 = "old <" .. r104_5 .. "> new <" .. r104_6 .. ">"
    r104_5 = bm.RelatedStringBMReport
    r104_6 = nil
    r104_4("debug_proc_info", r104_7, r104_5)
    bm.add_related_string("ransom_extension", r104_1.appended_ext, bm.RelatedStringBMReport)
    bm.add_related_string("magic_mismatch", tostring(r104_1.magic_mismatch),
      bm.RelatedStringBMReport)
    local r104_8, r104_9, r104_10 = pairs(r104_1.file_list)
    for r104_11, r104_12 in r104_8, r104_9, r104_10 do
      local r104_13 = string.find
      r104_13 = r104_13(r104_12, "\\[^\\]*$") or 0
      local r104_14 = string.find(r104_12, ".", r104_13, true)
      if r104_14 ~= nil then
        local r104_15 = string.sub(r104_12, r104_13 + 1, r104_14 - 1)
        local r104_16 = r104_3
        local r104_17 = crypto.CRC32Buffer(-1, r104_15, 0, #r104_15)
        local r104_18 = r104_16 .. r104_17
        r104_16 = r104_18
        r104_17 = ";"
        r104_3 = r104_16 .. r104_17 .. string.sub(r104_12, r104_14 + 1) .. ";"
      end
    end
    bm.add_related_string("ransom_files_sub", r104_3, bm.RelatedStringBMReport)
    r104_8, r104_9 = pcall(reportBmInfo)
    if not r104_8 and r104_9 then
      bm.add_related_string("bmInfoFailReason", tostring(r104_9), bm.RelatedStringBMReport)
    end
    return mp.INFECTED
  end
  return mp.CLEAN
end

function isAttrBadMaceRep(p105_0)
  local function r105_0(p106_0)
    AppendToRollingQueue("MaceNoRep", p106_0, 1, 86400)
  end

  local function r105_1(p107_0)
    return IsKeyInRollingQueue("MaceNoRep", p107_0, true)
  end

  if p105_0 and (p105_0 == 28688 or p105_0 == 28674) then
    if mp.SIGATTR_LOG_SZ == 0 then
      return mp.CLEAN
    end
    reportHeaders({ "Host", "User-Agent" })
    local r105_2 = nil
    for r105_3 = mp.SIGATTR_LOG_SZ, 1, -1 do
      local r105_4 = sigattr_tail[r105_3]
      if p105_0 == 28688
        and r105_4.attribute == p105_0
        and r105_4.matched
        and r105_4.utf8p1
        and r105_4.np2 then
        r105_2 = string.format("%s:%d", r105_4.utf8p1, r105_4.np2)
        break
      end
      if p105_0 == 28674 and r105_4.attribute == p105_0 and r105_4.matched and r105_4.utf8p1 then
        r105_2 = r105_4.utf8p1
        break
      end
    end
    if r105_2 then
      if not r105_1(r105_2) and r0_2(r105_2) then
        return true
      end
      r105_0(r105_2)
      return false
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

function maceSendConfig(p108_0)
  local r108_0 = GetRollingQueueKeys(p108_0)
  if r108_0 ~= nil and type(r108_0) == "table" then
    for r108_1, r108_2 in ipairs(r108_0) do
      local r108_3 = 512
      for r108_4 = 1, #r108_2, r108_3 do
        local r108_5 = string.format("mace_%d", r108_4 == 1 and r108_4 - 1 or (r108_4 - 1) / r108_3)
        local r108_6 = string.sub(r108_2, r108_4, r108_4 + r108_3 - 1)
        bm.add_related_string(r108_5, r108_6, bm.RelatedStringBMReport)
      end
      if versioning.IsSeville() then
        bm.set_detection_string(r108_2)
      end
      break
    end
  end
end

function reportRelatedBmHits()
  local r109_0 = mp.enum_mpattributesubstring("Behavior:")
  if r109_0 and #r109_0 > 0 then
    for r109_1, r109_2 in ipairs(r109_0) do
      bm.add_related_string("RelatedBMHits", r109_2, bm.RelatedStringBMReport)
    end
  end
end

function addChildrenAsThreat(p110_0)
  local r110_0 = p110_0
  if not (r110_0 and r110_0 ~= "") then
    local r110_1, r110_2 = pcall(bm.get_current_process_startup_info)
    if not (r110_1 and r110_2 and r110_2.ppid) then
      return
    end
    r110_0 = r110_2.ppid
  end
  local r110_3, r110_4, r110_5 = pcall(bm.get_process_relationships, r110_0)
  if not r110_3 then
    return
  end
  for r110_6, r110_7 in ipairs(r110_5) do
    pcall(bm.add_threat_process, r110_7.ppid)
  end
end

function takeMemorySnapshot(p111_0)
  local r111_0, r111_1 = pcall(bm.get_current_process_startup_info)
  if not (r111_0 and r111_1 and r111_1.ppid) then
    return
  end
  local r111_2 = mp.enum_mpattributesubstring("")
  local r111_3 = {}
  local r111_4 = ""
  for r111_5, r111_6 in ipairs(r111_2) do
    if not r111_3[r111_6] then
      r111_3[r111_6] = true
      r111_4 = r111_4 .. r111_6 .. ";"
    end
  end
  local r111_7 = bm.get_imagepath()
  local r111_8, r111_9 = bm.get_process_relationships()
  local r111_10, r111_11 = nil, nil
  if r111_8 then
    for r111_12, r111_13 in ipairs(r111_8) do
      local r111_14 = r111_13.image_path
      local r111_15 = r111_13.cmd_line
      local r111_16 = r111_13.reason_ex
      r111_10 = string.format("%d::%s::%s", r111_16, r111_14, r111_15)
      break
    end
  end
  if r111_9 then
    for r111_17, r111_18 in ipairs(r111_9) do
      local r111_19 = r111_18.image_path
      local r111_20 = r111_18.cmd_line
      local r111_21 = r111_18.reason_ex
      r111_11 = string.format("%d::%s::%s", r111_21, r111_19, r111_20)
      break
    end
  end
  local r111_22 = {
    v = 2, fr = MpCommon.IsFriendlyProcess(r111_1.ppid),
    pr = string.format("%s::%s", r111_7, r111_1.command_line), pa = r111_10, ch = r111_11,
    bh = r111_4, hs = p111_0
  }
  bm.add_related_string("mem_082e767d", safeJsonSerialize(r111_22), bm.RelatedStringBMReport)
end

function triggerMemoryScanOnProcessTree(p112_0, p112_1, p112_2, p112_3, p112_4)
  if bm.trigger_sig ~= nil and (p112_0 or p112_1) then
    local r112_0, r112_1 = pcall(bm.get_current_process_startup_info)
    if not r112_0 then
      return
    end
    local r112_2, r112_3, r112_4 = pcall(bm.get_process_relationships, r112_1.ppid)
    if not r112_2 then
      return
    end
    local r112_5 = "TriggerMemoryScan"
    local r112_6 = string.format("Delay:%d;Type:%s;Origin:%s;", p112_3, p112_2, p112_4)
    pcall(bm.trigger_sig, r112_5, r112_6, r112_1.ppid)
    if p112_1 then
      for r112_7, r112_8 in ipairs(r112_3) do
        pcall(bm.trigger_sig, r112_5, r112_6, r112_8.ppid)
      end
    end
    if p112_0 then
      for r112_9, r112_10 in ipairs(r112_4) do
        pcall(bm.trigger_sig, r112_5, r112_6, r112_10.ppid)
      end
    end
  end
end

function triggerMemQueryOnProcess(p113_0, p113_1, p113_2)
  local r113_0, r113_1, r113_2 = nil, "", ""
  local r113_3 = p113_2 or ""
  if p113_0 ~= nil and p113_0:sub(1, 4) == "pid:" then
    local r113_4 = "MemQueryTrigger:" .. p113_1
    r113_0 = p113_1
    local r113_5 = r113_3
    local r113_6 = "originsig:" .. r113_0 .. ";extradata:" .. r113_5
    if bm.trigger_sig == nil then
      local r113_7 = pcall
      local r113_8 = MpCommon
      r113_0 = nil
      r113_7(r113_8.BmTriggerSig, p113_0, r113_4, r113_6)
    else
      local r113_9 = pcall
      local r113_10 = bm
      r113_0 = nil
      r113_9(r113_10.trigger_sig, r113_4, r113_6, p113_0)
    end
  end
end

function setMalwareManifest(p114_0, p114_1)
  local r114_0 = "malware_manifest"
  p114_1 = p114_1 == 0 and 3600 or p114_1
  if #p114_0 > 0 then
    MpCommon.SetPersistContextNoPath(r114_0, p114_0, p114_1)
  end
end

function getMalwareManifest()
  local r115_0, r115_1 = "malware_manifest", nil
  if MpCommon.GetPersistContextCountNoPath(r115_0) > 0 then
    r115_1 = MpCommon.GetPersistContextNoPath(r115_0)
  end
  return r115_1
end

function isKnownFileExtension(p116_0, p116_1)
  if p116_0 == nil then
    return
  end
  local r116_0 = p116_0:match("%.[^/%.]+$")
  if r116_0 == nil then
    return
  end
  if p116_1 == nil or p116_1 == true then
    r116_0 = r116_0 .. '"'
  end
  local r116_1 = string.find('.cpt".gpg".enc".e"', r116_0, 1, true)
  if r116_1 then
    return false
  end
  return mp.GetExtensionClass(string.lower(r116_0)) ~= 0
end

function isMultiExtensionFileName(p117_0)
  if p117_0 == nil or p117_0 == "" then
    return false
  end
  return p117_0:match("%.[^/]-%.[^/]-$") ~= nil
end

function extractAllFileNameExtensions(p118_0)
  local r118_0 = {}
  for r118_1 in p118_0:gmatch("%.[^%.]+") do
    table.insert(r118_0, r118_1)
  end
  return r118_0, #r118_0
end

function isFileExtensionOfInterest(p119_0, p119_1)
  if p119_0 == nil then
    return false
  end
  local r119_0 = p119_0:match("%.[^/%.]+$")
  if r119_0 == nil then
    return false
  end
  if p119_1 == nil or p119_1 == true then
    r119_0 = r119_0 .. '"'
  end
  local r119_1 = mp.GetExtensionClass(string.lower(r119_0))
  if r119_1 == 4 or r119_1 == 0 then
    return false
  end
  return true
end

function GetExtensionClassEx(p120_0, p120_1)
  if p120_0 == nil then
    return
  end
  if p120_1 == nil or p120_1 == true then
    p120_0 = p120_0 .. '"'
  end
  return (mp.GetExtensionClass(p120_0))
end

function addRelatedProcess()
  local r121_0, r121_1, r121_2 = pcall(bm.get_process_relationships)
  if not r121_0 then
    return
  end
  for r121_3, r121_4 in ipairs(r121_1) do
    if r121_4.image_path ~= nil then
      bm.add_related_process(r121_4.ppid)
    end
  end
  for r121_5, r121_6 in ipairs(r121_2) do
    if r121_6.image_path ~= nil then
      bm.add_related_process(r121_6.ppid)
    end
  end
end

function IsProcessExcludedFromRansomwareAnalysis()
  local r122_0 = bm.get_current_process_startup_info()
  local r122_1 = bm.get_imagepath()
  if r122_0 ~= nil
    and r122_0.ppid ~= nil
    and r122_1 ~= nil
    and r122_0.command_line ~= nil
    and r122_0.command_line ~= "" then
    if IsExcludedByImagePath(r122_1) then
      return true
    end
    if r0_45(r122_1, r122_0.command_line) then
      return true
    end
    if isParentPackageManager(r122_0.ppid, false) then
      return true
    end
    return false
  end
  return true
end

function analyzeRansomwarePattern1()
  local r123_0 = mp.SIGATTR_LOG_SZ
  local r123_1 = {}
  local r123_2 = {}
  local r123_3 = {}
  local r123_4 = {}
  local r123_5, r123_6, r123_7, r123_8 = 150000000, 0, 0, 0
  if r123_5 < bm.GetSignatureMatchDuration() then
    return mp.CLEAN
  end
  if IsProcessExcludedFromRansomwareAnalysis() == true then
    return mp.CLEAN
  end
  local r123_9 = bm.get_imagepath()
  if r123_9 ~= nil and r123_9 ~= "" then
    for r123_10 = 1, r123_0 do
      if sigattr_tail[r123_10].attribute == 16384 then
        local r123_11 = sigattr_tail[r123_10].utf8p1
        local r123_12 = GetFileEntropy(r123_11)
        if r123_2[r123_11] == nil and r123_12 ~= nil and r123_12 >= 7 then
          r123_2[r123_11] = true
          local r123_13 = r123_11:match("%.[^/%.]+$")
          if isKnownFileExtension(r123_11) == false
            and IsRansomwareProcessImagePathExtensionExcluded(r123_9, r123_13) == false then
            bm.add_related_file(r123_11)
            if r123_13 ~= nil then
              if r123_1[r123_13] == nil then
                r123_6 = r123_6 + 1
                r123_1[r123_13] = 1
              else
                r123_1[r123_13] = r123_1[r123_13] + 1
              end
            end
            local r123_14 = r123_11:match("[^>]*[\\/$]")
            if r123_14 ~= nil then
              if r123_4[r123_14] == nil then
                r123_7 = r123_7 + 1
                r123_4[r123_14] = 1
              else
                r123_4[r123_14] = r123_4[r123_14] + 1
              end
            end
          end
        end
      end
    end
    if r123_6 == 0 then
      return mp.CLEAN
    end
    for r123_15 = 1, r123_0 do
      if sigattr_tail[r123_15].attribute == 16387 then
        local r123_16 = sigattr_tail[r123_15].utf8p1
        if r123_2[r123_16] == nil and r123_3[r123_16] == nil then
          bm.add_related_file(r123_16)
          r123_3[r123_16] = true
          local r123_17 = r123_16:match("%.[^/%.]+$")
          if isFileExtensionOfInterest(r123_16)
            and IsRansomwareProcessImagePathExtensionExcluded(r123_9, r123_17) == false then
            local r123_18 = r123_16:match("[^>]*[\\/$]")
            if r123_18 ~= nil and r123_4[r123_18] ~= nil then
              r123_8 = r123_8 + 1
              if r123_4[r123_18] == 1 then
                r123_4[r123_18] = nil
              else
                r123_4[r123_18] = r123_4[r123_18] - 1
              end
            end
          end
        end
      end
    end
    if r123_8 == 0 then
      return mp.CLEAN
    end
    local r123_19 = 0
    for r123_20, r123_21 in pairs(r123_1) do
      if r123_19 < r123_21 then
        r123_19 = r123_21
      end
    end
    if r123_6 == 1 and r123_19 >= 5 and r123_7 == 1 and r123_8 >= 5 then
      addRelatedProcess()
      reportRelatedBmHits()
      local r123_22 = safeJsonSerialize(r123_2)
      bm.add_related_string("file_metadata", r123_22, bm.RelatedStringBMReport)
      return mp.INFECTED
    end
    if r123_6 < 3 and r123_19 >= 10 and r123_7 >= 2 and r123_8 >= 3 then
      addRelatedProcess()
      reportRelatedBmHits()
      local r123_23 = safeJsonSerialize(r123_2)
      bm.add_related_string("file_metadata", r123_23, bm.RelatedStringBMReport)
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

local function r0_67(p124_0, p124_1, p124_2)
  local r124_0 = p124_2[p124_1]
  if r124_0 == nil then
    r124_0 = IsRansomwareProcessImagePathExtensionExcluded(p124_0, p124_1)
    p124_2[p124_1] = r124_0
  end
  return r124_0
end

function analyzeRansomwarePattern2(p125_0)
  local r125_0 = mp.SIGATTR_LOG_SZ
  local r125_1 = {}
  local r125_2 = {}
  local r125_3 = {}
  local r125_4 = {}
  local r125_5, r125_6, r125_7 = 50000000, 0, 0
  if r125_5 < bm.GetSignatureMatchDuration() then
    return mp.CLEAN
  end
  if IsProcessExcludedFromRansomwareAnalysis() == true then
    return mp.CLEAN
  end
  local r125_8 = bm.get_imagepath()
  if r125_8 ~= nil and r125_8 ~= "" then
    for r125_9 = 1, r125_0 do
      if sigattr_tail[r125_9].attribute == 16386 then
        local r125_10 = sigattr_tail[r125_9].utf8p1
        local r125_11 = sigattr_tail[r125_9].utf8p2
        local r125_12 = r125_10:match("[^>]*[\\/$]")
        local r125_13 = r125_11:match("[^>]*[\\/$]")
        local r125_14 = r125_10:match("%.[^/%.]+$")
        local r125_15 = r125_11:match("%.[^/%.]+$")
        if r125_13 ~= nil
          and r125_12 ~= nil
          and r125_12 == r125_13
          and r125_14 ~= nil
          and r125_15 ~= nil
          and r125_15 ~= r125_14
          and r125_3[r125_10] == nil then
          r125_3[r125_10] = true
          if isFileExtensionOfInterest(r125_11)
            and isKnownFileExtension(r125_10) == false
            and r0_67(r125_8, r125_14, r125_2) == false then
            local r125_16 = GetFileEntropy(r125_10)
            if r125_16 == nil then
              r125_3[r125_10] = -1
            else
              r125_3[r125_10] = r125_16
              if r125_16 >= 6 then
                bm.add_related_file(r125_10)
                if r125_14 ~= nil then
                  if r125_1[r125_14] == nil then
                    r125_6 = r125_6 + 1
                    r125_1[r125_14] = 1
                  else
                    r125_1[r125_14] = r125_1[r125_14] + 1
                  end
                end
                local r125_17 = r125_10:match("[^>]*[\\/$]")
                if r125_17 ~= nil then
                  if r125_4[r125_17] == nil then
                    r125_7 = r125_7 + 1
                    r125_4[r125_17] = 1
                  else
                    r125_4[r125_17] = r125_4[r125_17] + 1
                  end
                end
              end
            end
          end
        end
      end
    end
    if r125_6 == 0 then
      return mp.CLEAN
    end
    local r125_18 = 0
    for r125_19, r125_20 in pairs(r125_1) do
      if r125_18 < r125_20 then
        r125_18 = r125_20
      end
    end
    p125_0 = (p125_0 == nil or p125_0 < 1) and 2 or p125_0
    if r125_6 < 3 and r125_18 >= 10 and p125_0 <= r125_7 then
      addRelatedProcess()
      reportRelatedBmHits()
      local r125_21 = safeJsonSerialize(r125_3)
      bm.add_related_string("file_metadata", r125_21, bm.RelatedStringBMReport)
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

function analyzeRansomwarePattern4(p126_0)
  local r126_0 = mp.SIGATTR_LOG_SZ
  local r126_1 = {}
  local r126_2 = {}
  local r126_3 = {}
  local r126_4 = {}
  local r126_5, r126_6, r126_7 = 150000000, 0, 0
  if r126_5 < bm.GetSignatureMatchDuration() then
    return mp.CLEAN
  end
  if IsProcessExcludedFromRansomwareAnalysis() == true then
    return mp.CLEAN
  end
  local r126_8 = bm.get_imagepath()
  if r126_8 ~= nil and r126_8 ~= "" then
    for r126_9 = 1, r126_0 do
      if sigattr_tail[r126_9].attribute == 16386 then
        local r126_10 = sigattr_tail[r126_9].utf8p1
        local r126_11 = sigattr_tail[r126_9].utf8p2
        local r126_12 = r126_10:match("[^>]*[\\/$]")
        local r126_13 = r126_11:match("[^>]*[\\/$]")
        local r126_14 = r126_10:match("%.[^/%.]+$")
        local r126_15 = r126_11:match("%.[^/%.]+$")
        if r126_13 ~= nil
          and r126_12 ~= nil
          and r126_12 == r126_13
          and r126_14 ~= nil
          and r126_15 ~= nil
          and r126_15 ~= r126_14
          and isFileExtensionOfInterest(r126_11)
          and r0_67(r126_8, r126_14, r126_2) == false
          and r126_3[r126_10] == nil then
          local r126_16 = GetFileEntropy(r126_10)
          if r126_16 == nil then
            r126_3[r126_10] = -1
          else
            r126_3[r126_10] = r126_16
            if r126_16 >= 6 then
              bm.add_related_file(r126_10)
              if r126_1[r126_14] == nil then
                r126_6 = r126_6 + 1
                r126_1[r126_14] = 1
              else
                r126_1[r126_14] = r126_1[r126_14] + 1
              end
              if r126_4[r126_12] == nil then
                r126_7 = r126_7 + 1
                r126_4[r126_12] = 1
              else
                r126_4[r126_12] = r126_4[r126_12] + 1
              end
            end
          end
        end
      end
    end
    local r126_17 = 0
    for r126_18, r126_19 in pairs(r126_1) do
      if r126_17 < r126_19 then
        r126_17 = r126_19
      end
    end
    if r126_6 ~= 0 and (r126_7 ~= 1 or not (r126_17 < 15)) then
      p126_0 = (p126_0 == nil or p126_0 < 1) and 2 or p126_0
      if r126_6 < 3 and (r126_17 >= 15 and p126_0 <= r126_7 or r126_17 >= 20) then
        addRelatedProcess()
        reportRelatedBmHits()
        local r126_20 = safeJsonSerialize(r126_3)
        bm.add_related_string("file_metadata", r126_20, bm.RelatedStringBMReport)
        return mp.INFECTED
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

local function r0_68(p127_0, p127_1, p127_2, p127_3)
  local r127_0, r127_1, r127_2 = 2, 15, 10
  local r127_3 = versioning.GetCloudBlockLevel
  r127_3 = r127_3() >= 4
  if p127_0 == "NEW_FILE_CREATED" then
    r127_0 = 3
  elseif p127_0 == "FILE_RENAMED_WITH_UNIQUE_EXTN" then
    if r127_3 then
      r127_1, r127_2 = 15, 5
    end
  elseif p127_0 == "FILE_RENAMED_WITH_KNOWN_EXTN" then
    if r127_3 then
      r127_1, r127_2 = 10, 5
    else
      r127_1, r127_2 = 20, 15
    end
  end
  if p127_1 ~= 0 and (p127_2 ~= 1 or not (p127_3 < r127_1)) then
    if p127_1 < 3
      and (r127_2 <= p127_3 and r127_0 <= p127_2
        or p127_0 ~= "NEW_FILE_CREATED" and r127_1 <= p127_3) then
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

function analyzeRansomwarePattern5(p128_0, p128_1)
  if p128_0 ~= nil and p128_0 ~= "" and p128_1 ~= nil and p128_1 ~= "" then
    local r128_0 = {}
    local r128_1 = {}
    local r128_2 = {}
    local r128_3, r128_4 = 0, 0
    local r128_5 = p128_1 == "NEW_FILE_CREATED" and 10 or 5
    if MpCommon.GetPersistContextCountNoPath(p128_0) < r128_5 then
      return mp.CLEAN
    end
    local r128_6 = MpCommon.GetPersistContextNoPath(p128_0)
    if r128_6 ~= nil then
      local r128_7, r128_8, r128_9 = ipairs(r128_6)
      for r128_10, r128_11 in r128_7, r128_8, r128_9 do
        if r128_1[r128_11] == nil then
          local r128_12 = GetFileEntropy(r128_11)
          if r128_12 == nil then
            r128_1[r128_11] = -1
          else
            r128_1[r128_11] = r128_12
            if r128_12 >= 6 then
              local r128_13 = r128_11:match("%.[^/%.]+$")
              bm.add_related_file(r128_11)
              if r128_13 ~= nil then
                if r128_0[r128_13] == nil then
                  r128_3 = r128_3 + 1
                  r128_0[r128_13] = 1
                else
                  r128_0[r128_13] = r128_0[r128_13] + 1
                end
              end
              local r128_14 = r128_11:match("[^>]*[\\/$]")
              if r128_14 ~= nil then
                if r128_2[r128_14] == nil then
                  r128_4 = r128_4 + 1
                  r128_2[r128_14] = 1
                else
                  r128_2[r128_14] = r128_2[r128_14] + 1
                end
              end
            end
          end
        end
      end
    end
    local r128_15 = 0
    local r128_16, r128_17, r128_18 = pairs(r128_0)
    for r128_19, r128_20 in r128_16, r128_17, r128_18 do
      if r128_15 < r128_20 then
        r128_15 = r128_20
      end
    end
    r128_16 = r0_68(p128_1, r128_3, r128_4, r128_15)
    if r128_16 == mp.INFECTED then
      addRelatedProcess()
      reportRelatedBmHits()
      local r128_21 = safeJsonSerialize(r128_1)
      bm.add_related_string("file_metadata", r128_21, bm.RelatedStringBMReport)
      bm.add_related_string("process_context", p128_0, bm.RelatedStringBMReport)
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

function bm_AddRelatedFileFromCommandLine(p129_0, p129_1, p129_2, p129_3, p129_4)
  if p129_0 == nil or #p129_0 <= 0 then
    return
  end
  if string.lower(p129_0) == "bm" then
    local r129_0 = bm.get_current_process_startup_info().ppid
    if r129_0 ~= nil then
      p129_0 = mp.GetProcessCommandLine(r129_0)
      if not p129_0 then
        return
      end
      p129_0 = string.lower(p129_0)
    end
  end
  local r129_1 = get_filepaths_from_string(p129_0, nil, true)
  for r129_2 in p129_0:gmatch("[a-zA-Z]:\\[^%s]+") do
    table.insert(r129_1, r129_2)
  end
  for r129_3, r129_4 in p129_0:gmatch("(['\"])([a-zA-Z]:\\.-)%1") do
    table.insert(r129_1, r129_4)
  end
  if p129_3 ~= nil and mp.bitand(p129_3, 8) == 8 and string.find(p129_0, ",", 1, true) then
    local r129_5, r129_6 = string.gsub(p129_0, ",", "")
    if r129_6 <= 20 then
      for r129_7 in (string.gmatch(p129_0, "[^,]+")) do
        local r129_8 = string.gsub(r129_7, "^%s+", "")
        r129_7 = r129_8
        r129_8 = string
        r129_8 = r129_8.gsub
        r129_8 = r129_8(r129_7, "%s+$", "")
        r129_7 = r129_8
        r129_8 = table
        r129_8 = r129_8.insert
        r129_8(r129_1, r129_7)
      end
    end
  end
  if r129_1 == nil or #r129_1 <= 0 then
    return
  end
  local r129_9 = type(p129_1)
  local r129_10 = p129_2 == nil and 4 or p129_2
  local r129_11 = {}
  for r129_12, r129_13 in ipairs(r129_1) do
    if p129_3 ~= nil and mp.bitand(p129_3, 1) == 1 then
      r129_13 = mp.ContextualExpandEnvironmentVariables(r129_13)
    end
    if sysio.IsFileExists(r129_13) then
      local r129_14 = false
      if r129_9 == "table" then
        if r129_10 < string.len(r129_13) and p129_1[string.sub(r129_13, -r129_10)] then
          r129_14 = true
        end
      elseif not (r129_9 == "string"
        and (not (r129_10 < string.len(r129_13))
          or not string.find(p129_1, string.sub(r129_13, -r129_10), 1, true))) then
        r129_14 = true
      end
      local r129_15
      if r129_14 == true and p129_3 ~= nil and mp.bitand(p129_3, 16) == 16 then
        r129_15 = false
        local r129_16, r129_17 = -1, -1
        local r129_18 = MpCommon.GetPersistContext(r129_13)
        if r129_18 ~= nil then
          for r129_19, r129_20 in ipairs(r129_18) do
            local r129_21 = string.find(r129_20, "Age:", 1, true)
            if r129_21 ~= nil then
              local r129_22 = tonumber(string.match(r129_20, "^Age:([0-9]+)$"))
              if r129_22 ~= nil and r129_16 < r129_22 then
                r129_16 = r129_22
              end
            end
            local r129_23 = string.find(r129_20, "Prevalence:", 1, true)
            if r129_23 ~= nil then
              local r129_24 = tonumber(string.match(r129_20, "^Prevalence:([0-9]+)$"))
              if r129_24 ~= nil and r129_17 < r129_24 then
                r129_17 = r129_24
              end
            end
          end
        end
        if r129_16 > -1 and r129_16 <= 1 and r129_17 > -1 and r129_17 <= 100 then
          r129_15 = true
        end
      else
        r129_15 = r129_14
      end
      local r129_25
      if r129_15 == true and p129_3 ~= nil then
        if mp.bitand(p129_3, 32) == 32 or mp.bitand(p129_3, 64) == 64 then
          r129_25 = false
          if p129_4 ~= nil and type(p129_4) == "table" then
            local r129_26 = true
            local r129_27 = mp.bitand(p129_3, 64)
            r129_26 = r129_27 ~= 64 and r129_26

            function r129_27(p130_0, p130_1)
              if p130_0 ~= nil and not (#p130_0 <= 3) then
                local r130_0 = MpCommon.GetPersistContextCount(p130_0)
                if r130_0 ~= nil and not (r130_0 <= 0) then
                  if MpCommon.QueryPersistContext(p130_0, p130_1) then
                    return true
                  end
                  return false
                end
                return false
              end
              return false
            end

            local r129_28, r129_29, r129_30 = ipairs(p129_4)
            for r129_31, r129_32 in r129_28, r129_29, r129_30 do
              local r129_33 = r129_27
              r129_33 = r129_33(r129_13, r129_32)
              if r129_33 == true then
                r129_25 = true
                if r129_26 == false then
                  break
                end
              elseif r129_26 == true then
                r129_25 = false
                break
              end
            end
          end
        else
          r129_25 = r129_15
        end
      else
        r129_25 = r129_15
      end
      if r129_25 == true then
        if p129_3 == nil or mp.bitand(p129_3, 2) ~= 2 then
          if p129_3 == nil or mp.bitand(p129_3, 4) ~= 4 then
            bm.add_related_file(r129_13)
            table.insert(r129_11, r129_13)
          else
            bm.add_threat_file(r129_13)
            table.insert(r129_11, r129_13)
          end
        else
          local r129_34 = mp.IsKnownFriendlyFile(r129_13, true, true)
          if r129_34 == nil or r129_34 == false then
            local r129_35 = mp.bitand(p129_3, 4)
            if r129_35 == 4 then
              bm.add_threat_file(r129_13)
            else
              bm.add_related_file(r129_13)
            end
            r129_35 = table
            r129_35.insert(r129_11, r129_13)
          end
        end
      end
    end
  end
  if not (#r129_11 >= 1) then
    return
  end
  return r129_11
end

function GetFileEntropy(p131_0, p131_1)
  if p131_0 ~= nil and p131_0 ~= "" then
    if sysio.IsFileExists(p131_0) == false then
      return nil
    end
    local r131_0 = sysio.GetFileSize(p131_0)
    if r131_0 then
      r131_0 = r131_0 < 65536 and r131_0 or 65536
      p131_1 = p131_1 and p131_1 < r131_0 and p131_1 or r131_0
      local r131_1 = sysio.ReadFile(p131_0, 0, p131_1)
      if r131_1 == nil then
        return nil
      end
      return crypto.ComputeEntropy(r131_1)
    end
    return nil
  end
  return nil
end

function contains(p132_0, p132_1, p132_2)
  if type(p132_0) == "string" then
    p132_2 = type(p132_2) == "nil" or p132_2
    if p132_2 ~= nil and type(p132_2) ~= "boolean" then
      return false
    end
    if type(p132_1) ~= "table" and type(p132_1) ~= "string" then
      return false
    end
    local r132_0 = type(p132_1)
    p132_1 = r132_0 == "string" and { p132_1 } or p132_1
    r132_0 = pairs
    for r132_1, r132_2 in r132_0(p132_1) do
      if p132_2 then
        local r132_3 = r132_2:lower()
        r132_2 = r132_3
        local r132_4 = p132_0
        r132_3 = r132_4.lower
        r132_3 = r132_3(r132_4)
        p132_0 = r132_3
      end
      local r132_5 = string.find(p132_0, r132_2, 1, p132_2)
      if r132_5 then
        return true
      end
    end
    return false
  end
  return false
end

function containsall(p133_0, p133_1, p133_2)
  if type(p133_0) == "string" then
    if type(p133_2) == "nil" then
      p133_2 = true
    elseif type(p133_2) ~= "boolean" then
      return false
    end
    if type(p133_1) ~= "table" and type(p133_1) ~= "string" then
      return false
    end
    local r133_0 = type(p133_1)
    p133_1 = r133_0 == "string" and { p133_1 } or p133_1
    r133_0 = pairs
    for r133_1, r133_2 in r133_0(p133_1) do
      local r133_3 = p133_0
      if p133_2 then
        local r133_4 = r133_2:lower()
        r133_2 = r133_4
        local r133_5 = r133_3
        r133_4 = r133_5.lower
        r133_4 = r133_4(r133_5)
        r133_3 = r133_4
      end
      local r133_6 = string.find(r133_3, r133_2, 1, p133_2)
      if not r133_6 then
        return false
      end
    end
    return true
  end
  return false
end

function NormalizeCmdline(p134_0, p134_1)
  local r134_0 = p134_1
  if type(p134_0) == "string" and type(p134_1) == "string" then
    if p134_1 == "" then
      return r134_0
    end

    local function r134_1(p135_0)
      local r135_0, r135_1, r135_2, r135_3 = "", "", 1, 1
      while true do
        local r135_4, r135_5, r135_6 = string.find(p135_0, "%[char%]%((%d+)%)", r135_3)
        r135_3 = r135_5
        if not r135_4 then
          break
        end
        r135_4 = r135_0
        r135_0 = r135_4 .. string.char(tonumber(r135_6))
      end
      local r135_7
      if r135_0 == "" then
        r135_7 = p135_0
      else
        r135_7 = r135_0 or p135_0
      end
      return r135_7
    end

    if p134_0 == "cmd" then
      if string.find(p134_1, "^", 1, true) then
        local r134_2 = string.gsub(p134_1, "^", "")
        r134_2 = string.gsub(r134_2, "%s+", " ")
        r134_2 = string.lower(r134_2)
        r134_0 = r134_2
      end
    elseif p134_0 == "powershell" then
      local r134_3 = p134_1
      local r134_4 = false
      if string.find(r134_3, "`", 1, true) then
        r134_3, r134_4 = string.gsub(r134_3, "`", ""), true
      end
      if string.find(r134_3, '""', 1, true) then
        r134_3, r134_4 = string.gsub(r134_3, '""', ""), true
      end
      if string.find(r134_3, '"+"', 1, true) then
        r134_3, r134_4 = string.gsub(r134_3, '"%+"', ""), true
      end
      if string.find(r134_3, "','", 1, true) then
        r134_3, r134_4 = string.gsub(r134_3, "'%,'", ""), true
      end
      if string.find(r134_3, "'+'", 1, true) then
        r134_3, r134_4 = string.gsub(r134_3, "'%+'", ""), true
      end
      if string.find(r134_3, "%[char%]%(%d+%)") then
        r134_3, r134_4 = r134_1(r134_3), true
      end
      local r134_5 = string.match
      r134_5 = r134_5(r134_3, '[%-/][eE][ncodemaNCODEMA]*%s+"?%s*([A-Za-z0-9/%+=]+)')
        or string.match(r134_3, '–[eE][ncodemaNCODEMA]*%s+"?%s*([A-Za-z0-9/%+=]+)')
      if r134_5 then
        local r134_6 = MpCommon.Base64Decode(r134_5)
        if not r134_6 then
          return r134_3
        end
        r134_6 = string.gsub(r134_6, "%z", "")
        r134_6 = string.lower(r134_6)
        r134_6 = string.gsub(r134_6, "^%s+", "")
        r134_6 = string.gsub(r134_6, "%s+$", "")
        r134_6 = string.gsub(r134_6, "%s+", " ")
        r134_6 = string.gsub(r134_6, "`", "")
        r134_6 = r0_3(r134_6, { "+" })
        r134_6 = string.gsub(r134_6, " *, *", ",")
        r134_0 = r134_6
      elseif r134_4 then
        r134_0 = r134_3
      end
    end
    return r134_0
  end
  return r134_0
end

function analyzeRansomNotePattern(p136_0)
  local r136_0 = nil
  local r136_1 = mp.SIGATTR_LOG_SZ
  local r136_2 = {}
  if p136_0 == nil then
    return mp.CLEAN
  end
  local r136_3 = "ransom_note_pattern_"
  r136_0 = p136_0
  r136_3 = r136_3 .. r136_0
  local r136_4 = bm
  r136_0 = nil
  local r136_5 = r136_4.get_current_process_startup_info()
  if r136_5 == nil then
    return mp.CLEAN
  end
  local r136_6 = r136_5.ppid
  if r136_6 ~= nil and r136_6 ~= "" then
    if IsProcessExcludedFromRansomwareAnalysis() == true then
      return mp.CLEAN
    end
    for r136_7 = 1, r136_1 do
      if sigattr_tail[r136_7].attribute == 16384 then
        local r136_8 = sigattr_tail[r136_7].utf8p1
        if r136_8 == nil or r136_8 == "" then
          return mp.CLEAN
        end
        if r136_2[r136_8] == nil then
          r136_2[r136_8] = true
          if r0_4(r136_8, p136_0) ~= true then
            return mp.CLEAN
          end
          local r136_9 = r0_5
          local r136_10 = {}
          local r136_11 = r136_8
          r136_10[1] = r136_11
          r136_11 = 180
          r136_9(r136_6, r136_3, r136_10, r136_11)
        end
      end
    end
    local r136_12 = {}
    local r136_13 = r0_6(r136_6, r136_3)
    if r136_13 ~= nil then
      for r136_14, r136_15 in ipairs(r136_13) do
        bm.add_related_file(r136_15)
        local r136_16, r136_17 = r136_15:match("[^>](.-)([^\\/]-%.?([^%.\\/]*))$")
        if r136_16 ~= nil and r136_17 ~= nil then
          if not r136_12[r136_17] then
            r136_12[r136_17] = {}
          end
          local r136_18 = r136_12[r136_17]
          if not r136_18[r136_16] then
            r136_12[r136_17][r136_16] = true
          end
          local r136_19 = 0
          for r136_20 in pairs(r136_12[r136_17]) do
            r136_19 = r136_19 + 1
          end
          if r136_19 >= 5 then
            reportRelatedBmHits()
            addRelatedProcess()
            bm.add_related_string("file_metadata", r136_17, bm.RelatedStringBMReport)
            return mp.INFECTED
          end
        end
      end
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

function analyzeEsxcliProcessPattern(p137_0)
  local r137_0 = {}
  local r137_1 = 60
  if p137_0 == nil then
    return mp.CLEAN
  end
  local r137_2 = "esxcli_pattern_ctx"
  if MpCommon.GetPersistContextCountNoPath(r137_2) > 0 then
    local r137_3 = MpCommon.GetPersistContextNoPath(r137_2)
    local r137_4 = 1
    if r137_3 ~= nil then
      for r137_5, r137_6 in ipairs(r137_3) do
        bm.add_related_string("escxli_cmd", r137_6, bm.RelatedStringBMReport)
        r137_4 = r137_4 + 1
        if r137_4 >= 3 then
          reportRelatedBmHits()
          addRelatedProcess()
          return mp.INFECTED
        end
      end
    end
  else
    MpCommon.SetPersistContextNoPath(r137_2, { p137_0 }, r137_1)
    bm.add_related_string("escxli_cmd", p137_0, bm.RelatedStringBMReport)
  end
  return mp.CLEAN
end

function GetFileName(p138_0, p138_1)
  if type(p138_0) ~= "string" then
    return
  end
  local r138_0 = p138_0:match("([^\\]+)$")
  if p138_1 == false then
    return r138_0
  end
  return r138_0:lower()
end

function QueryProcContext(p139_0, p139_1)
  if type(p139_0) ~= "table" then
    return
  end
  p139_1 = next(p139_1) == nil and { min = 0, max = 1 }
    or p139_1 == nil and { min = 0, max = 1 }
    or type(p139_1) ~= "table" and { min = 0, max = 1 }
    or p139_1
  if p139_1 ~= nil
    and (type(p139_1.min) ~= "number"
      or type(p139_1.max) ~= "number"
      or not (p139_1.min <= p139_1.max)) then
    return
  end
  local r139_0 = {
    outlook = { id = "EMAILCLIENT" }, thunderbird = { id = "EMAILCLIENT" },
    wlmail = { id = "EMAILCLIENT" }, edge = { id = "BROWSER" }, msedge = { id = "BROWSER" },
    iexplore = { id = "BROWSER" }, chrome = { id = "BROWSER" }, firefox = { id = "BROWSER" },
    opera = { id = "BROWSER" }, winword = { id = "OFFICE" }, excel = { id = "OFFICE" },
    powerpnt = { id = "OFFICE" }, mspub = { id = "OFFICE" }, wscript = { id = "SCRIPTENG" },
    cscript = { id = "SCRIPTENG" }, mshta = { id = "SCRIPTENG" }, powershell = { id = "SCRIPTENG" },
    pwsh = { id = "SCRIPTENG" }, java = { id = "JAVA" }, javaw = { id = "JAVA" },
    javaws = { id = "JAVA" }, msiexec = { id = "MSI" }, wmiprvse = { id = "WMI" },
    wmic = { id = "WMI" }, cmd = { id = "CMD" }, rundll32 = { id = "RUNDLL" },
    regsvr32 = { id = "REGSVR32" }, reg = { id = "REGUTIL" }, wabmig = { id = "WABMIG" }
  }
  local r139_1 = {}
  r139_1 = add_parents(nil, p139_1.max, nil)
  if next(r139_1) == nil then
    return
  end
  local r139_2 = {}
  for r139_3, r139_4 in ipairs(r139_1) do
    if r139_4.image_path ~= nil then
      local r139_5 = GetFileName(r139_4.image_path)
      local r139_6 = r139_5
      r139_5 = r139_6.gsub
      r139_6 = r139_0[r139_5(r139_6, ".exe$", "")]
      if r139_6 ~= nil and r139_6.id ~= nil then
        for r139_7, r139_8 in ipairs(p139_0) do
          if r139_8 == r139_6.id and p139_1.min <= r139_3 and p139_1.max >= r139_3 then
            r139_2[r139_3] = r139_6.id
          end
        end
      end
    end
  end
  if next(r139_2) == nil then
    return false
  end
  return r139_2
end

function isKnownRansomExtension(p140_0)
  local r140_0 = '".ccryptor".darkside".ecrypt".crypt".readme_to_restore".kimcilware".lilocked".encrypted".pysa".rhkrc".qoxaq".naixq".7rspj".redrum".grinch".thanos".21k5p".ryk".shutdown57".gnncry".itssoeasy"._locked".akira".avos".avos2".avos2j".avoslinux".avos2j".ifire".kitty".basta".blackbyte".blacksuit".cerber".cerber2".cerber3".conti".cryptolocker".coaq".cosakos".cuba".cymcrypt".dark_power".devil".dharma".eight".encryptedyourfiles".enigma".everest".fargo".foty".fs0ciety".gatz".gazprom".hack0".itlock3".itlock4".jyos".karma".kigatsu".kitz".l0cked".lockbit".locky".mallox".malox".medusa".met@n".neqp".niwm".nokonoko".nokoyawa".pandora".play".proton".qotr".quantum".ranzylocked".rook".royal".royal_w".royal_u".rsnslocked".shino".thor".tury".venus".v-society".weon".wikon".wncry".wncryt".zatp".zepto".slnya"._locked".akira".avdn".avos".avos2".babuk2".basta".blackbyte".blacksuit".babyk".cerber".cerber2".cerber3".ciop".c_i0p".cryptolocker".coaq".cosakos".cuba".cymcrypt".dark_power".devil".dharma".eight".encryptedyourfiles".enigma".everest".fargo".foty".fs0ciety".gatz".gazprom".hack0".itlock3".itlock4".jyos".karma".kigatsu".kitz".l0cked".lockbit".locky".mallox".malox".medusa".met@n".neqp".niwm".nokonoko".nokoyawa".pandora".play".proton".qotr".quantum".ranzylocked".rook".royal".royal_w".rsnslocked".shino".thor".tury".venus".v-society".weon".wikon".wncry".wncryt".zatp".zepto".rhysida".nukrypt".__nist_k571__".73i87a".7h9r".8base".8lock8".___xratteamlucked".__airacropencrypted!"._airacropencrypted".a5zfn".abyss".aes256".aesir".alcatraz".amba".angelamerkel".angleware".antihacker2017".ap19".barrax".bart".better_call_saul".bianlian".bitstak".blackbit".blackbytent".blackrock".bleepyourfiles".bloc".blocatto".bluesky".braincrypt".breaking_bad".bript".btc-help-you".btcbtcbtc".btcware".cccrrrppp".chifrator@qq_com".ci0p".cifgksaffsfyghd".cl0p".clop".comrade".coverton".crab".crashed".crime".crinf".criptiko".criptokod".cripttt".crjoker".crptrgr".crptxxx".crrrt".cryeye".cryp1".crypt12".crypt38".crypte".crypted".crypted_file".crypto".cryptoshield".cryptotorlocker2015!".cryptowall".cryptz".crypz".crysis".cts0".cts1".cts2".cts3".cts4".cts5".cts6".cts7".cts8".cts9".cyber".czvxce".d0nut".d4nk".da_vinci_code".dagoned".dale".damage".darkbit".darkness".dcrypt".decrypt2017".ded".deria".disappeared".domino".doomed".dxxd".dyatel@qq_com".edgel".eking".elbie".encedrsa".enciphered".encmywork".encoderpass".encrypted_by_lltp".encrypted_by_lltpp".encryptedaes".encryptedrsa".evillock".exotic".fantom".fargo3".faust".fear".fenixiloveyou!!".file0locked".fileiscryptedhard".filock".firecrypt".flocked".fog".frtrss".fuck".fucked".fuckyourdata".fun".gaza".gefickt".genesis15".gruzin@qq_com".h3ll".ha3".hannah".hb15".helpdecrypt@ukr.net".helpmeencedfiles".herbst".hnumkhotep".hush".iaufkakfhsaraf".ifuckedyou".inc".infected".isis".iwanthelpuuu".justbtcwillhelpyou".kencf".keyh0les".keyz".killedxxx".kimcilware".kirked".korrektor".kostya".kr3".kraken".kratos".lambda_l0cked".lcked".lechiffre".legion".lesli".letmetrydecfiles".licked".limpopo".lock93".locked-by-mafia".locklock".lol!".lorenz.sz40".lovewindows".madebyadam".magic".makop".maktub".maya".merry".micro".mole".mrcr1".nalog@qq_com".nemo-hacks.at.sigaint.org".nevada".no_more_ransom".nochance".noproblemwedecfiles".notfoundrans".nuclear55".odcodc".odin".omg!".onion".only-we_can_help_you".oops".openforyou@india.com".oplata@qq_com".oshit".osiris".otherinformation".p5tkjw".padcrypt".paybtcs".paym".paymrss".payms".paymst".paymts".payransom".payrms".payrmts".pr0tect".paytounlock".payuranson".pegs".pizda@qq_com".poar2w".poop".porno".potato".powerfulldecrypt".pubg".purge".puuuk".radamant".rare1".razy".rdmk".redkrypt".rekt".relock@qq_com".remind".revenge".rmcm1".rnsmwr".rokku".rsplited".sage".sanction".securecrypted".serpent".sexy".shit".sifreli".silent".snake".spora".stn".surprise".sz40".tent".thetrumplockerf".thetrumplockerfp".theworldisyours".threeamtime".tkoinprz".toxcrypt".troyancoder@qq_com".trun".tzu".uk-dealer@sigaint.org".unavailable".unlockvt@india.com".v-s0ciety".v1ceso0ciety".vbransom".velikasrbija".vendetta".vendetta2".venusf".venusp".versiegelt".vforvendetta".vicesociety".vindows".vscrypt".vsociety".vxlock".wallet".wcry".weareyourfriends".weencedufiles".wflx".whereisyourfiles".wisz".yourransom".z81928819".safepay".zc3791".zcrypt".zino".zorro".zxz".zyklon".8baselocked".hunter".lynx".lockedttx".x2anylock".dlock".nilson".int3r1ock".nitrogen".4rc3twm".encrypted.lock"'
  if p140_0 ~= nil and p140_0 ~= "" then
    if string.sub(p140_0, 1, 1) == "." then
      p140_0 = '"' .. p140_0 .. '"'
      if string.find(r140_0, p140_0, 1, true) then
        return true
      end
      return false
    end
    return false
  end
  return false
end

function IsPathIncludedLinuxRansomCheck(p141_0)
  if p141_0 ~= nil and p141_0 ~= "" then
    local r141_0 = {
      "/var/spool/exim4/", "/var/log/exim/", "/etc/apache2/", "/var/log/apache2/", "/var/www/",
      "/data/www/", "/etc/nginx/", "public_html/", "/srv/www/", "/etc/httpd/", "/srv/http/",
      "/var/lib/redis/", "/var/opt/redislabs/", "/data/db/", "/var/db/", "/.git/", "/.svn/",
      "/usr/share/nginx", "/vmfs/volumes/"
    }
    for r141_1, r141_2 in pairs(r141_0) do
      if r141_2 ~= nil and string.find(p141_0, r141_2, 1, true) then
        return true
      end
    end
    return false
  end
  return false
end

function reportTimingData()
  local r142_0 = {}
  local r142_1 = bm.get_current_process_startup_info()
  r142_0.current_time = MpCommon.GetCurrentTimeT()
  local r142_2, r142_3 = string.match(r142_1.ppid, "pid:(%w+),ProcessStart:(%w+)")
  local r142_4 = bm.get_imagepath()
  local r142_5
  if r142_4 == nil then
    r142_5 = nil
  else
    local r142_6 = r142_4:lower()
    local r142_7, r142_8 = pcall(MpCommon.PathToWin32Path, r142_6)
    r142_6 = r142_8
    if r142_7 and r142_6 ~= nil then
      local r142_9, r142_10 = pcall(sysio.GetFileLastWriteTime, r142_6)
      r142_5 = r142_10
      if r142_9 and r142_5 then
        r142_5 = r142_5 / 10000000 - 11644473600
      end
    else
      r142_5 = nil
    end
  end
  r142_0.pid = r142_2
  r142_0.last_write_time = r142_5
  r142_0.startTime = tonumber(r142_3) / 10000000 - 11644473600
  local r142_11 = r142_0.current_time
  local r142_12 = r142_0.startTime
  r142_0.time_delta = r142_11 - r142_12
  r142_11 = bm.get_sig_count
  r142_12 = nil
  r142_11 = r142_11()
  r142_0.sig_count = r142_11
  r142_11 = bm
  r142_11 = r142_11.add_related_string
  r142_11("timing", safeJsonSerialize(r142_0), bm.RelatedStringBMReport)
  return r142_0
end

function IsExcludedByImagePathMacOS(p143_0)
  if p143_0 ~= nil and p143_0 ~= "" then
    local r143_0 = p143_0:lower()
    local r143_1 = { "/usr/libexec/plistbuddy", "/usr/sbin/sshd" }
    for r143_2, r143_3 in pairs(r143_1) do
      if r143_3 ~= nil and string.find(r143_0, r143_3, 1, true) == 1 then
        return false
      end
    end
    local r143_4 = {
      "/system/", "/library/apple/", "/usr/local/jamf/bin/jamf",
      "/library/application support/microsoft/", "/sbin/launchd", "/usr/libexec/", "/usr/sbin/",
      "/sbin/", "/library/developer/privateframeworks/",
      "/private/var/db/com.apple.xpc.roleaccountd.staging",
      "/applications/google chrome.app/contents/macos/google chrome",
      "/opt/homebrew/library/homebrew", "/applications/company portal.app/",
      "/applications/brave browser.app/contents/macos/", "/usr/local/libexec/amazon-ena-ethernet",
      "/applications/utilities/adobe creative cloud experience/",
      "/library/intune/microsoft intune agent.app/", "/applications/microsoft defender.app/",
      "/applications/microsoft powerpoint.app/", "/opt/aws/ssm/bin/amazon-ssm-agent",
      "/opt/aws/ssm/bin/ssm-agent-worker", "/opt/aws/ssm/bin/ssm-document-worker",
      "/opt/aws/ssm/update/amazon-ssm-agent-updater", "/private/var/log/amazon/ssm/",
      "/usr/local/libexec/ec2-macos-init", "/applications/globalprotect.app/contents/resources",
      "/applications/onedrive.app/contents/standaloneupdater.app/contents/macos/onedrivestandaloneupdater",
      "/library/application support/adobe/adobegcclient/adobegcclient.app/contents/macos/adobegcclient",
      "/library/application support/adobe/adobe desktop common/lcc/adobe_licensing_helper.app/contents/macos/adobe_licensing_helper"
    }
    for r143_5, r143_6 in pairs(r143_4) do
      if r143_6 ~= nil and string.find(r143_0, r143_6, 1, true) == 1 then
        return true
      end
    end
    return false
  end
  return true
end

function IsAdhocMacOSExcluded(p144_0)
  if p144_0 ~= nil and p144_0 ~= "" then
    if IsExcludedByImagePathMacOS(p144_0) then
      return true
    end
    if string.find(p144_0, ".dylib", -6, true)
      or string.find(p144_0, ".so", -3, true)
      or string.find(p144_0, "__python_generated_allocator_preload", 1, true)
      or string.find(p144_0, "/private/tmp/strip%.[^/]+$", 1, false)
      or string.find(p144_0, "/private/tmp/bitcode_strip%.[^/]+$", 1, false)
      or string.find(p144_0, "PPRiskMagnes.framework/PPRiskMagnes$", 1, false)
      or string.find(p144_0, "/private/tmp/_MEI.*/Python3$", 1, false)
      or string.find(p144_0, "/private/tmp/_MEI.*[^/]+/Python$", 1, false)
      or string.find(p144_0, "/private/tmp/br%w%w%w%w%w%w$", 1, false)
      or string.find(p144_0, "/private/tmp/PKInstallSandbox.*/tmp/br%w%w%w%w%w%w$", 1, false)
      or string.find(p144_0, "/private/tmp/mcs/runner", 1, true)
      or string.find(p144_0, "/private/tmp/mcs/assets/", 1, true)
      or string.find(p144_0, ".o", -2, true)
      or string.find(p144_0, "/private/tmp/PKInstallSandbox[^/]+/tmp/qlist$", 1, false)
      or string.find(p144_0, "/private/tmp/oe-kandji/miniconda/.*/appkit_launcher_x86_64$", 1, false)
      or string.find(p144_0, "/target/debug/build/.*/build-script-build$", 1, false)
      or string.find(p144_0, "/private/tmp/monorepo/bazel_disk_cache/", 1, true)
      or string.find(p144_0, "/private/tmp/.cache/bazel/", 1, true)
      or string.find(p144_0, "conftest.dSYM/Contents/Resources/DWARF/conftest", 1, true)
      or string.find(p144_0, ".pcm", -4, true)
      or string.find(p144_0, "/bazel_disk_cache/tmp/", 1, true)
      or string.find(p144_0, "/private/tmp/build-cache/tmp/", 1, true)
      or string.find(p144_0, "/private/tmp/bazel-sandbox/", 1, true)
      or string.find(p144_0, "/private/tmp/homebrew-unpack/", 1, true)
      or string.find(p144_0, "/private/tmp/bazel-sandbox.[^/]+/darwin-sandbox", 1, false)
      or string.find(p144_0, "/private/tmp/AV%-%d+%-%d+%-%d+", 1, false)
      or string.find(p144_0, "/Users/[^/]+/Epic Games/[^/]+/.egstore/", 1, false)
      or string.find(p144_0, "/private/tmp/fbcode_.*/CMakeFiles/CMakeTmp/", 1, false)
      or string.find(p144_0, "/private/tmp/rustc[^/]+/lib.rmeta$", 1, false)
      or string.find(p144_0, "^/private/var/folders/.*/ilastik-[^/]+/Contents/ilastik-release/bin/",
        1, false)
      or string.find(p144_0, "/Volumes/SSD/JUser/.*/Intermediate/Build/IOS", 1, false)
      or string.find(p144_0, "/Users/[^/]+/.*/%.egstore/bps/", 1, false)
      or string.find(p144_0, "/private/tmp/deviceConnect-Services-", 1, true) then
      return true
    end
    return false
  end
  return true
end

function IsPersistenceExcludedMacOS(p145_0, p145_1, p145_2)
  if p145_0 ~= nil and p145_0 ~= "" and p145_1 ~= nil and p145_1 ~= "" then
    local r145_0 = {
      ["com.nordvpn.macos.helper.plist"] = "/Library/PrivilegedHelperTools/com.nordvpn.macos.helper",
      ["com.docker.socket.plist"] = "/Library/PrivilegedHelperTools/com.docker.socket",
      ["com.docker.vmnetd.plist"] = "/Library/PrivilegedHelperTools/com.docker.vmnetd",
      ["com.perimeter81d.plist"] = "/Library/PrivilegedHelperTools/com.perimeter81d.app/Contents/MacOS/com.perimeter81d",
      ["us.zoom.ZoomDaemon.plist"] = "/Library/PrivilegedHelperTools/us.zoom.ZoomDaemon",
      ["us.zoom.rooms.daemon.plist"] = "/Library/PrivilegedHelperTools/us.zoom.ZoomRoomsDaemon",
      ["com.github.facebook.watchman.plist"] = "/usr/local/bin/watchman",
      ["com.eagleyun.sase.helper.plist"] = "/Library/PrivilegedHelperTools/com.eagleyun.sase.helper",
      ["com.jumpcloud.JumpCloudGoHelper.plist"] = "/Library/PrivilegedHelperTools/com.jumpcloud.JumpCloudGoHelper",
      ["com.merck.adminremove.plist"] = "/usr/local/bin/jamf",
      ["com.microsoft.wdav.schedquickscan.plist"] = "/usr/local/bin/mdatp",
      ["com.xiaohongshu.REDpassDaemon.plist"] = "/usr/local/bin/REDpass/REDpassDaemon",
      ["com.school.limitbw.plist"] = "/usr/local/bin/limit_bw.sh",
      ["com.teamviewer.Helper.plist"] = "/Library/PrivilegedHelperTools/com.teamviewer.Helper",
      ["com.teamviewer.UninstallerHelper.plist"] = "/Library/PrivilegedHelperTools/com.teamviewer.UninstallerHelper",
      ["com.microsoft.wdav.schedfullscan.plist"] = "/usr/local/bin/mdatp",
      ["com.zscaler.preloginui.plist"] = "/Applications/Zscaler/Zscaler.app/Contents/PlugIns/ZscalerService",
      ["com.omnissa.horizon.CDSHelper.plist"] = "/Library/PrivilegedHelperTools/com.omnissa.horizon.CDSHelper",
      ["org.911cellular.cpb.plist"] = "/Library/cpb/911cellular.cpblauncher.sh",
      ["corp.sap.privileges.helper.plist"] = "/Library/PrivilegedHelperTools/corp.sap.privileges.helper",
      ["com.absolute.ctesservice.plist"] = "/Library/.rpcnet/Ctes",
      ["com.github.grahampugh.erase-install.remove.plist"] = "/Library/LaunchDaemons/com.github.grahampugh.erase-install.remove.plist",
      ["com.perimeter81.osx.HelperTool.plist"] = "/Library/PrivilegedHelperTools/com.perimeter81.osx.HelperTool",
      ["com.mcafee.agentMonitor.helper.plist"] = "/Library/PrivilegedHelperTools/com.trellix.agentMonitor.helper",
      ["com.vmware.IDHelper.plist"] = "/Library/PrivilegedHelperTools/com.vmware.IDHelper",
      ["io.vicarius.Topia.plist"] = "/Library/PrivilegedHelperTools/topiad",
      ["com.company.zscalermonitor.plist"] = "/Library/Scripts/zscaler_monitor.sh",
      ["com.company.bluetooth.enforce.plist"] = "/usr/local/bin/bluetooth_enforce.sh",
      ["com.company.synchosts.plist"] = "/usr/local/bin/sync_hosts.sh",
      ["com.addigy.agent.plist"] = "/Library/Addigy/go-agent",
      ["com.rsa.menulet.plist"] = "/Library/Application Support/RSA MFA Agent/Menulet/MFA Agent.app/Contents/MacOS/MFA Agent",
      ["com.epsecurity.bdconnectorservice.plist"] = "/Library/Bitdefender/AVP/product/bin/BDCoreIssues",
      ["com.heimdalSecurity.HM-service-check.plist"] = "/Library/HeimdalSecurity/HM-service-check.sh",
      ["com.apple.fielddiagnostics.appleserviceutility.updaterXPCService.plist"] = "/Library/PrivilegedHelperTools/com.apple.fielddiagnostics.appleserviceutility.updaterd",
      ["com.heimdalsecurity.heimdalAgent.cmdHelper.plist"] = "/Library/PrivilegedHelperTools/com.heimdalsecurity.heimdalAgent.cmdHelper",
      ["com.mspanywhere.agent.agent-N-central.plist"] = "/Library/PrivilegedHelperTools/MSP Anywhere Agent N-central.app/Contents/MacOS/MSP Anywhere Agent",
      ["com.bgrove.activtrak.daemon.plist"] = "/Library/PrivilegedHelperTools/svctcom",
      ["com.mspanywhere.agent.agent-dameware.plist"] = "/Library/PrivilegedHelperTools/Take Control Agent dameware.app/Contents/MacOS/Take Control Agent",
      ["com.login.plist"] = "/Users/Shared/UOS/Login/login.sh",
      ["com.company.appleidlogger.plist"] = "/usr/local/bin/AppleIDLogger.sh",
      ["com.company.bluetooth.enforce.agent.plist"] = "/usr/local/bin/bluetooth_enforce.sh",
      ["com.gcc.wifivpn.enforcer.plist"] = "/usr/local/bin/en0lockdown.swift",
      ["com.tresorit.pfctl.plist"] = "/usr/local/bin/firewall.sh",
      ["com.ntu.jamfconnect.postlogin.plist"] = "/usr/local/bin/jamfconnect_postlogin.sh",
      ["edu.umbc.wifi.enforcer.plist"] = "/usr/local/bin/umbc_wifi_enforcer.sh",
      ["com.company.maclocationlogger.plist"] = "/usr/local/bin/mac_location_logger.sh",
      ["com.addigy.user-manager.promotion.jaemmy.alcance.plist"] = "/Library/Addigy/user-manager",
      ["pc-edgenode-service.plist"] = "/Library/PaperCut Hive/pc-edgenode-service",
      ["com.jamf.jamfsde.helper.plist"] = "/Library/PrivilegedHelperTools/com.jamf.jamfsde.helper"
    }
    local r145_1 = {
      ["io.osquery.agent.plist"] = "/private/tmp/mcs/runner",
      ["gitlab-runner.plist"] = "/usr/local/bin/gitlab-runner"
    }

    local function r145_2(p146_0, p146_1, p146_2)
      for r146_0, r146_1 in pairs(p146_0) do
        if r146_0 ~= nil
          and r146_0 ~= ""
          and r146_1 ~= nil
          and r146_1 ~= ""
          and r146_0 == p146_1
          and r146_1 == p146_2 then
          return true
        end
      end
      return false
    end

    do
      local r145_3 = false
    end
    local r145_4
    if p145_2 then
      r145_4 = r145_2(r145_0, p145_0, p145_1)
    else
      r145_4 = r145_2(r145_1, p145_0, p145_1)
    end
    r145_4 = (p145_1:find("/Library/PrivilegedHelperTools/com.zuludesk.script", 1, true)
      or p145_1:find("/Library/PrivilegedHelperTools/scshost.app/Contents/MacOS/scshost", 1, true)
      or p145_1:find("/Library/Telegraf/telegraf", 1, true)
      or p145_1:find("/Library/Bitdefender/bdconnectorservice", 1, true)
      or p145_1:find("/Library/PrivilegedHelperTools/ZscalerPreLogin.app/Contents/MacOS/ZscalerPreLogin",
        1, true))
      and true
      or r145_4
    return r145_4
  end
  return true
end

function IsExcludedByCmdlineMacOS(p147_0)
  if p147_0 ~= nil and p147_0 ~= "" then
    local r147_0 = p147_0:lower()
    local r147_1 = {
      "/applications/visual studio code[^/]+/contents/macos/electron", "googleupdater %-%-install",
      "googleupdater %-%-server", "/jamf/jamf%.app/", "/library/application support/microsoft/",
      "/library/preferences/com.microsoft.autoupdate2.plist", "scripts/com.microsoft.edgemac",
      "/applications/google chrome.app/contents/macos/google chrome", "mdatp-epp-mitre-setup.sh",
      "mdatp-edr-mitre-setup.sh", "launchctl load /library/launchdaemons/com.microsoft.fresno.plist",
      "/library/application support/adobe/com.adobe.armdchelper/adobe acrobat updater.app/",
      "/opt/aws/ssm/data/", "/usr/local/libexec/amazon-ena-ethernet", "/usr/sbin/periodic",
      "microsoftdefenderatponboardingmacos.sh",
      "/scripts/com.microsoft.package.microsoft_autoupdate.app",
      "/library/application support/jamf/tmp/"
    }
    for r147_2, r147_3 in ipairs(r147_1) do
      if r147_0:find(r147_3) then
        return true
      end
    end
    return false
  end
  return true
end

function SuspMacPathsToMonitor(p148_0, p148_1)
  if p148_0 ~= nil and p148_0 ~= "" then
    local r148_0 = string.lower(p148_0)
    p148_0 = r148_0
    r148_0 = {
      "/private/tmp/", "/users/shared/", "/private/var/folders/[^/]+/[^/]+/t/.*", "/library/caches/",
      "/users/[^/]+/library/metadata/", "/applications/celastradepro.app/",
      "/applications/jmttrader.app/", "/applications/celastradepro.app/", "/library/jmttrader",
      "/applications/unioncryptotrader.app", "/library/unioncrypto/",
      "/users/[^/]+/library/user photos/", "/users/[^/]+/library/wifipreferences/",
      "/users/[^/]+/library/fonts/", "/users/[^/]+/library/saved application state/",
      "/volumes/mirotalk/mirotalk.app", "/library/privilegedhelpertools/", "/usr/local/bin/",
      "/users/[^/]+/_log"
    }
    for r148_1, r148_2 in ipairs(r148_0) do
      local r148_3 = string.find(p148_0, r148_2)
      if r148_3 ~= nil and r148_3 > 0 then
        if p148_1 and r148_3 == 1 then
          return true
        end
        if p148_1 and r148_3 ~= 1 then
          return false
        end
        return true
      end
    end
    return false
  end
  return false
end

function IsExcludedByImagePath(p149_0)
  if p149_0 ~= nil and p149_0 ~= "" then
    local r149_0 = p149_0:lower()
    local r149_1 = {
      "/opt/microsoft/omsagent/ruby/bin/ruby",
      "/opt/microsoft/dependency-agent/bin/microsoft-dependency-agent", "/usr/bin/dpkg",
      "/usr/sbin/grub-install", "/usr/sbin/grub2-install", "/opt/microsoft/mdatp/sbin/wdavdaemon",
      "/opt/tanium/taniumclient/taniumclient", "/opt/tanium/taniumclient/taniumcx",
      "/opt/tanium/taniumclient/tools/epi/taniumendpointindex", "/usr/bin/svn", "/usr/bin/rpm",
      "/bin/rpm", "/bin/yum", "/usr/bin/yum", "/usr/sbin/logrotate", "/usr/bin/unzip",
      "/usr/bin/git", "/usr/lib/git-core/git", "/usr/bin/mandb", "/usr/lib/man-db/mandb",
      "/usr/bin/ccache", "/usr/bin/azcopy", "/usr/bin/scp", "/usr/bin/cp", "/usr/bin/mv",
      "/usr/bin/touch", "/bin/cp", "/bin/mv", "/bin/touch", "/sbin/auditd", "/usr/sbin/shibd",
      "/usr/openv/var/tmp/telemetry", "/opt/rapid7/ir_agent/components/insight_agent",
      "/opt/rapid7/ir_agent/ir_agent", "/usr/sbin/esensor", "/usr/bin/apt-get", "/usr/bin/apt",
      "/opt/splunk/bin/splunkd", "/opt/splunk/bin/splunk-optimize", "/opt/splunk/bin/mongod",
      "/opt/google/chrome/chrome", "/usr/bin/vim", "/opt/besclient/bin/besclient",
      "/opt/nessus/sbin/nessusd", "/opt/tableau/tableau_server/packages",
      "/var/ossec/bin/ossec-syscheckd", "/opt/tivoli/tsm/client/ba/bin/dsmc", "/usr/bin/containerd",
      "/opt/jc/bin/jumpcloud-agent", "/usr/bin/rubrik/backup_agent_main",
      "/opt/microsoft/omsagent/plugin/omsbaseline", "/usr/bin/zypper", "/usr/share/code/code",
      "/snap/code/97/usr/share/code/code", "/usr/bin/docker-registry", "/opt/kube/bin/etcd",
      "/opt/vrtsralus/bin/beremote", "/usr/sbin/useradd", "/usr/bin/xclient",
      "/usr/nx/bin/nxserver.bin", "/usr/bin/newrelic-infra", "/opt/logrhythm/scsm/bin/scsmd",
      "/usr/local/bin/azsecd", "/usr/bin/xbstream", "/opt/bitdefender/bin/bdupdated",
      "/usr/sbin/cupsd", "/opt/gitlab/embedded/bin/svlogd",
      "/opt/illumio_ven/bin/venPlatformHandler", "/opt/ds_agent/ds_agent", "/usr/bin/dockerd",
      "/usr/share/grafana/bin/grafana-server", "/opt/jp1ajs2/bin/ajsschd",
      "/opt/jp1ajs2/bin/ajsflowd", "/opt/kaspersky/klnagent64/sbin/klnagent", "/usr/bin/doxygen",
      "/opt/mf/bpm/jre/bin/bpm", "/opt/generalstorage/dsmisi/bin/dsmisi", "/opt/firefox/updater",
      "/opt/resolve/bin/resolve", "/opt/fireeye/bin/xagt", "/opt/couchbase/bin/memcached",
      "/usr/local/nagios/bin/npcd", "/usr/lib/hadoop-yarn/bin/container-executor"
    }
    for r149_2, r149_3 in pairs(r149_1) do
      if r149_3 ~= nil and string.find(r149_0, r149_3, 1, true) == 1 then
        return true
      end
    end
    return false
  end
  return false
end

function IsChmodMacOSExcluded(p150_0)
  if p150_0 ~= nil and p150_0 ~= "" then
    if IsExcludedByImagePathMacOS(p150_0) then
      return true
    end
    if string.find(p150_0, "/Library/Caches/com.microsoft.autoupdate.helper/Clones.noindex", 1, true)
      or string.find(p150_0, "/private/var/root/crypt_output.plist", 1, true)
      or string.find(p150_0, "/Library/Managed Installs/manifests/SelfServeManifest", 1, true)
      or string.find(p150_0, "/Library/Caches/EFI/locale.plist", 1, true)
      or string.find(p150_0, "/Library/PrivilegedHelperTools/us.zoom.ZoomDaemon.tmp", 1, true)
      or string.find(p150_0, "/usr/libexec/cups/backend/cirrosprinter", 1, true)
      or string.find(p150_0,
        "/Library/Application Support/AirWatch/Data/Munki/Managed Installs/manifests/device_manifest.plist.download",
        1, true)
      or string.find(p150_0,
        "/Library/Application Support/AirWatch/Data/Munki/Managed Installs/catalogs/device_catalog.plist.download",
        1, true)
      or string.find(p150_0,
        "/Library/Application Support/AirWatch/Data/Munki/Managed Installs/InstallInfo.plist", 1,
        true)
      or string.find(p150_0,
        "/Library/Caches/com.microsoft.autoupdate.helper/Clones.noindex/Microsoft [^/]+.app/Contents/_CodeSignature/CodeResources",
        1, false)
      or string.find(p150_0,
        "/Users/[^/]+/Library/Containers/com.microsoft.[^/]+/Data/Library/Cookies", 1, false)
      or string.find(p150_0,
        "/Users/[^/]+/Library/Containers/com.microsoft.[^/]+/Data/Library/Application Support/think-cell",
        1, false)
      or string.find(p150_0,
        "/Users/[^/]+/Library/Containers/com.microsoft.[^/]+/Data/Library/Saved Application State/com.microsoft.[^/]+.savedState",
        1, false)
      or string.find(p150_0,
        "/Users/[^/]+/Library/Saved Application State/com.google.Chrome.app.[^/]+.savedState", 1,
        false)
      or string.find(p150_0,
        "/Users/[^/]+/Library/Saved Application State/com.google.Chrome.app.[^/]+.savedState", 1,
        false)
      or string.find(p150_0, "/Library/Managed Installs/UpdateNotificationTracking.plist", 1, true)
      or string.find(p150_0, "/private/tmp/boost_interprocess", 1, true)
      or string.find(p150_0, "/Library/Logs/Netskope", 1, true)
      or string.find(p150_0, "/Library/Application Support/Zscaler", 1, true)
      or string.find(p150_0, "/Library/Application Support/Google", 1, true)
      or string.find(p150_0, "/Library/Logs/Microsoft/OneDrive", 1, true)
      or string.find(p150_0, "/private/tmp/com.adobe.AcrobatRefreshManager", 1, true)
      or string.find(p150_0, "/Library/ManageEngine/UEMS_Agent/data/dupserverinfo.plist", 1, true)
      or string.find(p150_0, "/usr/local/munkireport/scripts/cache/firewall.plist", 1, true)
      or string.find(p150_0,
        "/Library/Application Support/Adobe/Acrobat/DC/Preferences/cumuPatch.plist", 1, true)
      or string.find(p150_0,
        "/Library/Application Support/Adobe/Reader/DC/WebResources/Resource.+/OWP$", 1, false)
      or string.find(p150_0, "/Library/Application Support/JAMF/tmp.+", 1, false)
      or string.find(p150_0, "/private/tmp/munki-", 1, true)
      or string.find(p150_0,
        "/private/var/folders/zz/zyxvpxvq6csfxvn_n0000000000000/T/DUR[^/]+.json", 1, false)
      or string.find(p150_0, "/private/tmp/nsbranding/enroll.conf", 1, true)
      or string.find(p150_0, "/private/tmp/ip.py", 1, true)
      or string.find(p150_0, "/private/tmp/com.adobe.acrobat.updater", 1, true)
      or string.find(p150_0, "/Users/Shared/SplashtopStreamer", 1, true)
      or string.find(p150_0, "/Library/LaunchAgents/com.github.macadmins.Nudge.plist", 1, true) then
      return true
    end
    return false
  end
  return true
end

function IsExcludedByImagePathFileExtension(p151_0, p151_1)
  if p151_0 ~= nil
    and p151_0 ~= ""
    and p151_1 ~= nil
    and p151_1 ~= ""
    and string.sub(p151_1, 1, 1) == "." then
    if string.find(p151_0, "/gpg", 1, true) and string.find(p151_1, ".gpg", 1, true) ~= 1 then
      return true
    end
    if string.find(p151_1, ".gpg", 1, true) == 1 and not string.find(p151_0, "/gpg", 1, true) then
      return true
    end
    p151_1 = p151_1 .. '"'
    local r151_0 = {
      ["/usr/local/bin/cmake"] = '.cmake".make".marks"', ["/usr/bin/cmake"] = '.cmake".make".marks"',
      ["/usr/bin/influxd"] = '.tsm".wal"', ["/opt/besclient/bin/besclient"] = '.qid"',
      ["/usr/lib/systemd/systemd"] = '.service".conf".scope".slice"',
      ["/lib/systemd/systemd"] = '.service".conf".scope".slice"',
      ["/usr/lib/jvm/java-8-openjdk-amd64/jre/bin/java"] = '.deleted".cql".snapshot"',
      ["/usr/lib/jvm/java-11-openjdk-amd64/bin/java"] = '.instance".target"',
      ["/usr/bin/python"] = '.mo".cocci"',
      ["/usr/libexec/platform-python"] = '.mo".cmake".solv".cocci".catalog".service".erb"',
      ["/usr/local/bin/node"] = '.__ivy_ngcc_bak".flow"',
      ["/usr/bin/node"] = '.__ivy_ngcc_bak".graph"',
      ["/usr/lib/firefox-esr/firefox-esr"] = '.final".vlpset".sbstore"',
      ["/usr/lib/firefox/firefox"] = '.final".vlpset".sbstore"',
      ["/usr/lib64/firefox/firefox"] = '.final".vlpset".sbstore"',
      ["/home/vsts/miniconda/bin/python"] = '.c~"',
      ["/home/vsts/miniconda/envs/test_e2e/bin/python"] = '.c~".pyc"',
      ["/usr/lib/systemd/system-generators/systemd-fstab-generator"] = '.mount"',
      ["/usr/bin/containerd"] = '.del-status"', ["/usr/share/teams/teams"] = '.cache-6".cache-7"',
      ["/usr/bin/x86_64-linux-gnu-gcov-7"] = '.gcov"', ["/usr/bin/snap"] = '.cmake".make".marks"',
      ["/usr/java/jdk"] = '.jar"', ["/usr/sbin/adclient"] = '.pol"',
      ["/opt/atlassian/jira/jre/bin/java"] = '.location".properties".nmea"',
      ["/opt/splunk/bin/splunkd"] = '.manifest_values_dirty"',
      ["/opt/splunk/bin/splunk-optimize"] = '.merge"', ["/opt/splunk/bin/python"] = '.ckpt"',
      ["/usr/sbin/atopacctd"] = '.paf"', ["/usr/sbin/hardlink"] = '.$$$___cleanit___$$$"',
      ["/usr/lib/systemd/user-generators/systemd-xdg-autostart-generator"] = '.service"',
      ["/opt/ds_agent/ds_am"] = '.len".retry"', ["/opt/gitlab/embedded/bin/git"] = '.salt"',
      ["/opt/gitlab/embedded/bin/ruby"] = '.erb"', ["/usr/bin/vim"] = '.sh~".sql~"',
      ["/usr/bin/ruby"] = '.ri"', ["/usr/libexec/openssh/sftp-server"] = '.j2"',
      ["/usr/bin/qtcreator"] = '.~"', ["/usr/bin/containerd-shim-runc-v2"] = '.address"',
      ["/var/cfengine/bin/cf-agent"] = '.cfnew".cfedited"',
      ["/var/cfengine/sbin/cfexecd"] = '.cfnew".cfedited"', ["/opt/splunk/bin/mongod"] = '.ns"',
      ["/opt/kube/bin/etcd"] = '.snap"', ["/opt/fireeye/bin/xagt"] = '.xmd"',
      ["/usr/bin/nautilus"] = '.trashinfo"', ["/opt/Insomnia/insomnia"] = '.db~"'
    }
    for r151_1, r151_2 in pairs(r151_0) do
      if r151_1 ~= nil
        and r151_1 ~= ""
        and string.find(p151_0, r151_1, 1, true) == 1
        and r151_2 ~= nil
        and r151_2 ~= ""
        and string.find(r151_2, p151_1, 1, true) then
        return true
      end
    end
    local r151_3 = {
      ["/usr/local/bin/cmake"] = '.cmake".make".marks"', ["/bin/make"] = '.mk"',
      ["/bin/clang"] = '.shd".xxxxxx".gcno"', ["/bin/python"] = '.c~"',
      ["/usr/bin/cmake"] = '.cmake".make".marks".in"',
      ["/bin/java"] = '.sz".deleted".nmea".cql".snapshot".cachedfile".timeindex".class".i1".original".tmp".bak~"'
        .. '.durbo".xml~".etag".instance".location".properties".feature".fw".msg5".fslck".parquet".erf-p"',
      ["/usr/bin/fc-cache"] = '.cache-6".cache-7"',
      ["/usr/bin/node"] = '.__ivy_ngcc_bak".graph".lcl"',
      ["/aem65/aemauthor/crx-quickstart"] = '._01_"', ["/usr/sbin/grub-install"] = '.mod".mod-"',
      ["/usr/share/code/code"] = '.vsixmanifest".template".__ivy_ngcc_bak"',
      ["/bin/adrci"] = '.ams"', ["/bin/rsession"] = '.snapshot"',
      ["/bin/node"] = '.__ivy_ngcc_bak".graph"', ["/steam"] = '.old"',
      ["/usr/bin/nvim"] = '.wiki".go~"', ["/bin/postgres"] = '.done"', ["/bin/iccarm"] = '.xxxxxx"',
      ["/sqllib/adm/db2sysc"] = '.log".tda"',
      ["/usr/sbin/php-fpm"] = '.bup".html_old".html_gzip_old"',
      ["/opt/mqsi/iib-10.0.0.26/server/bin/DataFlowEngine"] = '.rmv"', ["/bin/gcc"] = '.xxxxxx"',
      ["/usr/bin/ccache"] = '.xxxxxx"', ["/opt/firefox/firefox-bin"] = '.moz-backup"'
    }
    for r151_4, r151_5 in pairs(r151_3) do
      if string.find(p151_0, r151_4, 1, true) and string.find(r151_5, p151_1, 1, true) then
        return true
      end
    end
    return false
  end
  return false
end

function IsExcludedByImagePathFileExtensionRegEx(p152_0, p152_1)
  if p152_0 ~= nil
    and p152_0 ~= ""
    and p152_1 ~= nil
    and p152_1 ~= ""
    and string.sub(p152_1, 1, 1) == "." then
    p152_1 = p152_1 .. '"'
    local r152_0 = {
      ["/opt/cmake%-(.+)/bin/cmake"] = '.cmake".make".marks"',
      ["/snap/cmake/(%d+)/bin/cmake"] = '.cmake".make".marks"',
      ["/snap/snapd/(%d+)/usr/bin/snap"] = '.cmake".make".marks"',
      ["/usr/lib/jvm/java%-(.+)%-openjdk%-(.*)/(%w+)/bin/java"] = '.deleted".ndjson".nmea".target".jmm".dbtmp".fnt".1".class"',
      ["/snap/core/(%d+)/lib/x86_64%-linux%-gnu/(.*)"] = '.cache-6".cache-7"',
      ["/snap/firefox/(%d+)/usr/lib/firefox/firefox"] = '.final"',
      ["/snap/postman/(%d+)/usr/share/postman/postman"] = '.cache-6".cache-7"',
      ["/snap/teams-for-linux/(%d+)/teams-for-linux"] = '.cache-6".cache-7"',
      ["/snap/notepad-plus-plus/(%d+)/gnome-platform/usr/bin/fc-cache"] = '.cache-6".cache-7"',
      ["/opt/tableau/tableau_server/packages/pgsql%.(%d+)%.(%d+)%.(%d+)%.(%d+)/bin/postgres"] = '.done".ftl"',
      ["/opt/tableau/tableau_server/packages/apigateway%.(%d+)%.(%d+)%.(%d+)%.(%d+)/run-apigateway"] = '.done".ftl"'
    }
    for r152_1, r152_2 in pairs(r152_0) do
      if r152_1 ~= nil
        and r152_1 ~= ""
        and string.find(p152_0, r152_1) == 1
        and r152_2 ~= nil
        and r152_2 ~= ""
        and string.find(r152_2, p152_1, 1, true) then
        return true
      end
    end
    return false
  end
  return false
end

function IsExcludedByImagePathFileExtensionSuffix(p153_0, p153_1)
  if p153_0 ~= nil
    and p153_0 ~= ""
    and p153_1 ~= nil
    and p153_1 ~= ""
    and string.sub(p153_1, 1, 1) ~= "." then
    p153_1 = '"' .. p153_1 .. '"'
    local r153_0 = { ["/usr/bin/qtcreator"] = '"~"' }
    for r153_1, r153_2 in pairs(r153_0) do
      if r153_1 ~= nil
        and r153_1 ~= ""
        and string.find(p153_0, r153_1, 1, true) == 1
        and r153_2 ~= nil
        and r153_2 ~= ""
        and string.find(r153_2, p153_1, 1, true) then
        return true
      end
    end
    return false
  end
  return false
end

function IsRansomwareProcessImagePathExtensionExcluded(p154_0, p154_1)
  if p154_0 ~= nil
    and p154_0 ~= ""
    and p154_1 ~= nil
    and p154_1 ~= ""
    and string.sub(p154_1, 1, 1) == "." then
    local r154_0 = p154_0:lower()
    return IsExcludedByImagePathFileExtension(r154_0, p154_1)
      or IsExcludedByImagePathFileExtensionRegEx(r154_0, p154_1)
  end
  return false
end

function CheckFileExtnIncludeProcessId(p155_0, p155_1)
  if p155_0 ~= nil
    and p155_0 ~= ""
    and p155_1 ~= nil
    and p155_1 ~= ""
    and string.sub(p155_1, 1, 1) == "." then
    local r155_0, r155_1 = string.match(p155_0, "pid:(%w+),ProcessStart:(%w+)")
    if r155_0 ~= nil and r155_0 ~= "" then
      if string.find(p155_1, r155_0, 1, true) == 2
        or string.find(p155_1, ".log" .. r155_0, 1, true) == 1 then
        return true
      end
      return false
    end
    return false
  end
  return false
end

function IsStringInTable(p156_0, p156_1)
  if p156_0 ~= nil and #p156_0 ~= 0 and p156_1 ~= nil and p156_1 ~= "" then
    for r156_0, r156_1 in pairs(p156_0) do
      if p156_1 == r156_1 then
        return true
      end
    end
    return false
  end
  return false
end

function checkParentCmdline(p157_0, p157_1, p157_2)
  if p157_2 ~= 0 and p157_0 ~= nil and p157_1 ~= nil and type(p157_1) == "table" then
    local r157_0 = mp.GetParentProcInfo(p157_0)
    if r157_0 == nil then
      return false
    end
    local r157_1 = mp.GetProcessCommandLine(r157_0.ppid)
    if r157_0.image_path ~= nil and r157_0.image_path ~= "" and r157_1 ~= nil and r157_1 ~= "" then
      for r157_2, r157_3 in ipairs(p157_1) do
        if string.find(r157_0.image_path, r157_3[1], 1, true)
          and string.find(r157_1, r157_3[2], 1, true) then
          return true
        end
      end
    end
    return checkParentCmdline(r157_0.ppid, p157_1, p157_2 - 1)
  end
  return false
end

function checkParentCmdlineCaseInsensitive(p158_0, p158_1, p158_2, p158_3)
  if p158_1 and type(p158_1) == "table" then
    p158_3 = p158_3 or true
    if type(p158_3) == "boolean" then
      for r158_0, r158_1 in ipairs(p158_1) do
        r158_1[1] = string.lower(r158_1[1])
        r158_1[2] = string.lower(r158_1[2])
      end

      local function r158_2(p159_0, p159_1, p159_2, p159_3)
        if p159_2 ~= 0 and p159_0 ~= nil and p159_1 ~= nil and type(p159_1) == "table" then
          local r159_0 = mp.GetParentProcInfo(p159_0)
          if r159_0 == nil then
            return false
          end
          local r159_1 = mp.GetProcessCommandLine(r159_0.ppid)
          if r159_0.image_path and r159_0.image_path ~= "" and r159_1 and r159_1 ~= "" then
            for r159_2, r159_3 in ipairs(p159_1) do
              local r159_4 = string.find(string.lower(r159_0.image_path), r159_3[1], 1, p159_3)
              if r159_4 and string.find(string.lower(r159_1), r159_3[2], 1, p159_3) then
                local r159_5 = r159_0.image_path
                local r159_6 = r159_1
                return true, r159_5, r159_6, r159_0.ppid
              end
            end
          end
          return r158_2(r159_0.ppid, p159_1, p159_2 - 1)
        end
        return false
      end

      return r158_2(p158_0, p158_1, p158_2, p158_3)
    end
    return false
  end
  return false
end

function isParentPackageManager(p160_0, p160_1)
  if p160_0 == nil then
    return false
  end
  local r160_0 = r0_7()
  if r160_0 ~= nil and type(r160_0) == "table" then
    if p160_1 then
      local r160_1 = nil
      if bm then
        r160_1 = bm.get_imagepath()
      else
        r160_1 = MpCommon.GetImagePathFromPid(p160_0)
      end
      local r160_2 = mp.GetProcessCommandLine(p160_0)
      if (r160_2 == nil or r160_2 == "") and bm then
        local r160_3 = bm.get_current_process_startup_info()
        if r160_3 ~= nil then
          r160_2 = r160_3.command_line
        end
      end
      if r160_1 == nil or r160_1 == "" then
        local r160_4 = "Failed to fetch process details for " .. p160_0
        bm.add_related_string("error", r160_4, bm.RelatedStringBMReport)
        return false
      end
      for r160_5, r160_6 in ipairs(r160_0) do
        local r160_7 = r160_6[1]
        local r160_8 = r160_6[2]
        local r160_9
        if r160_7 == "" then
          r160_9 = true
        else
          r160_9 = string.find(r160_1, r160_7, 1, true)
        end
        local r160_10 = r160_8 == ""
          or r160_2 ~= nil and r160_2 ~= "" and string.find(r160_2, r160_8, 1, true)
        if r160_9 and r160_10 then
          return true
        end
      end
      if string.find(r160_1, "/python", 1, true)
        or string.find(r160_1, "/bash", 1, true)
        or string.find(r160_1, "/bin/sh", 1, true) then
        if string.find(r160_2, "BECOME-SUCCESS", 1, true)
          and string.find(r160_2, "/usr/bin/python", 1, true) then
          return true
        end
        local r160_11 = mp.GetParentProcInfo(p160_0)
        if r160_11 ~= nil then
          local r160_12 = mp.GetProcessCommandLine(r160_11.ppid)
          if r160_12 ~= nil
            and r160_12 ~= ""
            and string.find(r160_12, "BECOME-SUCCESS", 1, true)
            and string.find(r160_12, "/usr/bin/python", 1, true)
            and string.find(r160_11.image_path or "", "/sudo", 1, true) then
            return true
          end
        end
      end
    end
    return checkParentCmdline(p160_0, r160_0, 3)
  end
  return false
end

function ipv4ToInt(p161_0)
  local r161_0 = 0
  if p161_0 then
    local r161_1 = { string.match(p161_0, "(%d+)%.(%d+)%.(%d+)%.(%d+)") }
    local r161_2 = { 24, 16, 8, 0 }
    for r161_3 = 1, 4 do
      local r161_4 = tonumber
      local r161_5 = r161_1[r161_3]
      r161_4 = r161_4(r161_5 or 256)
      if r161_4 > 255 then
        return nil
      end
      r161_0 = r161_0 + mp.shl32(r161_4, r161_2[r161_3])
    end
    return r161_0
  end
  return nil
end

function ipv4IsPrivateRange(p162_0)
  local r162_0 = { { 167772160, 8 }, { 2886729728, 12 }, { 3232235520, 16 }, { 3758096384, 4 } }
  p162_0 = ipv4ToInt(p162_0)
  if p162_0 then
    for r162_1, r162_2 in pairs(r162_0) do
      local r162_3 = mp.shl32(4294967295, 32 - r162_2[2])
      if r162_2[1] == mp.bitand(p162_0, r162_3) then
        return true
      end
    end
    return false
  end
  return false
end

function isPublicIP(p163_0)
  return getIpAddressClass(p163_0) == 3
end

function isPrivateIP(p164_0)
  return getIpAddressClass(p164_0) == 1
end

function isIPInNetmaskRange(p165_0, p165_1, p165_2)
  return r0_56(p165_1, p165_0) <= 32 - p165_2
end

function getIpAddressClass(p166_0)
  local r166_0 = 1
  local r166_1, r166_2 = 3, 4
  local r166_3 = 7
  local r166_4 = r0_10(p166_0)
  if #r166_4 == 0 then
    return 8
  end
  if r166_4[1] == 10 then
    return r166_0
  end
  if r166_4[1] == 192 then
    if r166_4[2] == 168 then
      return r166_0
    end
    if r166_4[2] == 0 then
      if r166_4[3] == 0 then
        return r166_0
      end
      if r166_4[3] == 2 then
        return r166_3
      end
    elseif r166_4[2] == 51 then
      return r166_3
    end
    return r166_1
  end
  if r166_4[1] == 172 and r166_4[2] >= 16 and r166_4[2] <= 31 then
    return r166_0
  end
  if r166_4[1] == 127 then
    return 2
  end
  if r166_4[1] == 128 then
    return r166_2
  end
  if r166_4[1] == 191 and r166_4[2] == 255 then
    return r166_2
  end
  if r166_4[1] == 233 and r166_4[2] == 255 then
    return r166_2
  end
  if r166_4[1] == 169 and r166_4[2] == 254 then
    return 5
  end
  if r166_4[1] == 198 then
    if r166_4[2] == 18 or r166_4[2] == 19 or r166_4[2] == 51 and r166_4[3] == 100 then
      return r166_0
    end
    return r166_1
  end
  if r166_4[1] == 203 and r166_4[2] == 0 and r166_4[3] == 113 then
    return r166_3
  end
  if r166_4[1] == 100 and r166_4[2] >= 64 and r166_4[2] < 128 then
    return 6
  end
  if r166_4[1] == 0 then
    return r166_2
  end
  if p166_0 == "255.255.255.255" then
    return r166_2
  end
  return r166_1
end

function updateDomainInfo()
  local r167_0 = nil
  local r167_1 = ""
  local r167_2 = {}
  local r167_3 = {}
  local r167_4 = 2

  local function r167_5(p168_0, p168_1, p168_2)
    local r168_0 = sysio.GetRegValueAsString(p168_0, p168_1)
    if r168_0 then
      r168_0 = r168_0:lower()
      if r167_2[r168_0] then
        r167_2[r168_0] = mp.bitor(p168_2, r167_2[r168_0])
      else
        r167_2[r168_0] = p168_2
      end
    end
  end

  pcall(MpCommon.RollingQueueErase, "domainInfo")
  local r167_6 = sysio.RegOpenKey("HKLM\\SYSTEM\\CurrentControlSet\\Services\\iphlpsvc\\Parameters\\ADHarvest")
  if r167_6 then
    local r167_7 = r167_5
    r167_7(r167_6, "LastFetchDomain", 1)
  end
  local r167_8 = sysio.RegOpenKey("HKLM\\Software\\Microsoft\\Windows\\CurrentVersion\\Internet Settings\\Connections")
  if r167_8 then
    local r167_9 = r167_5
    r167_9(r167_8, "DefaultConnectionSettings", 32768)
  end
  local r167_10 = sysio.RegOpenKey("HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip\\Parameters")
  if r167_10 then
    local r167_11 = sysio.GetRegValueAsString(r167_10, "HostName")
    r167_1 = r167_11
    r167_1 = r167_1 and r167_1:lower() or ""
    r167_11 = #r167_1
    if r167_11 > 0 then
      AppendToRollingQueue("domainInfo", "TCP-hostname", r167_1, 604800, 100)
    end
    r167_11 = r167_5
    r167_11(r167_10, "Domain", r167_4)
    r167_11 = r167_5
    r167_11(r167_10, "ICSDomain", 4)
    r167_11 = sysio
    local r167_12 = r167_11.GetRegValueAsString(r167_10, "SearchList")
    if r167_12 then
      local r167_13 = r167_12:lower()
      local r167_14 = split(r167_13, ",")
      r167_13 = r167_14
      local r167_15, r167_16
      r167_14, r167_15, r167_16 = ipairs(r167_13)
      for r167_17, r167_18 in r167_14, r167_15, r167_16 do
        if not r167_3[r167_18] then
          r167_3[r167_18] = 1
          AppendToRollingQueue("TCP-searchList", r167_18, 1, 604800, 100)
        end
      end
    end
  end
  r167_0 = nil
  local r167_19 = "HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip\\Parameters\\Interfaces"
  local r167_20 = sysio.RegOpenKey(r167_19)
  if r167_20 then
    local r167_21 = sysio.RegEnumKeys(r167_20)
    if r167_21 then
      for r167_22, r167_23 in ipairs(r167_21) do
        local r167_24 = sysio.RegOpenKey(string.format("%s\\%s", r167_19, r167_23))
        if r167_24 then
          local r167_25 = r167_5
          r167_25(r167_24, "Domain", r167_4)
          r167_25 = r167_5
          r167_25(r167_24, "DhcpDomain", 8)
          r167_25 = r167_5
          r167_25(r167_24, "DefaultGateway", 16)
          r167_25 = r167_5
          r167_25(r167_24, "DhcpDefaultGateway", 32)
          r167_25 = r167_5
          r167_25(r167_24, "IPAddress", 64)
          r167_25 = r167_5
          r167_25(r167_24, "DhcpIPAddress", 128)
          r167_25 = r167_5
          r167_25(r167_24, "SubnetMask", 256)
          r167_25 = r167_5
          r167_25(r167_24, "DhcpSubnetMask", 512)
          r167_25 = r167_5
          r167_25(r167_24, "NameServer", 1024)
          r167_25 = r167_5
          r167_25(r167_24, "DhcpNameServer", 2048)
        end
      end
    end
  end
  r167_19 = "HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip\\Parameters\\DNSRegisteredAdapters"
  local r167_26 = sysio.RegOpenKey(r167_19)
  r167_20 = r167_26
  if r167_20 then
    local r167_27 = sysio.RegEnumKeys(r167_20)
    if r167_27 then
      for r167_28, r167_29 in ipairs(r167_27) do
        local r167_30 = sysio.RegOpenKey(string.format("%s\\%s", r167_19, r167_29))
        if r167_30 then
          local r167_31 = r167_5
          r167_31(r167_30, "AdapterDomainName", 4096)
          r167_31 = r167_5
          r167_31(r167_30, "Hostname", 8192)
          r167_31 = r167_5
          r167_31(r167_30, "PrimaryDomainName", 16384)
        end
      end
    end
  end
  r167_19 = "HKLM\\SYSTEM\\CurrentControlSet\\Services\\Tcpip6\\Parameters\\Interfaces"
  local r167_32 = sysio.RegOpenKey(r167_19)
  r167_20 = r167_32
  if r167_20 then
    local r167_33 = sysio.RegEnumKeys(r167_20)
    if r167_33 then
      for r167_34, r167_35 in ipairs(r167_33) do
        local r167_36 = sysio.RegOpenKey(string.format("%s\\%s", r167_19, r167_35))
        if r167_36 then
          local r167_37 = sysio.GetRegValueAsString(r167_36, "Dhcpv6DomainSearchList")
          if r167_37 then
            r167_37 = r167_37:lower()
            if not r167_3[r167_37] then
              r167_3[r167_37] = 1
              AppendToRollingQueue("TCP-searchList", r167_37, 1, 604800, 100)
            end
          end
        end
      end
    end
  end
  local r167_38, r167_39, r167_40 = pairs(r167_2)
  for r167_41, r167_42 in r167_38, r167_39, r167_40 do
    AppendToRollingQueue("domainInfo", r167_41, r167_42, 604800, 100)
  end
  return r167_1, r167_2, r167_3
end

function isValidLocalDomain(p169_0)
  p169_0 = p169_0:lower()
  local r169_0 = IsKeyValuePairInRollingQueue("domainInfo", "TCP-hostname", p169_0)
  if r169_0 then
    return 1
  end
  if not IsKeyInRollingQueue("domainInfo", p169_0)
    and 0 == (GetRollingQueueCount("domainInfo") or 0) then
    local r169_1, r169_2 = updateDomainInfo()
    if r169_1 == p169_0 then
      return 1
    end
    if r169_2[p169_0] then
      return 2
    end
  end
  return 0
end

function parseLogonEvent(p170_0)
  local r170_0 = split(p170_0.utf8p2, ";")
  local r170_1 = {}

  local function r170_2(p171_0, p171_1)
    local r171_0
    if p171_0 == "TN" or p171_0 == "Wsn" then
      local r171_1 = (p171_0 == "TN" or p171_0 == "Wsn" or p171_0 == "TDN" or p171_0 == "Ip")
        and tostring(p171_1)
      r171_0 = r171_1 or p171_1
    else
      local r171_2 = type(p171_1) == "string" and p171_1:lower()
      if r171_2 then
        r171_0 = r171_2
      else
        local r171_3 = (p171_0 == "TN" or p171_0 == "Wsn" or p171_0 == "TDN" or p171_0 == "Ip")
          and tostring(p171_1)
        r171_0 = r171_3 or p171_1
      end
    end
    return r171_0
  end

  if r170_0 then
    for r170_3, r170_4 in ipairs(r170_0) do
      local r170_5, r170_6 = pcall(kvsplit, r170_4, ":", r170_1, r170_2)
      if not r170_5 then
        error(r170_6 .. p170_0.utf8p2)
      end
    end
  end
  r170_0 = split(p170_0.utf8p1, ";")
  if r170_0 then
    for r170_7, r170_8 in ipairs(r170_0) do
      local r170_9, r170_10 = pcall(kvsplit, r170_8, ":", r170_1, r170_2)
      if not r170_9 then
        error(r170_10 .. p170_0.utf8p1)
      end
    end
  end
  if r170_1.TDN and r170_1.TDN ~= "" then
    r170_1.TFUN = r170_1.TDN:lower() .. "\\" .. r170_1.TN:lower()
  else
    r170_1.TFUN = r170_1.TN:lower()
  end
  if r0_14(r170_1) then
    r170_1.Ip = "LT:2"
  end
  return r170_1
end

function processPasswordChangeEvent(p172_0)
  local r172_0 = MpCommon.GetCurrentTimeT()
  MpCommon.OverwritePersistContextNoPath("RDP-PWC-" .. p172_0.TN,
    { r172_0 .. "_" .. p172_0.SDN .. "_" .. p172_0.SUN }, 315360000)
end

function isIPInExclusionList(p173_0, p173_1, p173_2)
  p173_1 = p173_1 or {}
  local r173_0 = {}
  if p173_2 then
    r173_0 = r0_51()
  end
  local r173_1 = convert_to_hashtable(p173_1, r173_0)
  if r173_1 then
    for r173_2 in pairs(r173_1) do
      local r173_3 = split(r173_2, "/")
      local r173_4 = r173_3[1]
      local r173_5 = r173_3[2]
      if r173_5 then
        local r173_6, r173_7 = pcall(isIPInNetmaskRange, p173_0, r173_4, r173_5)
        if r173_6 and r173_7 then
          return true
        end
      elseif r173_2 == p173_0 then
        return true
      end
    end
  end
  return false
end

function addDefenderIPExclusion(p174_0)
  local r174_0 = GetRollingQueueKeyValue("DefenderExclusion", "IpAddresses")
  if r174_0 then
    r174_0 = r174_0 .. "," .. p174_0
  else
    r174_0 = p174_0
  end
  AppendToRollingQueue("DefenderExclusion", "IpAddresses", r174_0, 3600, 2)
end

function removeDefenderIPExclusion(p175_0)
  local r175_0 = GetRollingQueueKeyValue("DefenderExclusion", "IpAddresses")
  if r175_0 then
    local r175_1 = split(r175_0, ",")
    local r175_2 = ""
    for r175_3, r175_4 in pairs(r175_1) do
      if r175_4 ~= p175_0 then
        local r175_5 = r175_2
        r175_2 = r175_5 .. "," .. r175_4
      end
    end
    AppendToRollingQueue("DefenderExclusion", "IpAddresses", r175_2, 3600, 2)
  end
end

function checkLogonSuccessEvent(p176_0)
  local r176_0 = parseLogonEvent(p176_0)
  local r176_1 = getIpAddressClass(r176_0.Ip)
  if r176_1 == 2 or r176_1 == 8 then
    return
  end
  if GetRollingQueueCount("RDP-Ip-Successful-Counter") >= 1000 then
    return
  end
  local r176_2 = r0_29()
  if r176_2.status == 4 then
    return
  end
  if IsKeyInRollingQueue("BruteForceProtection-Cloud-Config", "signature_disable") then
    return
  end
  local r176_3 = true
  r176_3 = not r0_12() and r176_3
  r0_28()
  if r0_15(r176_0) then
    r0_58(r176_0, true, r176_3)
    local r176_4, r176_5 = r0_33(r176_0)
    local r176_6 = tonumber(GetRollingQueueKeyValue("RDP-Ip-Successful-Counter", r176_0.Ip))
    r176_6 = not (r176_6 == 1 or GetRollingQueueKeyValue("BruteForceCloudQueryHistory", r176_0.Ip))
      and 1
      or r176_6
    if mp.bitand(r176_4, 1) == 1 or r176_6 == 1 then
      local r176_7 = r0_54(r176_5, r176_0, r176_3)
      r176_7.ip_address_class = r176_1
      if r176_1 == 1 and r176_2.block_local_ip == false then
        return
      end
      if r176_1 ~= 3 then
        r176_7.TAG = "NOLOOKUP"
      end
      if GetRollingQueueKeyValue("SuccessCloudCallProcessingQueue", r176_0.Ip) == "1" then
        r0_27("BF-HighVolumeRequest", r176_0.Ip, 1, 86400, 1000)
        return
      end
      AppendToRollingQueue("SuccessCloudCallProcessingQueue", r176_0.Ip, 1, 300, 1000)
      AppendToRollingQueue("BruteForceCloudQueryHistory", r176_0.Ip, 0, 604800, 1000)
      r176_7.CONTEXT_SOURCE = "LBFS"
      local r176_8 = SafeGetUrlReputation({ r176_0.Ip }, r176_7, false, 4000, false)
      local r176_9, r176_10, r176_11, r176_12, r176_13 = nil, nil, nil, nil, nil
      if r176_8.urls[r176_0.Ip] then
        r176_9 = r176_8.urls[r176_0.Ip].determination
        r176_10 = r176_8.urls[r176_0.Ip].confidence
        r176_11 = r176_8.urls[r176_0.Ip].context.source
        local r176_14 = r176_8.urls
        r176_14 = r176_14[r176_0.Ip].context
        local r176_15 = r176_14.signature_disable_ttl
        r176_14 = r176_8.urls
        r176_14 = r176_14[r176_0.Ip].context
        local r176_16 = r176_14.clean_bf_resources
        if r176_15 then
          AppendToRollingQueue("BruteForceProtection-Cloud-Config", "signature_disable", r176_15,
            tonumber(r176_15))
        end
        if r176_16 then
          r0_38()
          return
        end
      elseif r176_8.error == 3 then
        r0_27("BF-FailedCloudCalls", "Counter", 1, 86400, 10)
        AppendToRollingQueue("BF-FailedCloudCalls", "LastError", r176_8.err_msg, 86400, 10)
      end
      AppendToRollingQueue("SuccessCloudCallProcessingQueue", r176_0.Ip, 0, 1, 1000)
      if r176_9 == 2 and r176_11 == "BruteforceReputationLookup" and r176_10 >= 70 then
        local r176_17 = {
          IP = r176_0.Ip, WorkStationName = r176_0.Wsn, CONTEXT_SOURCE = "LBFS",
          Username = r176_0.TN, DomainName = r176_0.TDN
        }
        local r176_18 = nil
        local r176_19 = { 180, 900, 3600, 21600, 86400, 604800 }
        local r176_20 = r0_27("RDP_blocked_IP", r176_0.Ip, 1, 604800, 1000)
        r176_20 = math_min(5, r176_20)
        if r176_10 == 100 then
          r176_18 = math_max(r176_19[r176_20], r176_19[3])
        else
          r176_18 = r176_19[r176_20]
        end
        if r176_2.MaxTimeout and r176_2.MaxTimeout ~= 0 then
          r176_18 = math_min(r176_2.MaxTimeout, r176_18)
        end
        if r176_2.AggressiveLevel == 0 and r176_10 == 100
          or r176_2.AggressiveLevel == 1 and r176_10 >= 70
          or r176_2.AggressiveLevel == 2 then
          if r176_2.status == 1 then
            r176_17.FirewallRuleId = MpCommon.AddBlockingFirewallRule(r176_0.Ip, r176_18, true)
            r176_17.BlockingTimeout = r176_18
          end
          bm.trigger_sig("BruteForceDetectionAdditionalInfo", safeJsonSerialize(r176_17))
        end
        AppendToRollingQueue("RDP-Ip-Successful-Counter", r176_0.Ip, 0, 604800, 1000, 1)
        AppendToRollingQueue("RDP-WSN-Successful-Counter", r176_0.Ip, 0, 604800, 1000, 1)
      elseif r176_5.IpScore and r176_5.IpScore > 0 then
        AppendToRollingQueue("RDP_Ip", r176_0.Ip, 0, 604800, 1000, 1)
        AppendToRollingQueue("RDP_Usr", r176_0.TFUN, 0, 604800, 1000, 1)
        AppendToRollingQueue("RDP_blocked_IP", r176_0.Ip, 0, 604800, 1000, 1)
      end
    end
  end
end

function checkLogonFailureEvent(p177_0)
  local function r177_0(p178_0, ...)
    local r178_1 = { pcall(p178_0, ...) }
    if not r178_1[1] then
      error(r178_1[2])
    end
    return table_unpack(r178_1, 2)
  end

  local r177_1 = r177_0(parseLogonEvent, p177_0)
  local r177_2 = r177_0
  r177_2 = r177_2(getIpAddressClass, r177_1.Ip)
  if r177_2 == 2 or r177_2 == 8 then
    return
  end
  if GetRollingQueueCount("RDP-Ip-Successful-Counter") >= 1000
    or GetRollingQueueCount("FW-IPs-Extended") >= 1000 then
    return
  end
  local r177_3 = r177_0(r0_29)
  if r177_3.status == 4 then
    return
  end
  if IsKeyInRollingQueue("BruteForceProtection-Cloud-Config", "signature_disable") then
    return
  end
  local r177_4 = true
  r177_4 = not r177_0(r0_12) and r177_4
  r0_28()
  if (r177_3.status == 0 or r177_3.status == 2) and r0_35(r177_1.Ip) then
    return
  end
  if r0_15(r177_1) then
    if r177_2 ~= 1 and r0_25(r177_1.Ip) then
      return
    end
    if r177_0(isIPInExclusionList, r177_1.Ip, r177_3.ip_exclusion_list, true) then
      return
    end
    r177_0(r0_58, r177_1, false, r177_4)
    local r177_5, r177_6 = r0_63(r177_1)
    if r177_3.learning_mode and not r0_28() then
      return
    end
    if GetRollingQueueKeyValue("CloudCallProcessingQueue", r177_1.Ip) == "1" then
      r0_27("BF-HighVolumeRequest", r177_1.Ip, 1, 86400, 1000)
      return
    end
    local r177_7, r177_8, r177_9 = nil, nil, nil
    if mp.bitand(r177_5, 1) == 1 then
      local r177_10 = r177_0(r0_54, r177_6, r177_1, r177_4)
      local r177_11 = r177_0
      r177_11 = r177_11(safeJsonSerialize, r177_3)
      r177_10.config = r177_11
      r177_10.ip_address_class = r177_2
      r177_11 = r177_3.block_local_ip
      local r177_12, r177_13, r177_14
      if r177_11 or r177_2 ~= 1 then
        AppendToRollingQueue("CloudCallProcessingQueue", r177_1.Ip, 1, 300, 1000)
        r177_10.CONTEXT_SOURCE = "LBFF"
        if r177_2 ~= 3 then
          r177_10.TAG = "NOLOOKUP"
        end
        local r177_15 = SafeGetUrlReputation
        local r177_16 = {}
        local r177_17 = r177_1.Ip
        r177_16[1] = r177_17
        r177_17 = r177_10
        local r177_18 = r177_15(r177_16, r177_17, false, 4000, false)
        r177_15 = r177_18.urls
        if r177_15[r177_1.Ip] then
          local r177_19 = r177_18.urls[r177_1.Ip]
          r177_12 = r177_19.determination
          r177_19 = r177_18.urls[r177_1.Ip]
          r177_13 = r177_19.confidence
          r177_19 = r177_18.urls
          r177_19 = r177_19[r177_1.Ip].context
          r177_14 = r177_19.source
          r177_19 = r177_18.urls
          r177_19 = r177_19[r177_1.Ip].context
          local r177_20 = r177_19.signature_disable_ttl
          r177_19 = r177_18.urls
          r177_19 = r177_19[r177_1.Ip].context
          local r177_21 = r177_19.clean_bf_resources
          if r177_20 then
            AppendToRollingQueue("BruteForceProtection-Cloud-Config", "signature_disable", r177_20,
              tonumber(r177_20))
          end
          if r177_21 then
            local r177_22 = r177_0
            r177_22(r0_38)
            return
          end
        elseif r177_18.error == 3 then
          r0_27("BF-FailedCloudCalls", "Counter", 1, 86400, 10)
          AppendToRollingQueue("BF-FailedCloudCalls", "LastError", r177_18.err_msg, 86400, 10)
          r177_12, r177_13, r177_14 = r177_7, r177_8, r177_9
        else
          r177_12, r177_13, r177_14 = r177_7, r177_8, r177_9
        end
      else
        r177_12, r177_13, r177_14 = r177_7, r177_8, r177_9
      end
      if r177_12 == 1 and r177_14 == "BruteforceReputationLookup" then
        AppendToRollingQueue("RDP_Ip", r177_1.Ip, 0, 604800, 1000, 1)
        AppendToRollingQueue("RDP_Usr", r177_1.TFUN, 0, 604800, 1000, 1)
        AppendToRollingQueue("RDP_blocked_IP", r177_1.Ip, 0, 604800, 1000, 1)
      else
        local r177_23 = nil
        local r177_24 = { 180, 900, 3600, 21600, 86400, 604800 }
        local r177_25 = r0_27("RDP_blocked_IP", r177_1.Ip, 1, 604800, 1000)
        local r177_26 = math_min(5, r177_25)
        r177_25 = r177_26
        if r177_13 == 100 then
          r177_23 = math_max(r177_24[r177_25], r177_24[3])
        else
          r177_23 = r177_24[r177_25]
        end
        r177_26 = r177_3.MaxTimeout
        if r177_26 and r177_3.MaxTimeout ~= 0 then
          r177_23 = math_min(r177_3.MaxTimeout, r177_23)
        end
        if r177_2 == 1 and not r177_3.block_local_ip then
          local r177_27 = GetRollingQueueKeyValue("domainInfo", r177_1.Ip)
          local r177_28
          if r177_27 and mp.bitand(r177_27, 48) ~= 0 then
            r177_28 = true
          else
            r177_28 = false
          end
          if not r177_28 then
            return
          end
          local r177_29 = versioning.IsSampled(20000, true, true, true)
          if r177_29 then
            r177_10.CONTEXT_SOURCE = "LBFF"
            r177_10.TAG = "NOLOOKUP"
            local r177_30 = SafeGetUrlReputation
            local r177_31 = {}
            local r177_32 = r177_1.Ip
            r177_31[1] = r177_32
            r177_32 = r177_10
            local r177_33 = r177_30(r177_31, r177_32, false, 2000, false)
            r177_30 = r177_33.urls
            if r177_30[r177_1.Ip] then
              local r177_34 = r177_33.urls[r177_1.Ip]
              local r177_35 = r177_34.determination
              r177_34 = r177_33.urls[r177_1.Ip]
              r177_13 = r177_34.confidence
              r177_34 = r177_33.urls
              r177_34 = r177_34[r177_1.Ip].context
              local r177_36 = r177_34.source
              r177_34 = r177_33.urls
              r177_34 = r177_34[r177_1.Ip].context
              local r177_37 = r177_34.signature_disable_ttl
              r177_34 = r177_33.urls
              r177_34 = r177_34[r177_1.Ip].context
              local r177_38 = r177_34.clean_bf_resources
              if r177_37 then
                AppendToRollingQueue("BruteForceProtection-Cloud-Config", "signature_disable",
                  r177_37, tonumber(r177_37))
              end
              if r177_38 then
                r0_38()
                return
              end
            elseif r177_33.error == 3 then
              r0_27("BF-FailedCloudCalls", "Counter", 1, 86400, 10)
              AppendToRollingQueue("BF-FailedCloudCalls", "LastError", r177_33.err_msg, 86400, 10)
            end
          end
        end
        if r177_3.AggressiveLevel == 0 and r177_13 == 100
          or r177_3.AggressiveLevel == 1 and r177_13 >= 70
          or r177_3.AggressiveLevel == 2 then
          local r177_39 = {}
          r177_39.IP = r177_1.Ip
          r177_39.WorkStationName = r177_1.Wsn
          r177_39.CONTEXT_SOURCE = "LBFF"
          local r177_40 = r177_1.TN
          r177_39.Username = r177_40
          r177_40 = r177_1.TDN
          r177_39.DomainName = r177_40
          r177_40 = r177_3.status
          if r177_40 == 1 then
            local r177_41 = MpCommon.AddBlockingFirewallRule(r177_1.Ip, r177_23, true)
            r177_39.FirewallRuleId = r177_41
            r177_39.BlockingTimeout = r177_23
          end
          bm.trigger_sig("BruteForceDetectionAdditionalInfo", safeJsonSerialize(r177_39))
        end
        r0_34(r177_1.Ip, r177_23)
        AppendToRollingQueue("CloudCallProcessingQueue", r177_1.Ip, 0, 1, 1000)
      end
    elseif r177_2 ~= 1 and versioning.IsSampled(100, false, true, true) then
      if GetRollingQueueCount("RDP-IP-Failed-Counter") == 1000 then
        return
      end
      if GetRollingQueueKeyValue("RDP-IP-Failed-Counter", r177_1.Ip) == "1"
        and GetRollingQueueKeyValue("RDP-Ip-Failed-Counter", r177_1.Ip) == nil then
        local r177_42 = r0_54(r177_6, r177_1, r177_4)
        r177_42.ip_address_class = r177_2
        r177_42.CONTEXT_SOURCE = "LBFF"
        r177_42.reason = "spraying attack"
        local r177_43 = SafeGetUrlReputation
        local r177_44 = {}
        local r177_45 = r177_1.Ip
        r177_44[1] = r177_45
        r177_45 = r177_42
        local r177_46 = r177_43(r177_44, r177_45, false, 2000, false)
        r177_43 = r177_46.urls
        if r177_43[r177_1.Ip] then
          local r177_47 = r177_46.urls[r177_1.Ip]
          local r177_48 = r177_47.determination
          r177_47 = r177_46.urls[r177_1.Ip]
          local r177_49 = r177_47.confidence
          r177_47 = r177_46.urls
          r177_47 = r177_47[r177_1.Ip].context
          local r177_50 = r177_47.source
          r177_47 = r177_46.urls
          r177_47 = r177_47[r177_1.Ip].context
          local r177_51 = r177_47.signature_disable_ttl
          r177_47 = r177_46.urls
          r177_47 = r177_47[r177_1.Ip].context
          local r177_52 = r177_47.clean_bf_resources
          if r177_51 then
            AppendToRollingQueue("BruteForceProtection-Cloud-Config", "signature_disable", r177_51,
              tonumber(r177_51))
          end
          if r177_52 then
            r0_38()
            return
          end
          if r177_49 == 100 then
            r0_27("RDP_Ip", r177_1.Ip, 100, 604800, 1000)
          end
        elseif r177_46.error == 3 then
          r0_27("BF-FailedCloudCalls", "Counter", 1, 86400, 10)
          AppendToRollingQueue("BF-FailedCloudCalls", "LastError", r177_46.err_msg, 86400, 10)
        end
      end
    end
  end
end

local function r0_69(p179_0)
  local r179_0 = {}
  local r179_1 = {
    "GenB_FLAG_SameExtension", "GenB_FLAG_Encrypt3Folder", "GenB_FLAG_SameRenameFolder",
    "GenB_FLAG_AllFileUnknown", "GenB_FLAG_SameMagicByte", "GenB_FLAG_AllFileHasHighEntropy",
    "GenB_FLAG_AllFileMagicExtMismatch"
  }
  for r179_2 = 1, #r179_1 do
    table.insert(r179_0,
      r179_1[r179_2] .. "=" .. tostring(mp.bitand(p179_0, math_pow(2, r179_2 - 1)) > 0))
  end
  return r179_0
end

function RansomwareFeatures()
  local r180_0, r180_1, r180_2, r180_3, r180_4, r180_5, r180_6, r180_7 = 1, 2, 4, 8, 16, 32, 64, 0
  local r180_8 = bm.get_current_process_startup_info()
  r180_8 = r180_8.ppid or -1
  local r180_9 = "genb_ransom_meta_" .. r180_8
  local r180_10 = MpCommon.RollingQueueCount(r180_9)
  if r180_10 ~= nil and r180_10 >= 25 and r180_10 <= 100 then
    local r180_11 = GetRollingQueue(r180_9)
    if r180_11 == nil or type(r180_11) ~= "table" then
      return mp.CLEAN
    end
    do
      local r180_12, r180_13 = "", ""
      local r180_14 = {}
      local r180_15 = 0
      local r180_16 = {}
      local r180_17, r180_18 = 0, 0
      local r180_19 = {}
      local r180_20, r180_21, r180_22, r180_23 = 0, 0, 0, ""
      local r180_24, r180_25, r180_26, r180_27, r180_28, r180_29 = "", "", "", "", "", ""
      local r180_30, r180_31, r180_32 = ipairs(r180_11)
      local r180_33 = false
      for r180_34, r180_35 in r180_30, r180_31, r180_32 do
        local r180_36 = explode(r180_35.value, "|")
        local r180_37 = r180_36
        local r180_38 = r180_37[1]
        local r180_39 = r180_37[2]
        local r180_40 = r180_37[3]
        local r180_41 = r180_37[4]
        local r180_42 = r180_37[6]
        local r180_43 = r180_37[7]
        r180_36 = r180_16[r180_38]
        if r180_36 ~= 1 then
          r180_17 = r180_17 + 1
          r180_16[r180_38] = 1
        end
        r180_36 = string
        r180_36 = r180_36.match
        r180_36 = r180_36(r180_39, "(.*[/\\])")
        r180_12 = r180_36
        r180_36 = mp
        r180_36 = r180_36.crc32
        r180_36 = r180_36(0, r180_12, 1, #r180_12)
        local r180_44 = r180_36
        r180_36 = r180_14[r180_44]
        if r180_36 ~= 1 then
          r180_15 = r180_15 + 1
          r180_14[r180_44] = 1
        end
        r180_36 = string
        r180_36 = r180_36.match
        r180_36 = r180_36(r180_40, "(.*[/\\])")
        if r180_36 ~= r180_12 and r180_33 == false then
          r180_33 = true
        end
        if r180_41 == "Unknown" then
          r180_18 = r180_18 + 1
        end
        r180_36 = r180_19[r180_42]
        if r180_36 ~= 1 then
          r180_20 = r180_20 + 1
          r180_19[r180_42] = 1
        end
        r180_36 = ExtensionToMagicMismatch
        r180_36 = r180_36(r180_38, r180_42)
        if r180_36 == true then
          r180_22 = r180_22 + 1
        end
        if r180_43 >= 7 then
          r180_21 = r180_21 + 1
        end
      end
      if r180_17 == 1 then
        r180_7 = mp.bitor(r180_7, r180_0)
      end
      if r180_15 > 3 then
        r180_7 = mp.bitor(r180_7, r180_1)
      end
      if r180_33 == false then
        r180_7 = mp.bitor(r180_7, r180_2)
      end
      if r180_18 == r180_10 then
        r180_7 = mp.bitor(r180_7, r180_3)
      end
      if r180_20 == 1 then
        r180_7 = mp.bitor(r180_7, r180_4)
      end
      if r180_21 == r180_10 then
        r180_7 = mp.bitor(r180_7, r180_5)
      end
      if r180_22 == r180_10 then
        local r180_45 = mp.bitor(r180_7, r180_6)
        r180_7 = r180_45
      end
    end
  end
  return r0_69(r180_7)
end

function taint(p181_0, p181_1, p181_2, p181_3, p181_4)
  p181_4 = p181_4 or 500
  local r181_0 = p181_3 or ""
  local r181_1, r181_2 = pcall(MpCommon.RollingQueueCreate, p181_1, p181_4, p181_2, 1)
  if r181_1 then
    local r181_3, r181_4 = pcall(MpCommon.RollingQueueAppend, p181_1, p181_0, r181_0, p181_2)
    r181_2 = r181_4
    return r181_3
  end
  return false
end

function isTainted(p182_0, p182_1)
  local r182_0, r182_1 = pcall(MpCommon.RollingQueueQueryKey, p182_1, p182_0)
  local r182_2
  if r182_0 and r182_1 then
    r182_2 = r182_1.value
  end
  local r182_3 = r182_0 and r182_1 ~= nil
  local r182_4 = r182_2
  return r182_3, r182_4
end

local function r0_70(p183_0)
  local r183_0, r183_1 = pcall(MpCommon.RollingQueueCount, p183_0)
  if r183_0 then
    return r183_1
  end
  return 0
end

local function r0_71(p184_0)
  return MpCommon.GetPersistContextCount(p184_0)
end

function checkFilePathInProcessCommandline(p185_0, p185_1, p185_2, p185_3)
  if p185_0 ~= nil and p185_1 ~= nil then
    local r185_0 = p185_3
    r185_0 = (p185_3 == 0 or p185_3 == nil) and 3 or r185_0
    local r185_1 = mp.GetProcessCommandLine(p185_0)
    if r185_1 ~= nil and string.find(r185_1, p185_1, 1, true) then
      return true
    end
    if p185_2 == true then
      return checkParentCmdline(p185_0, { { "", p185_1 } }, r185_0)
    end
    return false
  end
  return false
end

function parseNetworkVolumeEvent(p186_0)
  if not p186_0.matched then
    return
  end
  local r186_0 = {}
  local r186_1 = {}
  local r186_2 = {}
  local r186_3, r186_4 = nil, nil
  r186_1 = split(p186_0.utf8p1, ";", r186_1)
  r186_2 = split(p186_0.utf8p2, ";", r186_2)
  for r186_5, r186_6 in pairs(r186_2) do
    table.insert(r186_1, r186_6)
  end
  for r186_7, r186_8 in ipairs(r186_1) do
    if r186_8 ~= nil then
      local r186_9, r186_10, r186_11, r186_12 = string.find(r186_8, "(%w+)%s*=%s*(.+)", 0)
      r186_4 = r186_12
      r186_3 = r186_11
      r186_7 = r186_10
      r186_7 = r186_9
      if r186_3 ~= nil and r186_4 ~= nil then
        r186_0[r186_3] = r186_4
      end
    end
  end
  return r186_0
end

function addOverallNetworkVolume()
  local r187_0 = bm.GetOverallTrafficVolumes()
  local r187_1 = {}
  if r187_0 and #r187_0 > 0 then
    r187_1 = safeJsonSerialize(r187_0)
    bm.add_related_string("BmNetOverallvolumeLen", "" .. #r187_1, bm.RelatedStringBMReport)
    bm.add_related_string("BmNetOverallvolume", r187_1, bm.RelatedStringBMReport)
  end
  return r187_1
end

function reportPcallEx()
  local r188_0 = "LuaError"
  local r188_1 = GetRollingQueueKeys(r188_0)
  if r188_1 ~= nil and type(r188_1) == "table" then
    for r188_2, r188_3 in ipairs(r188_1) do
      bm.add_related_string(r188_0, r188_3, bm.RelatedStringBMReport)
    end
  end
end

function reportLuaErrors(p189_0)
  if GetRollingQueueKeys("LuaError") then
    bm.trigger_sig("BMSigLuaErrors", p189_0)
  end
end

function reportRdTrace()
  local r190_0 = "RdTrace"
  local r190_1 = GetRollingQueueKeys(r190_0)
  if r190_1 ~= nil and type(r190_1) == "table" then
    for r190_2, r190_3 in ipairs(r190_1) do
      bm.add_related_string(r190_0, r190_3, bm.RelatedStringBMReport)
    end
  end
end

function isSensitiveFileForLinux(p191_0)
  local r191_0 = {
    prefix = {
      "/etc/shadow", "/etc/passwd", "/etc/sudoers", "/etc/system.d/", "/etc/rc", "/etc/init.d/",
      "/etc/rc.d/init.d/", "/etc/init/", "/etc/hosts", "/etc/resolv.conf", "/etc/profile",
      "/etc/crontab", "/etc/bash.bashrc", "/etc/profile.d/", "/etc/cron", "/etc/iptables/",
      "/etc/sysconfig/iptables", "/etc/audit/audit.rules", "/opt/microsoft/mdatp/conf/mdatp.rules",
      "/opt/microsoft/mdatp/conf/mdatp.conf", "/etc/modules", "/etc/modprobe.d/",
      "/etc/default/grub", "/etc/apt/sources.list", "/etc/gshadow", "/etc/group"
    },
    substr = {
      "/.aws/credentials", "/.aws/config", "/.docker/config.json", "private-keys-v1.d",
      "/secring.gpg"
    },
    regex = {
      "^/home/(%w+)/%.ssh/", "^/home/(%w+)/%.bash_profile$", "^/home/(%w+)/%.bash_login$",
      "^/home/(%w+)/%.bash_history$", "^/home/(%w+)/%.profile$", "^/home/(%w+)/%.bashrc$",
      "^/home/(%w+)/%.tcshrc$", "^/home/(%w+)/%.cshrc$", "^/home/(%w+)/%.kshrc$",
      "^/home/(%w+)/%.zshrc$", "^/home/(%w+)/%.shrc$"
    }
  }
  if p191_0 ~= nil and p191_0 ~= "" then
    for r191_1, r191_2 in ipairs(r191_0.prefix) do
      if string.find(p191_0, r191_2, 1, true) == 1 then
        return true
      end
    end
    for r191_3, r191_4 in ipairs(r191_0.substr) do
      if string.find(p191_0, r191_4, 1, true) then
        return true
      end
    end
    for r191_5, r191_6 in ipairs(r191_0.regex) do
      if string.find(p191_0, r191_6) then
        return true
      end
    end
    return false
  end
  return false
end

function extractDllForRegproc(p192_0)
  if p192_0 == nil then
    return
  end
  if not p192_0 then
    return
  end
  local r192_0 = string.lower(p192_0)
  p192_0 = r192_0
  r192_0 = string
  r192_0 = r192_0.find
  r192_0 = r192_0(p192_0, '^%s*"')
  if r192_0 then
    local r192_1 = string.gsub(p192_0, '^%s*"[^"]*regsvr32[%.ex]*"%s', "")
    p192_0 = r192_1
    r192_1 = string
    r192_1 = r192_1.gsub
    r192_1 = r192_1(p192_0, '^%s*"[^"]*rundll32[%.ex]*"%s', "")
    p192_0 = r192_1
  else
    local r192_2 = string.gsub(p192_0, "^%s*[%S]*regsvr32[%.ex]*%s", "")
    p192_0 = r192_2
    r192_2 = string
    r192_2 = r192_2.gsub
    r192_2 = r192_2(p192_0, "^%s*[%S]*rundll32[%.ex]*%s", "")
    p192_0 = r192_2
  end
  local r192_3 = string.gsub(p192_0, "[/-]%l+%s", "")
  p192_0 = r192_3
  r192_3 = string
  r192_3 = r192_3.gsub
  r192_3 = r192_3(p192_0, "[/-]i:[%S]+", "")
  p192_0 = r192_3
  r192_3 = string
  r192_3 = r192_3.find
  r192_3 = r192_3(p192_0, '^%s*"')
  local r192_4
  if r192_3 then
    local r192_5, r192_6, r192_7 = string.find(p192_0, '^%s*"([^",]+)"')
    r192_4 = r192_7
    _ = r192_6
    _ = r192_5
  else
    local r192_8, r192_9, r192_10 = string.find(p192_0, "^%s*([^%s,]+)")
    r192_4 = r192_10
    _ = r192_9
    _ = r192_8
  end
  if r192_4 and string.find(r192_4, "%.+$") then
    r192_4 = string.gsub(r192_4, "%.+$", "")
  end
  if r192_4 then
    local r192_11 = string.gsub(r192_4, "/", "\\")
    local r192_12 = false
    local r192_13 = StringStartsWith(r192_11, "\\\\")
    if r192_13 or r192_12 then
      r192_11 = "\\" .. string.gsub(r192_11, "\\+", "\\")
    else
      r192_11 = string.gsub(r192_11, "\\+", "\\")
    end
    r192_13 = string
    r192_13 = r192_13.gsub
    r192_13 = r192_13(r192_11, "^\\\\%.\\", "")
    r192_11 = r192_13
    r192_13 = string
    r192_13 = r192_13.gsub
    r192_13 = r192_13(r192_11, "\\%.\\", "\\")
    r192_11 = r192_13
    r192_13 = string
    r192_13 = r192_13.gsub
    r192_13 = r192_13(r192_11, "^\\\\%?\\", "")
    r192_11 = r192_13
    r192_13 = string
    r192_13 = r192_13.gsub
    local r192_14 = r192_11
    r192_13 = r192_13(r192_14, "^\\\\localhost\\c%$\\", "c:\\")
    r192_11 = r192_13
    r192_13 = string
    r192_13 = r192_13.gsub
    r192_14 = r192_11
    r192_13 = r192_13(r192_14, "^\\\\127%.0%.0%.1\\c%$\\", "c:\\")
    r192_4 = r192_13
  end
  return r192_4
end

function reportGenericRansomwareRQ(p193_0)
  if p193_0 ~= nil and p193_0 ~= "" then
    local r193_0, r193_1, r193_2 = "dummy_image_path", "dummy_proc_info", ""
    local r193_3 = GetRollingQueueAsHashTable(p193_0)
    if r193_3 == nil then
      return mp.CLEAN
    end
    if r193_3.cur_image_path ~= nil then
      r193_0 = r193_3.cur_image_path
    end
    if r193_3.proc_info ~= nil then
      r193_1 = r193_3.proc_info
    end
    if r193_3.appended_ext ~= nil then
      r193_2 = r193_3.appended_ext
    end
    if r193_0 ~= "" and r193_1 ~= "" then
      local r193_4 = bm.get_current_process_startup_info()
      r193_4 = r193_4 == nil and "-2" or r193_4.ppid
      bm.add_related_file(r193_0)
      bm.add_related_string("debug_proc_info", "old <" .. r193_1 .. "> new <" .. r193_4 .. ">",
        bm.RelatedStringBMReport)
      bm.add_related_string("ransom_extension", r193_2, bm.RelatedStringBMReport)
      local r193_5 = StringSplit(r193_3.renamed_file_path, ",")
      if r193_5 ~= nil or #r193_5 ~= 0 then
        for r193_6 = 1, #r193_5 do
          bm.add_related_file(r193_5[r193_6])
        end
      end
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end

function isCurrentProcessFriendly()
  local r194_0 = bm.get_current_process_startup_info()
  return MpCommon.IsFriendlyProcess(r194_0.ppid)
end

function CheckIfProcessTreePartOfTaintExecution(p195_0, p195_1, p195_2)
  if p195_1 == 0 then
    return false
  end
  local r195_0 = p195_1
  r195_0 = (p195_1 == nil or p195_1 < 0 or p195_1 > 5) and 5 or r195_0
  local r195_1 = p195_0
  if p195_0 == nil or p195_0 == "" then
    local r195_2 = bm.get_current_process_startup_info()
    if r195_2 == nil or r195_2.ppid == nil or r195_2.ppid == "" then
      return false
    end
    r195_1 = r195_2.ppid
  end
  local r195_3 = "queue_pid_taintfactory_a"
  if p195_2 and IsKeyInRollingQueue(r195_3, r195_1, true) then
    return true
  end
  local r195_4 = mp.GetParentProcInfo(r195_1)
  if r195_4 == nil or r195_4.ppid == nil or r195_4.image_path == nil then
    return
  end
  if IsKeyInRollingQueue(r195_3, r195_1, true) then
    return true
  end
  return CheckIfProcessTreePartOfTaintExecution(r195_4.ppid, r195_0 - 1)
end

function TerminateParentProcessForLinux(p196_0, p196_1)
  if p196_1 == 0 then
    return
  end
  local r196_0 = p196_1
  r196_0 = (p196_1 == nil or p196_1 < 0 or p196_1 > 5) and 5 or r196_0
  local r196_1 = p196_0
  if p196_0 == nil or p196_0 == "" then
    local r196_2 = bm.get_current_process_startup_info()
    if r196_2 == nil or r196_2.ppid == nil or r196_2.ppid == "" then
      return
    end
    r196_1 = r196_2.ppid
  end
  local r196_3 = {
    prefix = {
      "/var/tmp/", "/var/mail/", "/var/spool/mail/", "/var/lock/", "/dev/shm", "/home/",
      "/usr/bin/find", "/usr/bin/xargs"
    },
    substr = {
      "/python", "/perl", "/ruby", "/bash", "/dash", "/zsh", "/sh", "/ksh", "/ksh93", "/tcsh"
    }
  }

  local function r196_4(p197_0, p197_1, p197_2)
    for r197_0, r197_1 in ipairs(p197_2.prefix) do
      if string.find(p197_1, r197_1, 1, true) == 1 then
        return true
      end
    end
    for r197_2, r197_3 in ipairs(p197_2.substr) do
      if string.find(p197_1, r197_3, 1, true) then
        return true
      end
    end
    if isTainted(p197_1, "remote_file_created_taint") then
      return true
    end
    if versioning.GetCloudBlockLevel() >= 4 then
      local r197_4 = string.match(p197_0, "pid:(%w+),ProcessStart:(%w+)")
      if r197_4 ~= nil
        and tonumber(r197_4) > 6
        and string.find(p197_1, "/usr/lib/systemd/systemd", 1, true) ~= 1 then
        return true
      end
    end
    return false
  end

  local r196_5 = mp.GetParentProcInfo(r196_1)
  if r196_5 ~= nil and r196_5.ppid ~= nil and r196_5.image_path ~= nil then
    if r196_4(r196_5.ppid, r196_5.image_path, r196_3) then
      bm.add_threat_process(r196_5.ppid)
    end
    TerminateParentProcessForLinux(r196_5.ppid, r196_0 - 1)
  end
end

function RemediateProcessTreeForLinux(p198_0, p198_1)
  local r198_0 = p198_1
  r198_0 = (p198_1 == 0 or p198_1 == nil or p198_1 < 0 or p198_1 > 5) and 5 or r198_0
  local r198_1 = p198_0
  if p198_0 == nil or p198_0 == "" then
    local r198_2 = bm.get_current_process_startup_info()
    if r198_2 == nil or r198_2.ppid == nil or r198_2.ppid == "" then
      return
    end
    r198_1 = r198_2.ppid
  end
  TerminateParentProcessForLinux(r198_1, r198_0)
  local r198_3, r198_4 = bm.get_process_relationships(r198_1)
  for r198_5, r198_6 in ipairs(r198_4) do
    if r198_6 ~= nil and r198_6.ppid ~= nil then
      bm.add_threat_process(r198_6.ppid)
    end
  end
end

function IsExtensionDatePattern(p199_0)
  local r199_0 = {
    "^(%.)(%d+)/(%d+)/(%d+)$", "^(%.)(%d+)-(%d+)-(%d+)$", "^(%.)(%d+):(%d+):(%d+)$",
    "^(%.)(%d%d%d%d)(%d%d)(%d%d)$", "^(%-)(%d%d%d%d)(%d%d)(%d%d)$"
  }
  for r199_1, r199_2 in pairs(r199_0) do
    local r199_3, r199_4, r199_5, r199_6 = string.match(p199_0, r199_2)
    if r199_3 and r199_4 and r199_5 and r199_6 and r0_39(r199_4, r199_5, r199_6) then
      return true
    end
  end
  return false
end

function ValidateUniqueRQThreshold(p200_0, p200_1, p200_2, p200_3, p200_4, p200_5)
  local r200_0 = 0
  local r200_1, r200_2 = pcall(MpCommon.RollingQueueCreate, p200_0, p200_1, p200_2, 1)
  local r200_3 = r200_2
  if r200_1 then
    local r200_4, r200_5 = pcall(MpCommon.RollingQueueAppend, p200_0, p200_3, p200_4, p200_2)
    r200_3 = r200_5
    if r200_4 then
      local r200_6, r200_7 = pcall(MpCommon.RollingQueueCount, p200_0)
      r200_3 = r200_7
      local r200_8 = r200_6
      if r200_8 then
        if p200_5 <= r200_3 then
          return true
        end
        return false
      end
      return false
    end
    return false
  end
  return false
end

function ValidateUniqueRQThresholdForProcess(p201_0, p201_1, p201_2, p201_3, p201_4, p201_5)
  local r201_0 = tostring(#p201_3) .. ":" .. p201_3 .. ":"
  local r201_1 = "^" .. string.gsub(r201_0, "([^%w])", "\\%1")
  local r201_2, r201_3 = pcall(MpCommon.RollingQueueCreate, p201_0, p201_1, p201_2, 1)
  if r201_2 then
    local r201_4, r201_5 = pcall(MpCommon.RollingQueueAppend, p201_0, r201_0 .. p201_4, "", p201_2)
    r201_3 = r201_5
    if r201_4 then
      local r201_6, r201_7 = pcall(MpCommon.RollingQueueQueryMultiKeyRegex, p201_0, r201_1)
      r201_3 = r201_7
      r201_2 = r201_6
      if r201_2 then
        r201_6 = r201_3
        if type(r201_6) == "table" then
          return #r201_6 >= p201_5
        end
        return false, "Rolling queue query returned no history"
      end
      return false, r201_3
    end
    return false, r201_3
  end
  return false, r201_3
end

function getGpoDataStorePath(p202_0, p202_1, p202_2)
  if p202_0 ~= nil and p202_1 ~= nil then
    local r202_0 = nil
    if p202_2 == nil then
      r202_0 = "HKLM\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Group Policy\\DataStore\\Machine"
    else
      r202_0 = "HKLM\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Group Policy\\DataStore\\"
        .. p202_2
    end
    local r202_1 = sysio.RegOpenKey(r202_0)
    if r202_1 == nil then
      return nil
    end
    local r202_2, r202_3 = nil, nil
    for r202_4, r202_5 in ipairs(sysio.RegEnumKeys(r202_1)) do
      local r202_6 = r202_0
      r202_2 = r202_6 .. "\\" .. r202_5
      r202_6 = sysio
      local r202_7 = r202_6.RegOpenKey(r202_2)
      if r202_7 and p202_0 == sysio.GetRegValueAsString(r202_7, "DomainName") then
        r202_3 = r202_7
        break
      end
      r202_3 = nil
    end
    if r202_3 == nil then
      return nil
    end
    local r202_8, r202_9, r202_10 = ipairs(sysio.RegEnumKeys(r202_3))
    local r202_11 = nil
    for r202_12, r202_13 in r202_8, r202_9, r202_10 do
      local r202_14, r202_15 = sysio.RegOpenKey, r202_2
      r202_15 = r202_15 .. "\\" .. r202_13
      local r202_16 = r202_14(r202_15)
      r202_14 = sysio.GetRegValueAsString(r202_16, "GPOName")
      r202_15 = r202_14
      r202_14 = r202_15.lower
      if p202_1 == r202_14(r202_15) then
        r202_11 = sysio.GetRegValueAsString(r202_16, "FileSysPath")
        break
      end
    end
    return r202_11
  end
  return nil
end

function parseGpoSysvolPath(p203_0)
  if p203_0 == nil then
    return nil
  end
  local r203_0, r203_1, r203_2 = p203_0:lower():match("\\\\(.+)\\sysvol\\(.+)\\policies\\({[0-9a-f\\-]+})\\.+")
  if r203_0 == r203_1 then
    return r203_0, r203_2
  end
  return nil
end

function isIEXfound(p204_0)
  if type(p204_0) == "string" then
    local r204_0 = false
    local r204_1 = p204_0:lower()
    p204_0 = r204_1
    r204_1 = {
      "[\\s;\\|\\=\\(>\\x22\\x27\\)]iex[\\s\\(\\x22\\x27]", "[|]iex[\\x22\\x27\\s]*$",
      "[|][^a-z]{0,4}i[^a-z]{0,4}e[^a-z]{0,4}x[^a-z]{0,4}$", "invoke-expression.*",
      "[.\\x22\\x27>]invoke[\\x22\\x27<(]", "^iex\\s+",
      "[char][int][decimal]::round(73.2)+[char][int][decimal]::round(68.9)+[char][int][decimal]::round(88)",
      "\\$shellid\\[\\d+\\]\\+\\$shellid\\[\\d+\\]\\+'x'",
      "[\\x22\\x27]i[\\x22\\x27]*\\+[\\x22\\x27]*e[\\x22\\x27]*\\+[\\x22\\x27]*x",
      "\\s*(iex|invoke-expression)"
    }
    for r204_2, r204_3 in ipairs(r204_1) do
      local r204_4, r204_5 = MpCommon.StringRegExpSearch(r204_3, p204_0)
      r204_2 = r204_5
      if r204_4 then
        return true
      end
    end
    return false
  end
  return false
end

function IsSenseRelatedProc()
  local r205_0 = {
    ["mssense.exe"] = true, ["senseir.exe"] = true, ["sensecm.exe"] = true, ["sensendr.exe"] = true,
    ["sensece.exe"] = true, ["mdecontaintoolv2.exe"] = true, ["openhandlecollector.exe"] = true,
    ["sensetvm.exe"] = true, ["senseap.exe"] = true
  }
  local r205_1 = string.lower(bm.get_imagepath())
  if r205_1 ~= nil
    and (string.find(r205_1, "\\program files\\windows defender advanced threat protection\\", 1,
      true)
      or string.find(r205_1,
        "\\programdata\\microsoft\\windows defender advanced threat protection\\", 1, true))
    and r205_0[string.match(r205_1, "\\([^\\]+)$")] then
    return true
  end
  local r205_2 = bm.get_current_process_startup_info()
  local r205_3 = mp.GetParentProcInfo(r205_2.ppid)
  if r205_3 ~= nil then
    local r205_4 = string.lower(r205_3.image_path)
    local r205_5 = string.find(r205_4,
      "\\program files\\windows defender advanced threat protection\\", 1, true)
    if (r205_5
      or string.find(r205_4,
        "\\programdata\\microsoft\\windows defender advanced threat protection\\", 1, true))
      and r205_0[string.match(r205_4, "\\([^\\]+)$")] then
      return true
    end
  end
  return false
end

function IsInThirdPartySecurityPath()
  local r206_0 = MpCommon.PathToWin32Path(bm.get_imagepath())
  if r206_0 then
    r206_0 = string.lower(r206_0)
    if not string.find(r206_0, "^c:\\program files\\")
      and not string.find(r206_0, "^c:\\program files %(x86%)\\")
      and not string.find(r206_0, "^c:\\programdata\\") then
      return false
    end
    local r206_1 = {
      ["2345soft"] = true, ["360"] = true, ["360safe"] = true, acronis = true,
      ["advanced monitoring agent"] = true, ahnlab = true, alibabaprotect = true,
      ["avast software"] = true, avg = true, avira = true, bitdefender = true, cato = true,
      ["cato networks"] = true, checkpoint = true, cisco = true, citrix = true, clamav = true,
      clamwin = true, comodo = true, confer = true, crowdstrike = true, cybercns = true,
      ["cybereason activeprobe"] = true, cylance = true, elastic = true, eset = true,
      ["f-secure"] = true, fortinet = true, halcyon = true, huorong = true, intermedia = true,
      ["kaspersky lab"] = true, ["keeper security"] = true, lavasoft = true, malwarebytes = true,
      mcafee = true, ["n-able"] = true, ["n-able technologies"] = true, norton = true,
      ["norton security"] = true, ["panda security"] = true, pcpitstop = true, picus = true,
      qax = true, rapid7 = true, reason = true, reasonlabs = true, rocketagent = true, seewo = true,
      sentinel = true, sentinelone = true, ["snow software"] = true, sophos = true, symantec = true,
      ["symantec.cloud"] = true, ["symantec endpoint protection cloud"] = true, tanium = true,
      tenable = true, threatsonar = true, titanagent = true, ["trend micro"] = true,
      typequick = true, vipre = true, ["vipre business agent"] = true, webroot = true, wrdata = true
    }
    local r206_2 = r206_0:match("^c:\\.-\\([^\\]+)\\")
    if r206_2 and r206_1[r206_2] then
      return true
    end
    return false
  end
  return false
end

function IsExcludedForXplatHeuristicTrigger(p207_0, p207_1)
  if p207_0 ~= nil and not (#p207_0 < 0) and p207_1 ~= nil and not (#p207_1 < 0) then
    local r207_0 = {
      { ".svn-base", "/.svn/pristine/", 1, 0 }, { ".php", "/twig_cache/", 1, 0 },
      { ".php", "/twig/", 1, 0 }, { ".php", "/wp-content/cache.bak/", 1, 0 },
      { ".php", "/wp-content/cache/", 1, 0 }, { ".php", "/smarty/templates_c", -1, 1 },
      { ".php", "/tmp/templates_c", -1, 1 }, { ".php", "/core/cache/catalog.config/", 1, 0 },
      { ".php", "cache/phpstan/", -1, 6 }, { ".php", "/storage/framework/views", 1, 0 },
      { ".php", "/cache/t_compile", 1, 0 }, { ".php", "/aec/app/cache", 1, 0 },
      { ".php", "/compiled_templates", 1, 0 }, { ".php", "/administrator/cache/", 1, 0 },
      { ".php", "/public_html/templates_c", 1, 0 }, { ".file", "/share/flatpak/repo/", 1, 0 },
      { ".file", "/flatpak/repo/tmp/flatpak-cache-", 1, 0 }, { ".py", "/python_stubs/", 1, 0 },
      { ".cch", "/blockcache", -1, 2 }, { ".vehicle", "/core/packages/", 1, 0 },
      { ".resolver", "/core/packages/", 1, 0 }, { "", "/diff/usr/lib/.build-id/", -1, 6 },
      { "", "/.metadata/.plugins/org.eclipse.core.resources/.history", -1, 6 },
      { "", "/library/developer/xcode/deriveddata/", 1, 0 },
      { "", "node_modules/esbuild/bin/esbuild", 1, 0 },
      { "", "esbuild/darwin-arm64/bin/esbuild", 1, 0 }, { "", "/smarty", -1, 0 },
      { "", "/smarty/", 1, 0 }, { "", "/smarty_site_cache/", 1, 0 },
      { "", "/.codeium/windsurf/code_tracker/active/", 1, 0 },
      { "", "/.codeium/code_tracker/active/", 1, 0 }, { "", "/node_modules/.bin/store/", 1, 0 },
      { "", "/kaspersky/klnagent/", 1, 0 }, { "", "/kaspersky lab/klnagent/", 1, 0 },
      { "", "/.cache/mozilla/", 1, 0 }, { "", "/bmc/bladelogic/", 1, 0 },
      { "", "/bitrix/managed_cache/", 1, 0 }, { "", "dropbox/.dropbox.cache/old_files", 1, 0 },
      { "", "/.git/lfs/", 1, 0 }, { "", "/lfs/objects/", 1, 0 }, { "", "/.git/modules/", 1, 0 },
      { "", "/.cache/", 1, 0 }, { "", "/cache/", 1, 0 }, { "", "/hashes/objects", 1, 0 },
      { "", "/flatpak/repo/", 1, 0 }, { "", "qualet", 1, 0 }, { "", "azure", 1, 0 },
      { "", "-jenkins-agent/workspace/", 1, 0 }, { "", "/build/intermediates.noindex/", 1, 0 }
    }
    local r207_1, r207_2, r207_3, r207_4 = nil, nil, nil, nil
    for r207_5, r207_6 in ipairs(r207_0) do
      if #r207_6 == 4 then
        local r207_7 = r207_6[1]
        local r207_8 = r207_6[2]
        local r207_9 = r207_6[3]
        local r207_10 = r207_6[4]
        if r207_7 ~= nil
          and r207_8 ~= nil
          and r207_9 ~= nil
          and r207_10 ~= nil
          and (r207_7 == "" or string.find(p207_1, r207_7, -1 * #r207_7, true))
          and (r207_9 == -1 and string.find(p207_0, r207_8, r207_9 * (#r207_8 + r207_10), true)
            or r207_9 == 1 and string.find(p207_0, r207_8, r207_9 + r207_10, true)) then
          return true
        end
      end
    end
    return false
  end
  return false
end

function isnull(p208_0)
  local r208_0 = type(p208_0)
  if r208_0 == "string" and p208_0 == "" then
    return true
  end
  if r208_0 == "table" and not next(p208_0) then
    return true
  end
  if r208_0 == "nil" then
    return true
  end
  return false
end

function IsSuspPSModule(p209_0)
  if p209_0 ~= nil and type(p209_0) == "string" then
    local r209_0 = {
      "powersploit", "powertools", "powershellempire", "empireproject//empire", "nishang",
      "offensive-powershell", "powercat", "psattackbuildtool", "exploit-jmxconsole",
      "invoke-psuacme", "invoke-reflectivepeinjection", "invoke-voicetroll", "invoke-paranoia",
      "invoke-processhunterthreaded", "invoke-kerberoast", "invoke-stealthuserhunter",
      "invoke-postexfil", "invoke-poshrathttp", "invoke-passwordsprayowa", "invoke-massmimikatz",
      "invoke-dllinjection", "invoke-shellcodemsil", "invoke-processhunter", "invoke-whitneykatz",
      "invoke-wmiobfuscatedpscommand", "invoke-credentialinjection", "invoke-netripper",
      "invoke-lswmimplant", "invoke-scomdecrypt", "invoke-usernameharvestowa", "invoke-backdoorlnk",
      "invoke-bloodhound", "invoke-thunderstruck", "invoke-poshrathttps", "invoke-adsbackdoor",
      "invoke-credentialsphish", "invoke-powershelltcp", "invoke-sharedfinder", "invoke-mimikatz",
      "invoke-callbackiex", "invoke-mimikatzwdigestdowngrade", "invoke-jsratrundll",
      "invoke-ninjacopy", "invoke-smbscanner", "invoke-findpathhijack", "invoke-dcsync",
      "invoke-networkrelay", "invoke-mapdomaintrusts", "invoke-mapdomaintrustsldap",
      "invoke-servicedisable", "invoke-filefinderthreaded", "invoke-userprocesshunter",
      "invoke-serviceenable", "invoke-portscan", "invoke-powershelltcponeline",
      "invoke-checklocaladminaccess", "invoke-callbackloop", "invoke-wscripttrigger",
      "invoke-wscriptelevate", "invoke-powerdump", "invoke-computerfieldsearch", "invoke-gofetch",
      "invoke-searchfiles", "invoke-filetransferwmimplant", "invoke-wcmdump",
      "invoke-enumsecuritytools", "invoke-jsratregsvr", "invoke-bruteforce", "invoke-empire",
      "invoke-processpunisher", "invoke-wmimplant", "invoke-loadpe", "invoke-shellcode",
      "invoke-reversednslookup", "invoke-psinject", "invoke-finddllhijack", "invoke-amsibypass",
      "invoke-arpscan", "invoke-domainharvestowa", "invoke-userhunter", "invoke-passwordsprayews",
      "invoke-wscriptbypassuac", "invoke-enumeratelocaladmin", "invoke-usereventhunter",
      "invoke-servicestop", "invoke-powershelludp", "invoke-findlocaladminaccessthreaded",
      "invoke-reverttoself", "invoke-powershelludponeline", "invoke-memoryloadlibrary",
      "invoke-findlocaladminaccess", "invoke-memoryfreelibrary", "invoke-servicecmd",
      "invoke-findallusertrustgroups", "invoke-enumeratelocaltrustgroups", "invoke-serviceuseradd",
      "invoke-inveigh", "invoke-sendmail", "invoke-powershellicmp", "invoke-packetknock",
      "invoke-psgcatagent", "invoke-filedownloader", "invoke-tokenmanipulation", "invoke-userview",
      "invoke-phant0m", "invoke-impersonateuser", "invoke-createremotethread", "invoke-filesearch",
      "invoke-winenum", "invoke-dnsloop", "invoke-searchgal", "invoke-enumeratelocaladmins",
      "invoke-enumeratelocaltrustgroupsthreaded", "invoke-netviewthreaded", "invoke-inveighrelay",
      "invoke-checkwrite", "invoke-threadedfunction", "invoke-hostenum",
      "invoke-findallgrouptrustusers", "invoke-servicestart", "invoke-bypassuac",
      "invoke-aclscanner", "invoke-patchdll", "invoke-mailsearch", "invoke-userhunterthreaded",
      "invoke-sharefinderthreaded", "invoke-userfieldsearch", "invoke-mapdomaintrust",
      "invoke-enumeratelocaladminsthreaded", "invoke-findusertrustgroups", "invoke-sharefinder",
      "invoke-portbind", "invoke-psexeccmd", "invoke-allchecks", "invoke-powershellwmi",
      "invoke-psgcat", "invoke-findgrouptrustusers", "invoke-downgradeaccount", "invoke-eventhunter",
      "invoke-userhunter", "invoke-processhunter", "invoke-sharefinder", "invoke-mapdomaintrust",
      "invoke-enumeratelocaladmin", "invoke-checklocaladminaccess", "invoke-threadedfunction",
      "invoke-zerologon​", "invoke-rubeus", "invoke-cleverspray", "new-powercat", "do-exfiltration",
      "inject-portableexecutable", "show-targetscreen", "new-honeyhash", "inject-bypassstuff",
      "remove-poshrat", "inject-netripper", "get-vulnautorun", "add-exfiltration",
      "show-wmimplantmainmenu", "get-processlistingwmimplant", "get-filecontentswmimplant",
      "start-powercat", "find-filewmimplant", "find-pathhijack", "get-lsasecret", "get-foxdump",
      "connect-powercat", "set-masterbootrecord", "http-backdoor", "inject-remoteshellcode",
      "configure-victim", "execute-dnstxt-code", "find-dllhijack", "snifferspoofer", "gupt-backdoor",
      "exploit-jboss", "write-hijackdll", "set-samaccountpasswordhash", "dns_txt_pwnage",
      "inject-localshellcode", "add-scrnsavebackdoor", "get-keepassdatabasekey", "get-passhashes",
      "add-regbackdoor", "get-modifiablefile", "get-psadforestkrbtgtinfo", "get-vulnschtask",
      "parse-ilhosts", "write-bytestomemory", "smbrelayexecute", "copy-arrayofmemaddresses",
      "find-fruit", "create-remotethread", "get-uniquetokens", "write-cmdservicebinary",
      "decrypthashes", "select-emailitem", "get-remoteprocaddress", "set-desktopacltoalloweveryone",
      "get-memoryprocaddress", "remove-persistence", "start-agentjob", "get-unattendedinstallfiles",
      "get-topport", "get-iecookies", "disable-securitysettings", "elevateprivs", "get-pebasicinfo",
      "portscan-alive", "reset-securitysettings", "get-entropy", "dumphashes", "write-serviceexe",
      "get-lostlimit", "get-regautologon", "unregister-processmoduletrace", "enable-duplicatetoken",
      "copy-clonedfile", "new-dllexportfunction", "discover-psmsexchangeservers",
      "find-psserviceaccounts", "get-chromedump", "get-tokeninformation", "get-ildisassembly",
      "get-psadforestinfo", "get-keystrokes", "get-procaddress", "get-gppinnerfields",
      "smbrelayresponse", "get-pearchitecture", "get-processmemoryinfo", "parse-ports",
      "get-usertgtevents", "write-portscanout", "set-macattribute", "create-multiplesessions",
      "smbntlmchallenge", "write-useraddmsi", "out-encryptedscript", "get-wlan-keys",
      "get-systemdnsserver", "get-primarytoken", "export-powerviewcsv", "injecturl2download",
      "get-imagentheaders", "download-execute-ps", "remove-ports", "copy-sections",
      "decryptsinglehash", "smbrelaychallenge", "restore-serviceexe", "set-killdate",
      "get-vaultelementvalue", "update-memoryprotectionflags", "set-desktopacls",
      "getwsusconfiguration", "get-methodaddress", "get-hbootkey", "get-unattendedinstallfile",
      "start-negotiate", "get-ntsysteminformation", "parse-hosts", "get-virtualprotectvalue",
      "find-processpes", "free-alltokens", "get-ffxandchromecookies", "import-dllinremoteprocess",
      "update-memoryaddresses", "create-processwithtoken", "portscan-port",
      "get-assemblyimplementedmethods", "write-useraddservicebinary", "get-userhashes",
      "powerpreter", "find-interestingfile", "find-4648logons", "get-pedetailedinfo",
      "decrypt-ciphertext", "discover-psinterestingservices", "write-serviceexecmd",
      "enum-alltokens", "get-serviceunquoted", "emit-callthreadstub", "get-serviceexeperms",
      "find-4624logons", "process-tasking", "find-avsignature", "set-criticalprocess",
      "get-vaultcredential", "smbntlmresponse", "get-shuffledarray", "parse-ipports",
      "find-localadminaccess", "ntlmchallengebase64", "download_execute", "process-packet",
      "get-killdate", "get-decryptedcpassword", "register-processmoduletrace",
      "discover-psmssqlservers", "load-libraryfrommemory", "run-exeonremote", "new-inmemorymodule",
      "sid_to_key", "get-passhints", "get-exploitablesystem", "get-netforestdomain",
      "get-netdomaincontroller", "get-netuser", "add-netuser", "add-netgroupuser", "get-netcomputer",
      "get-netou", "get-netfileserver", "get-netsession", "get-netrdpsession", "get-netprocess",
      "get-userevent", "get-userproperty", "get-computerproperty", "find-interestingfile",
      "find-userfield", "find-computerfield", "find-localadminaccess", "get-netdomaintrust",
      "get-netforesttrust", "find-foreignuser", "find-foreigngroup", "get-exploitablesystem",
      "invoke-totalexec"
    }
    if contains(p209_0, r209_0) then
      return true
    end
    return false
  end
  return false
end

function IsExchangeServer()
  if versioning.IsServer() then
    local r210_0 = "Microsoft.Exchange.Store.Service.exe"
    local r210_1 = GetRollingQueueKeyValue("ExchgVersion", r210_0)
    if r210_1 == nil then
      local r210_2, r210_3 = "ExchgVersion", 604800
      local r210_4 = sysio.RegOpenKey
      r210_4 = r210_4("HKLM\\Software\\Microsoft\\ExchangeServer\\V15\\Setup")
        or sysio.RegOpenKey("HKLM\\Software\\Microsoft\\ExchangeServer\\V14\\Setup")
      if not r210_4 then
        return false
      end
      r210_1 = sysio.GetRegValueAsString(r210_4, "OwaVersion")
      if not r210_1 then
        return false
      end
      AppendToRollingQueue(r210_2, r210_0, r210_1, r210_3)
    end
    return r210_1
  end
  return false
end

function IsSharepointServer()
  if versioning.IsServer() then
    local r211_0 = "WebServerExtensions_WSS"
    local r211_1 = GetRollingQueueKeyValue("SPVersion", r211_0)
    if r211_1 == nil then
      local r211_2, r211_3, r211_4 = "SPVersion", nil, 604800
      local r211_5 = { "14.0", "15.0", "16.0" }
      for r211_6, r211_7 in ipairs(r211_5) do
        local r211_8 = sysio.RegOpenKey("HKLM\\SOFTWARE\\Microsoft\\Shared Tools\\Web Server Extensions\\"
            .. r211_7 .. "\\WSS")
        if r211_8 then
          r211_3 = sysio.RegOpenKey("HKLM\\SOFTWARE\\Microsoft\\Shared Tools\\Web Server Extensions\\"
              .. r211_7)
        end
      end
      if not r211_3 then
        return false
      end
      r211_1 = sysio.GetRegValueAsString(r211_3, "Version")
      if not r211_1 then
        return false
      end
      AppendToRollingQueue(r211_2, r211_0, r211_1, r211_4)
    end
    return r211_1
  end
  return false
end

function IsActiveDirectoryRole()
  if versioning.IsServer() then
    local r212_0 = "AD-Domain-Services"
    local r212_1 = GetRollingQueueKeyValue("ActiveDirRole", r212_0)
    if r212_1 == nil then
      local r212_2 = MpCommon.GetServerRoles()
      if r212_2 ~= nil then
        for r212_3, r212_4 in ipairs(r212_2) do
          if r212_4 == "DirectoryServices-DomainController" then
            local r212_5, r212_6 = "ActiveDirRole", 604800
            local r212_7 = sysio.GetCommandLineFromService("NTDS")
            if r212_7 then
              if string.find(r212_7, "lsass.exe", 1, true) then
                AppendToRollingQueue(r212_5, r212_0, 1, r212_6)
                return true
              end
              return false
            end
            return false
          end
        end
      end
      return false
    end
    return true
  end
  return false
end

function IsADConnectRole()
  if versioning.IsServer() then
    local r213_0 = "Microsoft.Azure.ActiveDirectory.ADSyncManagement.Server"
    local r213_1 = GetRollingQueueKeyValue("ADConnect", r213_0)
    if r213_1 == nil then
      local r213_2, r213_3 = "ADConnect", 86400
      local r213_4 = sysio.GetCommandLineFromService("ADSync")
      if not r213_4 then
        return false
      end
      if not string.find(r213_4, "miiserver.exe", 1, true) then
        return false
      end
      AppendToRollingQueue(r213_2, r213_0, 1, r213_3)
    end
    return true
  end
  return false
end

function IsADConnectCloudSyncRole()
  if versioning.IsServer() then
    local r214_0 = "AADConnectProvisioningAgent"
    local r214_1 = GetRollingQueueKeyValue("ADConnectCloudSync", r214_0)
    if r214_1 == nil then
      local r214_2, r214_3 = "ADConnectCloudSync", 86400
      local r214_4 = sysio.GetCommandLineFromService("AADConnectProvisioningAgent")
      if not r214_4 then
        return false
      end
      if not string.find(r214_4, "AADConnectProvisioningAgent.exe", 1, true) then
        return false
      end
      AppendToRollingQueue(r214_2, r214_0, 1, r214_3)
    end
    return true
  end
  return false
end

function IsADFSRole()
  if versioning.IsServer() then
    local r215_0 = "Microsoft.IdentityServer.ServiceHost"
    local r215_1 = GetRollingQueueKeyValue("ADFSService", r215_0)
    if r215_1 == nil then
      local r215_2, r215_3 = "ADFSService", 86400
      local r215_4 = sysio.GetCommandLineFromService("adfssrv")
      if not r215_4 then
        return false
      end
      if not string.find(r215_4, "Microsoft.IdentityServer.ServiceHost.exe", 1, true) then
        return false
      end
      AppendToRollingQueue(r215_2, r215_0, 1, r215_3)
    end
    return true
  end
  return false
end

function CheckNewThresholdMet(p216_0, p216_1, p216_2)
  local r216_0, r216_1, r216_2 = false, "", -0x8000000000000000
  for r216_3, r216_4 in pairs(p216_2) do
    if r216_3 <= p216_0 and p216_0 - p216_1 < r216_3 and r216_2 < r216_3 then
      r216_0 = true
      r216_1 = r216_4
      r216_2 = r216_3
    end
  end
  return r216_0, r216_1
end

function reportMassReconHistory(p217_0, p217_1, p217_2)
  sms_untrusted_process()
  reportSessionInformation()
  reportTimingData()
  local r217_0 = GetRollingQueue(p217_0)
  bm.add_related_string("MassRecon_" .. p217_1 .. p217_2, safeJsonSerialize(r217_0),
    bm.RelatedStringBMReport)
  for r217_1, r217_2 in ipairs(r217_0) do
    local r217_3 = explode(r217_2.key, "|")
    r217_2.key = {
      parentPPID = r217_3[1], processPPID = r217_3[2], process_image = r217_3[3],
      process_cmd = r217_3[4]
    }
    bm.add_related_file(r217_3[3])
    bm.add_related_process(r217_3[1])
    bm.add_related_process(r217_3[2])
  end
end

function copyBMEvent(p218_0)
  local r218_0 = {}
  local r218_1 = {
    "matched", "timestamp", "ppid", "image_path", "reg_block_src", "reg_block_usermode", "attribute",
    "p1", "p2", "np1", "np2", "wp1", "wp2", "utf8p1", "utf8p2"
  }
  for r218_2, r218_3 in ipairs(r218_1) do
    r218_0[r218_3] = p218_0[r218_3]
  end
  return r218_0
end

function getCurrentProcessInjectors()
  local r219_0, r219_1, r219_2 = pcall(bm.get_process_relationships)
  local r219_3 = {}
  local r219_4 = { count = 0 }
  local r219_5 = { count = 0 }
  if r219_0 and r219_1 then
    for r219_6, r219_7 in ipairs(r219_1) do
      if mp.bitand(r219_7.reason, 2) == 2 then
        local r219_8, r219_9, r219_10 = pcall(bm.get_process_relationships, r219_7.ppid)
        r219_3[r219_7.ppid] = {}
        r219_4[r219_7.ppid] = r219_7
        r219_4.count = r219_4.count + 1
        if r219_8 and r219_10 and #r219_10 ~= 0 then
          for r219_11, r219_12 in ipairs(r219_10) do
            if mp.bitand(r219_12.reason, 2) == 2 then
              table.insert(r219_3[r219_7.ppid], r219_12.ppid)
              if not r219_5[r219_12.ppid] then
                r219_5[r219_12.ppid] = r219_12
                r219_5.count = r219_5.count + 1
              end
            end
          end
        else
          local r219_13 = GetRollingQueueKeyValues("InjectionRelationship", r219_7.ppid)
          if r219_13 then
            for r219_14, r219_15 in ipairs(r219_13) do
              local r219_16, r219_17, r219_18 = string.match(r219_15.value,
                "imagename:%s*(.-)%s*;targetprocessp(%d+:%d+);(injectiontype:%w+);")
              if r219_17 then
                table.insert(r219_3[r219_7.ppid], r219_17)
                if not r219_5[r219_17] then
                  r219_5[r219_17] = { image_name = r219_16, injection_type = r219_18 }
                  r219_5.count = r219_5.count + 1
                end
              end
            end
          end
        end
      end
    end
  end
  return r219_3, r219_4, r219_5
end

function readRegDQwordValue(p220_0)
  local function r220_0(p221_0)
    local r221_0 = ""
    for r221_1 = #p221_0, 1, -2 do
      r221_0 = r221_0 .. string.sub(p221_0, r221_1 - 1, r221_1)
    end
    return r221_0
  end

  local r220_1 = tohex(p220_0)
  r220_1 = r220_0(r220_1)
  while #r220_1 > 1 and r220_1:sub(1, 1) == "0" do
    r220_1 = r220_1:sub(2, -1)
  end
  return r220_1
end

function GetPidFromParentImagePath(p222_0)
  if not p222_0 then
    return
  end
  p222_0 = string.lower(p222_0)
  local r222_0 = bm.get_process_relationships()
  if not r222_0 then
    return
  end
  for r222_1, r222_2 in ipairs(r222_0) do
    if r222_2.ppid
      and r222_2.image_path
      and string.find(string.lower(r222_2.image_path), p222_0, 1, true) then
      return r222_2.ppid
    end
  end
end

function BlockC2Connection(p223_0, p223_1)
  local r223_0 = p223_1 or r0_40()
  if not r223_0 then
    return
  end
  bm.trigger_sig("C2Block", p223_0 and p223_0 or "", r223_0)
end

function TriggerTargetedMemoryScan(p224_0, p224_1)
  local r224_0 = p224_1 or r0_40()
  if not r224_0 then
    return
  end
  local r224_1 = string.format("%s,address:%s,size:0", r224_0, p224_0)
  mp.TriggerScanResource("ems", r224_1)
end

function AddSuspiciousRegion(p225_0, p225_1)
  local r225_0 = p225_1 or r0_40()
  if not r225_0 then
    return
  end
  local r225_1 = string.format("susp_regions:%s", r225_0)
  if not IsKeyInRollingQueue(r225_1, p225_0) then
    AppendToRollingQueue(r225_1, p225_0, nil, nil, 8)
  end
end

function GetSuspiciousAllocsInBmLog(p226_0)
  if mp.SIGATTR_LOG_SZ == 0 then
    return
  end

  local function r226_0(p227_0, p227_1)
    for r227_0 = mp.SIGATTR_LOG_SZ, 1, -1 do
      local r227_1 = p227_1[r227_0]
      if r227_1.attribute == 16435 and not p227_0[r227_1.utf8p2] then
        p227_0[r227_1.utf8p2] = true
      end
      if r227_1.attribute == 16505 then
        local r227_2 = string.match(r227_1.utf8p2, "(%d+);region")
        if not p227_0[r227_2] then
          p227_0[r227_2] = true
        end
      end
      if r227_1.attribute == 16523 and not p227_0[r227_1.utf8p2] then
        p227_0[r227_1.utf8p2] = true
      end
    end
  end

  local r226_1 = {}
  r226_0(r226_1, sigattr_tail)
  r226_0(r226_1, sigattr_head)
  if p226_0 then
    local r226_2 = 0
    for r226_3 in pairs(r226_1) do
      local r226_4, r226_5 = bm.VirtualQuery(r226_3)
      if r226_4 then
        local r226_6 = string.format("s:%x,p:%x,i:%x,t:%x", r226_5.size, r226_5.prot,
          r226_5.alloc_prot, r226_5.state_type)
        r226_2 = r226_2 + 1
        local r226_7 = string.format("a40d39a6_%d", r226_2)
        bm.add_related_string(r226_7, r226_6, bm.RelatedStringBMReport)
      end
    end
    bm.add_related_string("a40d39a6_total", tostring(r226_2), bm.RelatedStringBMReport)
  end
  return r226_1
end

function GetSuspiciousRegions(p228_0)
  local r228_0 = p228_0 or r0_40()
  if not r228_0 then
    return
  end
  local r228_1 = string.format("susp_regions:%s", r228_0)
  local r228_2 = GetRollingQueueKeys(r228_1)
  if not r228_2 then
    return
  end
  return r228_2
end

function TriggerScanBeaconing(p229_0)
  local r229_0 = p229_0 or r0_40()
  if not r229_0 then
    return
  end
  bm.trigger_sig("ScanSuspiciousRegions", r229_0, r229_0)
end

function ProcessCodeInjection(p230_0, p230_1)
  local r230_0 = p230_0.utf8p1
  if r230_0 then
    local r230_1 = p230_0.utf8p2
    if r230_1 then
      local r230_2 = string.match(r230_1, "regionsize:(%d+)")
      if r230_2 then
        local r230_3 = string.match(r230_1, "vmbaseaddress:(%d+)")
        if r230_3 then
          local r230_4 = string.match(r230_1, "injectiontype:(%a+);")
          if r230_4 then
            local r230_5 = p230_1.utf8p2
            if r230_5 then
              local r230_6 = string.match(r230_5, "injectiontype:(%a+);")
              if r230_6 then
                local r230_7, r230_8
                r230_7, r230_8 = string.match(r230_0, "targetprocessppid:(%d+):(%d+)")
                if r230_7 and r230_8 then
                  local r230_9 = bm.get_current_process_startup_info()
                  local r230_10 = r230_9.ppid
                  if r230_10 then
                    local r230_11 = MpCommon.IsFriendlyProcess(r230_10) and "1" or "0"
                    local r230_12 = r0_41()
                    local r230_13 = string.match(r230_0, "imagename:(.+);")
                    if (r230_12 == "RunDll64.exe" or r230_13 == "RunDll64.exe")
                      and (r230_2 == "950" or r230_2 == "995")
                      and r230_6 == "remotethread"
                      and r230_11 == "1" then
                      return false
                    end
                    local r230_14 = string.format("%s:%s:%s:%s:%s:%s", r230_12, r230_13, r230_6,
                      r230_4, r230_2, r230_11)
                    local r230_15 = {
                      ["msedge.exe:msedge.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["Teams.exe:Teams.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["msedgewebview2.exe:msedgewebview2.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["msedge.exe:msedge.exe:queueuserapc:protectvm:16:1"] = true,
                      ["firefox.exe:firefox.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:16:1"] = true,
                      ["Teams.exe:Teams.exe:queueuserapc:protectvm:16:1"] = true,
                      ["AcroRd32.exe:AcroRd32.exe:queueuserapc:protectvm:12:1"] = true,
                      ["svservice.exe:powershell.exe:queueuserapc:allocvmremote:578:1"] = true,
                      ["RdrCEF.exe:RdrCEF.exe:queueuserapc:protectvm:12:1"] = true,
                      ["svservice.exe:svchost.exe:queueuserapc:allocvmremote:578:1"] = true,
                      ["OfficeClickToRun.exe:msoadfsb.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["Acrobat.exe:Acrobat.exe:queueuserapc:protectvm:12:1"] = true,
                      ["msedgewebview2.exe:msedgewebview2.exe:queueuserapc:protectvm:16:1"] = true,
                      ["RdrCEF.exe:RdrCEF.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:736:1"] = true,
                      ["msedge.exe:msedge.exe:queueuserapc:protectvm:800:1"] = true,
                      ["powershell.exe:svservice.exe:queueuserapc:protectvm:578:1"] = true,
                      ["msedge.exe:msedge.exe:queueuserapc:protectvm:1312:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:allocvmremote:4096:0"] = true,
                      ["ai.exe:OfficeClickToRun.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["Teams.exe:Teams.exe:queueuserapc:protectvm:928:1"] = true,
                      ["msedge.exe:core.exe:queueuserapc:allocvmremote:578:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:672:1"] = true,
                      ["AcroCEF.exe:AcroCEF.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["java.exe:jcmd.exe:remotethread:allocvmremote:136:1"] = true,
                      ["svchost.exe:svservice.exe:queueuserapc:protectvm:578:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:12:1"] = true,
                      ["firefox.exe:firefox.exe:queueuserapc:protectvm:16:1"] = true,
                      ["RdrCEF.exe:RdrCEF.exe:queueuserapc:protectvm:912:1"] = true,
                      ["firefox.exe:firefox.exe:queueuserapc:protectvm:12:1"] = true,
                      ["Spotify.exe:Spotify.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["AcroRd32.exe:AcroRd32.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["jabra-direct.exe:jabra-direct.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["AcroCEF.exe:AcroCEF.exe:queueuserapc:protectvm:12:1"] = true,
                      ["msedge.exe:core.exe:queueuserapc:allocvmremote:725:1"] = true,
                      ["firefox.exe:firefox.exe:queueuserapc:protectvm:4096:1"] = true,
                      ["EXCEL.EXE:OfficeClickToRun.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["SIP.exe:powershell.exe:remotethread:protectvm:8192:1"] = true,
                      ["jcmd.exe:java.exe:remotethread:allocvmremote:136:1"] = true,
                      ["OfficeClickToRun.exe:ai.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["A180AG.exe:AcroRd32.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["MavInject32.exe:msoadfsb.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["EpicDumpTruckInjector64.exe:Hyperdrive.exe:remotethread:allocvmremote:166:0"] = true,
                      ["EpicDumpTruckInjector.exe:HubFramework.exe:remotethread:allocvmremote:160:0"] = true,
                      ["IPScriptHost.exe:T.exe:remotethread:allocvmremote:100:1"] = true,
                      ["SIP.exe:cmd.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:SelfService.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:ClearPassUSHARemediate.exe:remotethread:protectvm:8192:1"] = true,
                      ["VeeamGuestHelper.exe:svchost.exe:remotethread:allocvmremote:44:1"] = true,
                      ["OfficeClickToRun.exe:EXCEL.EXE:queueuserapc:protectvm:1024:1"] = true,
                      ["EpicDumpTruckInjector64.exe:Hyperdrive.exe:remotethread:allocvmremote:170:0"] = true,
                      ["EpicDumpTruckInjector.exe:HubFramework.exe:remotethread:allocvmremote:164:0"] = true,
                      ["Unattended.exe:explorer.exe:remotethread:allocvmremote:1360:1"] = true,
                      ["SIP.exe:netsh.exe:remotethread:protectvm:8192:1"] = true,
                      ["LDUrlMonInject64.exe:msedge.exe:remotethread:allocvmremote:1122:1"] = true,
                      ["SIP.exe:HxTsr.exe:remotethread:protectvm:8192:1"] = true,
                      ["explorer.exe:chrome.exe:remotethread:allocvmremote:664:1"] = true,
                      ["SIP.exe:VSSVC.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:splunk-MonitorNoHandle.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:CefSharp.BrowserSubprocess.exe:remotethread:protectvm:8192:1"] = true,
                      ["explorer.exe:cmd.exe:remotethread:allocvmremote:664:1"] = true,
                      ["Workstation.exe:Workstation.exe:queueuserapc:protectvm:16:1"] = true,
                      ["SIP.exe:WMIC.exe:remotethread:protectvm:8192:1"] = true,
                      ["A180AG.exe:AcroRd32.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["explorer.exe:msedge.exe:remotethread:allocvmremote:664:1"] = true,
                      ["A180AG.exe:Teams.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["A180AG.exe:WmiPrvSE.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["SIP.exe:get_proxy.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:wa_3rd_party_host_32.exe:remotethread:protectvm:8192:1"] = true,
                      ["TextServer.exe:T.exe:remotethread:allocvmremote:508:1"] = true,
                      ["EpicDumpTruckInjector64.exe:Hyperdrive.exe:remotethread:allocvmremote:170:1"] = true,
                      ["SIP.exe:wa_3rd_party_host_64.exe:remotethread:protectvm:8192:1"] = true,
                      ["LDUrlMonInject64.exe:chrome.exe:remotethread:allocvmremote:1122:1"] = true,
                      ["EpicDumpTruckInjector.exe:HubFramework.exe:remotethread:allocvmremote:164:1"] = true,
                      ["SIP.exe:chrome.exe:remotethread:protectvm:8192:1"] = true,
                      ["idea64.exe:java.exe:remotethread:allocvmremote:136:1"] = true,
                      ["syspin.exe:explorer.exe:remotethread:allocvmremote:38008:1"] = true,
                      ["OfficeClickToRun.exe:WINWORD.EXE:queueuserapc:protectvm:1024:1"] = true,
                      ["msiexec_monitor64.exe:msiexec.exe:remotethread:allocvmremote:172:1"] = true,
                      ["HubCore.exe:wfshell.exe:remotethread:allocvmremote:166:0"] = true,
                      ["rundll32.exe:powershell.exe:remotethread:protectvm:4096:1"] = true,
                      ["core.exe:msedge.exe:remotethread:allocvmremote:578:1"] = true,
                      ["RadeonSoftware.exe:QtWebEngineProcess.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["SIP.exe:HPWarrantyChecker.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:powershell.exe:remotethread:protectvm:8192:0"] = true,
                      ["SIP.exe:updater.exe:remotethread:protectvm:8192:1"] = true,
                      ["NHOSTSVC.EXE:winlogon.exe:remotethread:allocvmremote:227328:1"] = true,
                      ["explorer.exe:SecurityHealthSystray.exe:remotethread:allocvmremote:664:1"] = true,
                      ["SIP.exe:cscript.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:osqueryi.exe:remotethread:protectvm:8192:1"] = true,
                      ["core.exe:msedge.exe:remotethread:allocvmremote:725:1"] = true,
                      ["Dropbox.exe:Dropbox.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["MavInject32.exe:EXCEL.EXE:queueuserapc:protectvm:1024:1"] = true,
                      ["SIP.exe:RunHidden.exe:remotethread:protectvm:8192:1"] = true,
                      ["A180AG.exe:conhost.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["AcroCEF.exe:AcroCEF.exe:queueuserapc:protectvm:928:1"] = true,
                      ["911 Location Manager.exe:911 Location Manager.exe:queueuserapc:protectvm:16:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:allocvmremote:578:1"] = true,
                      ["Acrobat.exe:Acrobat.exe:queueuserapc:protectvm:16:1"] = true,
                      ["AcroCEF.exe:AcroCEF.exe:queueuserapc:protectvm:16:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:16:0"] = true,
                      ["AppVClient.exe:msedge.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["msedgewebview2.exe:msedgewebview2.exe:queueuserapc:protectvm:800:1"] = true,
                      ["SIP.exe:vf_host.exe:remotethread:protectvm:8192:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:allocvmremote:725:1"] = true,
                      ["msedgewebview2.exe:msedgewebview2.exe:queueuserapc:protectvm:1312:1"] = true,
                      ["Teams.exe:Teams.exe:queueuserapc:protectvm:12:1"] = true,
                      ["Acrobat.exe:Acrobat.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["AcroCEF.exe:AcroCEF.exe:queueuserapc:protectvm:912:1"] = true,
                      ["Teams.exe:Teams.exe:queueuserapc:protectvm:1056:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:allocvmremote:555:1"] = true,
                      ["brave.exe:brave.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["AppVClient.exe:explorer.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["Workstation.exe:Workstation.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["core.exe:chrome.exe:queueuserapc:allocvmremote:578:1"] = true,
                      ["firefox.exe:firefox.exe:queueuserapc:protectvm:848:1"] = true,
                      ["opera.exe:opera.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["Spotify.exe:Spotify.exe:queueuserapc:protectvm:16:1"] = true,
                      ["core.exe:dllhost.exe:queueuserapc:allocvmremote:725:1"] = true,
                      ["msedge.exe:msedge.exe:queueuserapc:protectvm:16:0"] = true,
                      ["msedge.exe:msedge.exe:queueuserapc:allocvmremote:4096:0"] = true,
                      ["core.exe:dwm.exe:queueuserapc:protectvm:950:1"] = true,
                      ["msedge.exe:msedge.exe:queueuserapc:protectvm:12:1"] = true,
                      ["svservice.exe:svchost.exe:queueuserapc:protectvm:578:1"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:720:1"] = true,
                      ["core.exe:dwm.exe:queueuserapc:allocvmremote:725:1"] = true,
                      ["Code.exe:Code.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["AdskAccessUIHost.exe:AdskAccessUIHost.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["CTskMstr.exe:AgentExecutor.exe:queueuserapc:allocvmremote:612:1"] = true,
                      ["svservice.exe:powershell.exe:queueuserapc:protectvm:578:1"] = true,
                      ["AppVClient.exe:iexplore.exe:queueuserapc:protectvm:1024:1"] = true,
                      ["cyserver.exe:tlaworker.exe:queueuserapc:protectvm:1:1"] = true,
                      ["jabra-direct.exe:jabra-direct.exe:queueuserapc:protectvm:12:1"] = true,
                      ["core.exe:chrome.exe:queueuserapc:allocvmremote:725:1"] = true,
                      ["rserver3.exe:FamItrfc.Exe:queueuserapc:allocvmremote:41:1"] = true,
                      ["AcroRd32.exe:AcroRd32.exe:queueuserapc:protectvm:12:0"] = true,
                      ["chrome.exe:chrome.exe:queueuserapc:protectvm:656:1"] = true,
                      ["tableau.exe:QtWebEngineProcess.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["911 Location Manager.exe:911 Location Manager.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["EPOSConnect.exe:EPOSConnect.exe:queueuserapc:protectvm:12:1"] = true,
                      ["SIP.exe:Textron.scr:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:BeforeLogonForm.exe:remotethread:protectvm:8192:1"] = true,
                      ["SIP.exe:wscript.exe:remotethread:protectvm:8192:1"] = true,
                      ["idea64.exe:java.exe:queueuserapc:allocvmremote:136:1"] = true,
                      ["SIP.exe:TaniumExecWrapper.exe:remotethread:protectvm:8192:1"] = true,
                      ["A180AG.exe:Cibc.DI.Platform.Process.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["A180AG.exe:chrome.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["MavInject32.exe:WINWORD.EXE:queueuserapc:protectvm:1024:1"] = true,
                      ["SIP.exe:AdobeARM.exe:remotethread:protectvm:8192:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:protectvm:578:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:allocvmremote:950:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:protectvm:555:1"] = true,
                      ["core.exe:firefox.exe:queueuserapc:allocvmremote:521:1"] = true,
                      ["core.exe:msedge.exe:queueuserapc:protectvm:725:1"] = true,
                      ["Teams.exe:Teams.exe:queueuserapc:allocvmremote:4096:0"] = true,
                      ["core.exe:msedge.exe:queueuserapc:protectvm:950:1"] = true,
                      ["SIP.exe:DPM.exe:remotethread:protectvm:8192:1"] = true,
                      ["A180AG.exe:chrome.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["AMAgentAssist.exe:winlogon.exe:remotethread:allocvmremote:138:1"] = true,
                      ["core.exe:msedge.exe:remotethread:allocvmremote:555:1"] = true,
                      ["explorer.exe:EXCEL.EXE:remotethread:allocvmremote:664:1"] = true,
                      ["AMDllInjectionAssist.exe:vpnagent.exe:remotethread:allocvmremote:150:1"] = true,
                      ["jcmd.exe:java.exe:queueuserapc:allocvmremote:136:1"] = true,
                      ["SIP.exe:splunk-admon.exe:remotethread:protectvm:8192:1"] = true,
                      ["msedge.exe:msedge.exe:remotethread:allocvmremote:4096:1"] = true,
                      ["OfficeClickToRun.exe:POWERPNT.EXE:queueuserapc:protectvm:1024:1"] = true,
                      ["AMAgentAssist.exe:lsass.exe:remotethread:allocvmremote:138:1"] = true,
                      ["firefox.exe:firefox.exe:queueuserapc:mapview:65536:1"] = true,
                      ["sfc.exe:msedge.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["explorer.exe:PGStub.exe:remotethread:allocvmremote:664:1"] = true,
                      ["AMDllInjectionAssist.exe:armsvc.exe:remotethread:allocvmremote:150:1"] = true,
                      ["EPOSConnect.exe:EPOSConnect.exe:queueuserapc:allocvmremote:4096:1"] = true,
                      ["explorer.exe:SnippingTool.exe:remotethread:allocvmremote:664:1"] = true
                    }
                    if r230_15[r230_14] then
                      return false
                    end
                    bm.add_related_string("ci_al", r230_4, bm.RelatedStringBMReport)
                    bm.add_related_string("ci_tp", r230_6, bm.RelatedStringBMReport)
                    bm.add_related_string("ci_sz", r230_2, bm.RelatedStringBMReport)
                    bm.add_related_string("ci_fr", r230_11, bm.RelatedStringBMReport)
                    bm.add_related_string("ci_src_img", r230_12, bm.RelatedStringBMReport)
                    bm.add_related_string("ci_tgt_img", r230_13, bm.RelatedStringBMReport)
                    bm.add_related_string("ci_v", "2", bm.RelatedStringBMReport)
                    local r230_16 = string.format("pid:%s,ProcessStart:%s", r230_7, r230_8)
                    TriggerTargetedMemoryScan(r230_3, r230_16)
                    bm.trigger_sig("injection_target", "Behavior:Win32/ScanCodeInjection.A", r230_16)
                    return true
                  end
                  return false
                end
                return false
              end
              return false
            end
            return false
          end
          return false
        end
        return false
      end
      return false
    end
    return false
  end
  return false
end

function IsTaintedProcessinParentTreeForLinux(p231_0, p231_1, p231_2, p231_3)
  if p231_2 == 0 then
    return
  end
  if p231_0 == nil or p231_0 == "" then
    return
  end
  local r231_0 = p231_2
  r231_0 = (p231_2 == nil or p231_2 < 0 or p231_2 > 5) and 2 or r231_0
  p231_3 = p231_3 == nil or p231_3 == "" or p231_3
  if p231_3 then
    local r231_1 = bm.get_imagepath()
    if r231_1 ~= nil and r231_1 ~= "" and isTainted(r231_1, p231_0) then
      bm.add_related_file(r231_1)
      return true
    end
  end
  local r231_2 = p231_1
  if p231_1 == nil or p231_1 == "" then
    local r231_3 = bm.get_current_process_startup_info()
    if r231_3 == nil or r231_3.ppid == nil or r231_3.ppid == "" then
      return
    end
    r231_2 = r231_3.ppid
  end
  local r231_4 = mp.GetParentProcInfo(r231_2)
  if r231_4 == nil or r231_4.ppid == nil or r231_4.image_path == nil then
    return
  end
  if isTainted(r231_4.image_path, p231_0) then
    bm.add_related_file(r231_4.image_path)
    return true
  end
  return IsTaintedProcessinParentTreeForLinux(p231_0, r231_4.ppid, r231_0 - 1, false)
end

function IsPEBSpoofed(p232_0, p232_1, p232_2)
  local r232_0 = bm.GetPEBInfo(p232_0)
  if isnull(r232_0) then
    return false
  end
  if r232_0.HostArch == mp.SMS_PROC_ARCH_X64 and r232_0.ProcArch == mp.SMS_PROC_ARCH_X64 then
    local r232_1 = bm.ReadProcMem(r232_0.PEBAddr + 32, 8, p232_0)
    if r232_1 ~= nil and string.len(r232_1) == 8 then
      local r232_2 = mp.readu_u64(r232_1, 1)
      local r232_3 = bm.ReadProcMem(r232_2 + 96, 16, p232_0)
      if r232_3 ~= nil and string.len(r232_3) == 16 then
        local r232_4 = bm.ReadProcMem(r232_2 + 112, 16, p232_0)
        if r232_4 ~= nil and string.len(r232_4) == 16 then
          local r232_5 = mp.readu_u16(r232_3, 1)
          local r232_6 = mp.readu_u16(r232_4, 1)
          local r232_7 = mp.readu_u64(r232_3, 9)
          local r232_8 = mp.readu_u64(r232_4, 9)
          local r232_9 = bm.ReadProcMem(r232_7, r232_5, p232_0)
          if r232_9 ~= nil and string.len(r232_9) == r232_5 then
            r232_9 = normalize_unicode(r232_9)
            if isnull(r232_9) then
              return false
            end
            local r232_10 = bm.ReadProcMem(r232_8, r232_6, p232_0)
            if r232_10 ~= nil and string.len(r232_10) == r232_6 then
              r232_10 = normalize_unicode(r232_10)
              if isnull(r232_10) then
                return false
              end
              p232_1 = string.lower(p232_1)
              r232_9 = string.lower(r232_9)
              if r232_10 == p232_2 and r232_9 == p232_1 then
                return false
              end
              bm.add_related_string("PEB Spoofing Trace Commandline: ", p232_2,
                bm.RelatedStringBMReport)
              bm.add_related_string("PEB Spoofing PEB Commandline: ", r232_10,
                bm.RelatedStringBMReport)
              bm.add_related_string("PEB Spoofing Trace ImagePath: ", p232_1,
                bm.RelatedStringBMReport)
              bm.add_related_string("PEB Spoofing PEB ImagePath: ", r232_9, bm.RelatedStringBMReport)
              bm.add_related_process(p232_0)
              return true
            end
            return false
          end
          return false
        end
        return false
      end
      return false
    end
    return false
  end
  return false
end

function verify_relevant_sim_orgs()
  local r233_0 = versioning.GetOrgID()
  if r233_0 == nil
    or r233_0 == ""
    or not (r233_0:lower() == "9d61afa0-cfa4-4746-95af-dc897a6f6774"
      or r233_0:lower() == "24d4a9cf-e7f1-400a-b2d4-bd534e1e168d") then
    return false
  end
  return true
end

function verify_memory_features_coverage_orgs()
  if versioning.GetEngineRing() < 5 then
    return true
  end
  local r234_0 = {
    ["0dde20f2-5621-4cfa-b3f5-b920800dd3b4"] = true, ["64eacc49-6a31-42c6-9b39-c3d9148e65f4"] = true,
    ["bfbc94c5-06ed-4eb5-9a15-d6b60cc9794c"] = true, ["9f7a3318-62d2-47d1-bbff-8b380b669698"] = true,
    ["da82a2d8-0d12-41a6-b3dc-3b010c59f54a"] = true, ["395e414e-24a3-4802-82c4-e47dd3ffb449"] = true,
    ["4ec5f50d-2073-4ecf-986c-0dcca43f933a"] = true, ["2c6bd823-96a3-4121-b933-3d4193c1d6be"] = true,
    ["281296cc-22c0-4a74-b110-c064d45023ef"] = true, ["74e1dfed-6804-4e3c-bce4-b4d7c66c9823"] = true,
    ["0c05a59a-e6b3-4702-ae89-50f170bea544"] = true, ["96b0e66b-fb6c-4997-a3e2-a6acf57b1c64"] = true,
    ["9e561f08-d9a6-425f-8bbd-386b32139c24"] = true, ["3720c38e-7037-4391-b44a-3024091a5954"] = true,
    ["789eac8d-f812-4fdf-8b65-037a639ce266"] = true, ["a5083083-0e16-4695-8dca-72a29a1a5372"] = true,
    ["27f2abe6-da2d-4e59-9456-09c5210dfc73"] = true, ["7ba9358d-e714-4eb8-8768-0d9b568d44c6"] = true,
    ["ede93498-0189-4b5a-bb7d-bdb374cbebd3"] = true, ["d45c2b71-83c3-48a3-baf6-0714155a2b53"] = true,
    ["aae7c2f9-7572-4de6-890f-627578b1c3c7"] = true, ["e66d8213-210c-42e8-9911-e3171f34a171"] = true,
    ["a6e3e451-a358-463c-a321-b31557676fed"] = true, ["664aea05-c1de-48f3-ae5d-35b49dae8ebc"] = true,
    ["3225966f-5761-4dce-b041-41dfa7f0f70e"] = true, ["73a8a4e0-3a39-430c-abff-c9187cdd5b05"] = true,
    ["3d4bd465-f03c-4cf6-a716-d1fcd3661cc3"] = true, ["dc9433c4-a16f-4f92-a89e-f34ca04ce1f2"] = true,
    ["d25b7b36-894c-4ca4-9a21-22d2025130f9"] = true, ["0688cd32-c9f0-431e-a14e-723c778cf564"] = true,
    ["2e750407-ff67-4f05-bece-683a1d062121"] = true, ["26e23841-9122-4f38-b694-3090d1748975"] = true,
    ["b56c56f0-29f1-474f-933d-5fc1391bcacf"] = true, ["bd4f2ed4-25cf-4ce0-95e9-c3947a3e4936"] = true,
    ["12d3fd4a-60f7-4d92-97ba-1ac7e53d7c62"] = true, ["844db333-a736-483f-833c-20723a7b28ad"] = true
  }
  local r234_1 = versioning.GetOrgID()
  if r234_1 and r234_1 ~= "" then
    local r234_2 = r234_1:lower()
    r234_2 = r234_0[r234_2]
    r234_2 = r234_2 == true
    return r234_2
  end
  return false
end

function verify_socket_fd_triplet(p235_0, p235_1, p235_2)
  local r235_0 = tonumber(p235_0)
  local r235_1 = tonumber(p235_1)
  local r235_2 = tonumber(p235_2)
  if r235_0 and r235_1 and r235_2 then
    local function r235_3(p236_0)
      return p236_0 == 0 or p236_0 == 1 or p236_0 == 2
    end

    local r235_4 = nil
    if r235_3(r235_0) then
      if r235_3(r235_1) then
        if r235_3(r235_2) then
          return false
        end
        r235_4 = r235_2
      else
        r235_4 = r235_1
      end
    else
      r235_4 = r235_0
    end
    local r235_5 = r0_42()
    for r235_6, r235_7 in ipairs({ 0, 1, 2, r235_4, r235_0, r235_1, r235_2 }) do
      r235_5.ensure(r235_7)
    end
    r235_5.union(r235_0, 0)
    r235_5.union(r235_1, 1)
    r235_5.union(r235_2, 2)
    local r235_8 = r235_5.find(r235_4)
    return r235_5.find(0) == r235_8 and r235_5.find(1) == r235_8 and r235_5.find(2) == r235_8
  end
  return false
end

function verify_socket_fd_pair(p237_0, p237_1)
  local r237_0 = tonumber(p237_0)
  local r237_1 = tonumber(p237_1)
  if r237_0 and r237_1 then
    local function r237_2(p238_0)
      return p238_0 == 0 or p238_0 == 1
    end

    local r237_3 = nil
    if r237_2(r237_0) then
      if r237_2(r237_1) then
        return false
      end
      r237_3 = r237_1
    else
      r237_3 = r237_0
    end
    local r237_4 = r0_42()
    for r237_5, r237_6 in ipairs({ 0, 1, r237_3, r237_0, r237_1 }) do
      r237_4.ensure(r237_6)
    end
    r237_4.union(r237_0, 0)
    r237_4.union(r237_1, 1)
    local r237_7 = r237_4.find(r237_3)
    return r237_4.find(0) == r237_7 and r237_4.find(1) == r237_7
  end
  return false
end

function check_common_process_linux(p239_0)
  if p239_0 ~= nil and p239_0 ~= "" then
    local r239_0 = {
      "/usr/", "/var/lib/", "/bin/", "/var/log/", "/var/opt/", "/opt/", "/etc/", "/snap/", "/proc/",
      "/sbin/"
    }
    for r239_1, r239_2 in ipairs(r239_0) do
      if p239_0:sub(1, #r239_2) == r239_2 then
        return true
      end
    end
    local r239_3 = {
      "/ansible", "/snap/", "/splunkd/", "/oracle/", "-salt-", "/tmp/go-build", "/var/intel",
      "/var/cache", "/var/arcticwolfnetworks", "/jenkins", "/filebeat", ".kubectl", "clamav-",
      ".tivoli", "containerd-shim", "docker-", "influx_", "influxd", "terraform-", "zscaler-",
      "/tmp/apt-key-gpg", "common-setup-and-utils-script.sh", "mdatp-edr-mitre-setup.sh",
      "mdatp-epp-mitre-setup.sh", "amazon-ssm-agent", "/python"
    }
    for r239_4, r239_5 in ipairs(r239_3) do
      if string.find(p239_0, r239_5, 1, true) then
        return true
      end
    end
    local r239_6 = {
      "/bash", "/zsh", "/sh", "/csh", "/dash", "/ksh93", "/ksh", "/tcsh", "/perl", "/ruby", "/java",
      "/openssl", "/gpg", "/dd", "/shred", "/rm"
    }
    for r239_7, r239_8 in ipairs(r239_6) do
      if p239_0:sub(-1 * #r239_8) == r239_8 then
        return true
      end
    end
    return false
  end
  return true
end

function get_socket_fd_from_dup_event(p240_0)
  local r240_0
  if p240_0.matched and p240_0.utf8p1 ~= nil then
    r240_0 = string.match(p240_0.utf8p1, "Socket:(%d+)")
  end
  return r240_0
end

function find_nearby_protectvmlocal_changes(p241_0, p241_1)
  if type(p241_0) == "table"
    and not isnull(p241_0)
    and type(p241_1) == "string"
    and not isnull(p241_1)
    and mp.SIGATTR_LOG_SZ ~= 0 then
    local r241_0 = 16505
    local r241_1 = {}
    local r241_2 = 0
    for r241_3, r241_4 in pairs(p241_0) do
      r241_1[r241_4] = 0
    end
    for r241_5 = mp.SIGATTR_LOG_SZ, 1, -1 do
      local r241_6 = sigattr_tail[r241_5]
      if not isnull(r241_6.attribute)
        and not isnull(r241_6.utf8p1)
        and not isnull(r241_6.utf8p2)
        and r241_6.attribute == r241_0
        and r241_6.utf8p2 == p241_1
        and r241_1[r241_6.utf8p1] ~= nil then
        r241_1[r241_6.utf8p1] = r241_1[r241_6.utf8p1] + 1
        r241_2 = r241_2 + 1
      end
    end
    return r241_2, r241_1
  end
  return 0, nil
end

function find_nearby_suspicious_traffic(p242_0, p242_1, p242_2, p242_3)
  local r242_0, r242_1 = 10000000, 16402
  if not isnull(p242_0) and mp.SIGATTR_LOG_SZ ~= 0 then
    local r242_2 = isnull(p242_1)
    p242_1 = r242_2 and 3 or p242_1
    r242_2 = isnull
    r242_2 = r242_2(p242_2)
    p242_2 = r242_2 and 30 or p242_2
    r242_2 = isnull
    r242_2 = r242_2(p242_3)
    p242_3 = r242_2 and true or p242_3
    p242_2 = p242_2 * r242_0
    r242_2 = bm
    r242_2 = r242_2.GetOverallTrafficVolumes
    r242_2 = r242_2()
    if not isnull(r242_2)
      and not isnull(r242_2.first_report_time)
      and not isnull(r242_2.last_report_time) then
      local r242_3 = r242_2.first_report_time - p242_2
      local r242_4 = r242_2.last_report_time + p242_2
      if not (p242_0 < r242_3) and not (r242_4 < p242_0) then
        local r242_5 = {}
        for r242_6 = mp.SIGATTR_LOG_SZ, 1, -1 do
          local r242_7 = sigattr_tail[r242_6]
          if not isnull(r242_7.attribute)
            and not isnull(r242_7.utf8p1)
            and not isnull(r242_7.utf8p2)
            and r242_7.attribute == r242_1
            and (r242_7.utf8p1 == "NRI:HasRequestResponse.A"
              or r242_7.utf8p1 == "NRI:OutgoingRemoteConnection") then
            local r242_8 = r242_7.utf8p1 == "NRI:OutgoingRemoteConnection" and "req" or "resp"
            local r242_9, r242_10, r242_11 = string.match(r242_7.utf8p2,
              ";DestIp=(.-);DestPort=([0-9]+);.-;Uri=(.-);")
            local r242_12, r242_13, r242_14 = r242_11, r242_10, r242_9
            local r242_15
            if r242_12 == "" then
              r242_15 = nil
            else
              r242_15 = string.match(string.gsub(r242_12, "^https?://", ""), "^([^/]-)")
            end
            r242_9 = isnull
            r242_10 = r242_15
            r242_15 = r242_9(r242_10) and "" or string.lower(r242_15)
            if not isnull(r242_14)
              and not isnull(r242_13)
              and (r242_12 == "" or string.find(r242_15, ".", 1, true))
              and r242_15 ~= "aadcdn.msftauth.net"
              and r242_15 ~= "detectportal.firefox.com"
              and r242_15 ~= "loki.delve.office.com"
              and r242_15 ~= "ocsp.digicert.com"
              and r242_15 ~= "odc.officeapps.live.com"
              and r242_15 ~= "outlook.office365.com"
              and not string.find(r242_15, "crl[0-9]%.digicert%.com") then
              local r242_16 = string.format("%s:%s", r242_14, r242_13)
              local r242_17 = getIpAddressClass(r242_14)
              if not p242_3
                or not isnull(r242_17)
                  and (r242_17 == 3 or r242_17 == 8)
                  and not string.find(r242_14, "^fe80::") then
                if r242_5[r242_16] == nil then
                  local r242_18 = { req = 0, resp = 0, uri = {} }
                  r242_5[r242_16] = r242_18
                end
                r242_5[r242_16][r242_8] = r242_5[r242_16][r242_8] + 1
                if not isnull(r242_12) then
                  table.insert(r242_5[r242_16].uri, r242_12)
                end
              end
            end
          end
        end
        local r242_19 = 0
        local r242_20 = {}
        for r242_21, r242_22 in pairs(r242_5) do
          local r242_23 = math_min(r242_22.req, r242_22.resp)
          if p242_1 <= r242_23 then
            local r242_24 = { count = r242_23, uri = r242_22.uri }
            r242_20[r242_21] = r242_24
            r242_19 = r242_19 + 1
          end
        end
        return r242_19, r242_20
      end
      return 0, nil
    end
    return 0, nil
  end
  return 0, nil
end

function reportBmInfo()
  local r243_0 = {}
  if bm then
    for r243_1 = 1, mp.SIGATTR_LOG_SZ do
      local r243_2 = sigattr_head[r243_1]
      if r243_2.attribute then
        local r243_3
        if r243_2.utf8p1 and r243_2.utf8p1 ~= "" then
          r243_3 = r243_2.utf8p1
        else
          r243_3 = nil
        end
        local r243_4
        if r243_2.utf8p2 and r243_2.utf8p2 ~= "" then
          r243_4 = r243_2.utf8p2
        else
          r243_4 = nil
        end
        local r243_5
        if r243_2.np1 and r243_2.np1 ~= 0 then
          r243_5 = r243_2.np1
        else
          r243_5 = nil
        end
        local r243_6
        if r243_2.np2 and r243_2.np2 ~= 0 then
          r243_6 = r243_2.np2
        else
          r243_6 = nil
        end
        local r243_7
        if r243_2.timestamp then
          r243_7 = r243_2.timestamp
        else
          r243_7 = nil
        end
        if r243_2.attribute == 61440 and r243_2.p1 and r243_2.p1 ~= "" and r243_3 == nil then
          r243_3 = tostring(r243_2.p1)
        end
        if r243_2.attribute == 61440 and r243_2.p2 and r243_2.p2 ~= "" and r243_4 == nil then
          r243_4 = tostring(r243_2.p2)
        end
        local r243_8 = {
          index = r243_1, event_attribute = r243_2.attribute, utf8p1 = r243_3, utf8p2 = r243_4,
          np1 = r243_5, np2 = r243_6, timestamp = r243_7
        }
        table.insert(r243_0, r243_8)
      end
    end
    local r243_9 = table_split_chunks(r243_0, 100)
    for r243_10 = 1, #r243_9 do
      local r243_11 = r243_9[r243_10]
      local r243_12 = safeJsonSerialize(r243_11, 260)
      if r243_11 and r243_12 and r243_10 then
        bm.add_related_string("reportBmInfo_" .. r243_10, r243_12, bm.RelatedStringBMReport)
        bm.add_related_string("reportBmInfo_" .. r243_10 .. "_content_size", tostring(#r243_12),
          bm.RelatedStringBMReport)
      end
    end
    bm.add_related_string("reportBmInfo_size", tostring(#r243_0), bm.RelatedStringBMReport)
    return true
  end
  return false
end

function reportRelatedFilesFromBmEvents()
  local r244_0 = {
    [16384] = "utf8p1", [16385] = "utf8p1", [16386] = "utf8p2", [16387] = "utf8p1",
    [16388] = "utf8p1", [16525] = "utf8p1", [16404] = "utf8p1"
  }
  for r244_1 = mp.SIGATTR_LOG_SZ, 1, -1 do
    if sigattr_head[r244_1].attribute and r244_0[sigattr_head[r244_1].attribute] then
      local r244_2 = r244_0[sigattr_head[r244_1].attribute]
      local r244_3 = nil
      if sigattr_head[r244_1][r244_2] then
        r244_3 = sigattr_head[r244_1][r244_2]
      end
      if r244_3 then
        bm.add_related_file(r244_3)
      end
    end
  end
end

function getBmInfo()
  local r245_0 = {}
  if bm then
    local r245_1 = 0
    for r245_2 = mp.SIGATTR_LOG_SZ, 1, -1 do
      local r245_3, r245_4 = "", ""
      if sigattr_head[r245_2].attribute
        and sigattr_head[r245_2].attribute ~= 16404
        and sigattr_head[r245_2].attribute ~= 61440 then
        if sigattr_head[r245_2].utf8p1 then
          r245_3 = sigattr_head[r245_2].utf8p1
        else
          r245_3 = "<empty>"
        end
        if sigattr_head[r245_2].utf8p2 then
          r245_4 = sigattr_head[r245_2].utf8p2
        else
          r245_4 = "<empty>"
        end
        local r245_5 = {
          event_attribute = sigattr_head[r245_2].attribute, utf8p1 = r245_3, utf8p2 = r245_4
        }
        table.insert(r245_0, r245_5)
        r245_1 = r245_1 + 1
        if r245_1 > 128 then
          break
        end
      end
    end
    return r245_0
  end
  return r245_0
end

function commandline_to_argv(p246_0)
  local r246_0, r246_1, r246_2, r246_3, r246_4
  if not isnull(p246_0) and type(p246_0) == "string" then
    local r246_5 = 0
    local r246_6 = {}
    local r246_7 = ""
    local r246_8 = { [" "] = true, ["\n"] = true, ["\t"] = true }
    r246_0, r246_1, r246_2 = p246_0:gmatch(".")
    r246_3, r246_4 = false, false
    for r246_9 in r246_0, r246_1, r246_2 do
      if r246_3 then
        local r246_10 = r246_7
        r246_7 = r246_10 .. r246_9
        r246_3 = false
      elseif r246_9 ~= "\\" or r246_4 then
        if r246_9 == '"' then
          r246_4 = not r246_4
        elseif r246_4 or not r246_8[r246_9] then
          local r246_11 = r246_7
          r246_7 = r246_11 .. r246_9
        else
          if #r246_7 > 0 then
            r246_5 = r246_5 + 1
            table.insert(r246_6, r246_7)
          end
          r246_7 = ""
        end
      else
        r246_3 = true
      end
    end
    if not r246_3 and not r246_4 then
      if #r246_7 > 0 then
        r246_5 = r246_5 + 1
        table.insert(r246_6, r246_7)
      end
      local r246_12 = r246_5
      local r246_13 = r246_6
      return r246_12, r246_13
    end
    return 0, nil
  end
  return 0, nil
end

function helper_tamperapi_setup(p247_0, p247_1)
  if isnull(p247_1) then
    local r247_0 = "TamperAMSI"
    if r247_0 then
      p247_1 = r247_0
    end
  end
  local r247_1 = isnull(p247_0)
  r247_1 = (not r247_1 and p247_0.matched == true) == true
  if r247_1 and isnull(p247_0.utf8p1) then
    return
  end
  local r247_2 = bm.get_current_process_startup_info()
  if not isnull(r247_2) and not isnull(r247_2.ppid) then
    local r247_3 = string.find
    local r247_4 = string.lower
    local r247_5 = r247_2.command_line
    r247_3 = r247_3(r247_4(r247_5 or ""), "svchost.exe -k camera -s frameserver", 1, true)
    if not r247_3 then
      local r247_6, r247_7
      if r247_1 then
        local r247_8, r247_9, r247_10 = string.match(p247_0.utf8p1,
          "imagename:(.+);targetprocessppid:(%d+):(%d+)$")
        if isnull(r247_8) or isnull(r247_9) or isnull(r247_10) then
          return
        end
        r247_6, r247_7 = r247_8, string.format("pid:%d,ProcessStart:%d", r247_9, r247_10)
      else
        local r247_11 = r247_2.ppid
        r247_6 = GetFileName(bm.get_imagepath() or "")
        r247_7 = r247_11
        if isnull(r247_6) then
          return
        end
      end
      local r247_12 = r247_7
      local r247_13 = r247_1
      return r247_6, r247_12, r247_13
    end
  end
end

function found_api_tampering(p248_0, p248_1, p248_2, p248_3, p248_4, p248_5, p248_6, p248_7, p248_8,
  p248_9)
  local r248_0 = isnull(p248_3)
  p248_3 = r248_0 and "amsi.dll" or p248_3
  r248_0 = isnull
  r248_0 = r248_0(p248_4)
  if r248_0 then
    local r248_1 = { BadInstruction = true, KnownBad = true }
    if r248_1 then
      p248_4 = r248_1
    end
  end
  if isnull(p248_5) then
    local r248_2 = { "AmsiScanBuffer" }
    if r248_2 then
      p248_5 = r248_2
    end
  end
  if isnull(p248_6) then
    local r248_3 = { [144] = true, [195] = true, [196] = true, [49] = true, [51] = true }
    if r248_3 then
      p248_6 = r248_3
    end
  end
  local r248_4 = isnull(p248_7)
  p248_7 = r248_4 and 20 or type(p248_7) ~= "number" and 20 or p248_7
  r248_4 = isnull
  r248_4 = r248_4(p248_8)
  p248_8 = r248_4 and "TamperAMSIPatch" or p248_8
  r248_4 = isnull
  p248_9 = r248_4(p248_9) and "T1562.006" or p248_9
  local r248_5 = 86400
  local r248_6 = string.format("%s_Metadata", p248_8)
  local r248_7 = string.format("%s_Debug", p248_8)
  local r248_8 = 0
  local r248_9, r248_10, r248_11 = nil, nil, nil
  local r248_12 = p248_2 and "Remote" or "Local"
  local r248_13 = {
    AmsiOpenSession = "^4885D274474885C974428139414D5349753A488379080074334883791000742C41B801000000418BC0F00FC141184103C048984889027510418BC0F00FC141184103C0489848890233C0C3CCB857000780C3",
    AmsiScanBuffer = "^4C8BDC49895B0849896B104989731857415641574883EC704D8BF9418BF848.-B8570007804C8D5C2470498B5B20498B6B28498B7330498BE3415F415E5FC3CC",
    AmsiScanString = "^4883EC384533DB4885D2743D4C8B5424604D85D274334883C8FF48FFC06644391C4275F64803C041BBFFFFFFFF493BC377174C895424284C894C24204D8BC8448BC0E8",
    DllGetClassObject = "^558BEC8B550833C956BE........8B048A3B048E75134183F90475F28B55108B4D0CE8",
    EtwEventWrite = "^4C8BDC4883EC584D894BE833C0458943E04533C9498943D84533C0498943D06689442420E8........4883C458C3",
    EventWrite = "^6E74646C6C2E4574774576656E745772697465004576656E745772697465456E645363656E6172696F006E74646C6C2E4574774576656E745772697465456E645363656E6172696F004576656E7457726974654578006E74646C6C2E4574774576656E7457726974654578004576656E74577269746553746172745363656E6172696F006E74646C6C2E4574774576656E74577269746553746172745363656E6172696F004576656E745772697465537472696E67006E74646C6C2E4574774576656E745772697465537472696E67004576656E7457726974655472616E73666572006E74646C6C2E4574774576656E7457726974655472616E736665720046696C65456E6372797074696F6E537461747573410046696C65456E6372797074696F6E537461747573570046",
    LdrLoadDll = "^68........C3", NtTraceEvent = "^4C8BD1B85E000000F604250803FE7F0175030F05C3CD2EC3"
  }
  local r248_14 = {
    AmsiOpenSession2 = "^4885D2743F4885C9743A488379080074334883791000742C41B801000000418BC0F00FC141184103C048984889027510418BC0F00FC141184103C0489848890233C0C3CCB857000780C3",
    AmsiOpenSession3 = "^4885D2740C4885C9740748837908007507B857000780C3CC488379100074F241B801000000418BC0F00FC141184103C04898488902740433C0C3CC418BC0F00FC141184103C04898488902EBEACCCCCCCCCCCCCCE937060000CCCCCCCCCCCCCC488B4910488B01488B4020E910550000CCCCCCCCCCCCCCCC40534883EC20488BD9E822000000488BCB48FF15307600000F1F440000488BC34883C4205BC3CCCCCCCCCCCCCCCCCCCC488BC1488D15766600004883C108488910C701010000C0E98CEEFFFFCCCCCCCCCCCCCCCCCCCCCCCC488BC44889580848896810488970184889782041564883EC404D8BF1418BF8488BF2488BD9488B0DBCD40000488D05B5",
    AmsiOpenSession4 = "^4885D274464885C974418139414D53497539488379080074324883791000742B41B801000000418BC0F00FC141184103C048984889027510418BC0F00FC141184103C0489848890233C0C3B857000780C3",
    AmsiOpenSession5 = "^8BFF558BEC8B4D0C85C974398B450885C074328138414D5349752A83780400742483780800741E33D256428D700C8BC2F00FC1064089017507F00FC11642891133C05EEB05B8570007805DC20800CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC8BFF558BEC8B4508568B48088B450C99528B3150518B4E10FF150012E26BFF56105E5DC20800CCCCCCCCCCCCCCCCCCCCE91B60DCF683EC185356A10000E26B8B5D108B75083D0000E26B741CF6401C047416FF751CFF751853FF750C56FF7014FF7010E805F9FFFF8B450C85C0745A85DB7456837D1C00745085F6744C813E414D534975448B560485D2743D8B4E0885C974368945EC8B451489",
    AmsiScanString2 = "^8BFF558BEC8B550C85D27434837D1800742E8BCA568D7102668B0183C1026685C075F5FF75182BCEFF7514D1F9FF75108D04095052FF7508E813FFFFFF5EEB05B8570007805DC21400CCCCCCCCCCCCCC8BFF558BEC83E4F851535657A10000E26BBB0000E26B8B7508BF442EE16B3BC3741CF6401C04741656FF70148BD7FF70106A1959E8DEF6FFFFA10000E26B85F675243BC37416F6401C017410FF70148BD7FF70106A1A59E89DF6FFFFB857000780E9590100006A10FF150830E26B8BF08974240C85F67529A10000E26B3BC37416F6401C017410FF70148BD7FF70106A1B59E862F6FFFFB80E000780E91E01000033C08BFE68D022E16B",
    AmsiScanString3 = "^4883EC384D8BD84533C04885D274264C8B5424604D85D2741C4883C8FF48FFC0664439044275F64C8D0400B8FFFFFFFF4C3BC0760BB8570007804883C438C3CC4C895424284C894C24204D8BCBE80E000000EBE6",
    AmsiScanString4 = "^4883EC384D8BD84533C04885D274264C8B5424604D85D2741C4883C8FF48FFC0664439044275F64C8D0400B8FFFFFFFF4C3BC0760AB8570007804883C438C34C895424284C894C24204D8BCBE80F000000EBE7CC",
    EtwEventWrite2 = "^405557415441564157488D6C24804881EC80010000488B05%x%x%x%x%x%x%x%x4833C4488945600F57C90F57C033C033FF488945C0458BF8488945504D8BE14C8BF24C8BD1448BC70F114424500F114424600F114424700F1145800F1145900F1145A00F1145B00F114DD00F114DE00F114DF00F114D000F114D100F114D200F114D300F114D404885D20F84220200000F10028BCF418BD248D1EA418BC2C1E80483E20748899C2478010000488D1D%x%x%x%x%x%x%x%x0F11442478458BCA4C8B9CD390%x21C003B8493%x%x%x%x19008BC70F92C14D85DB0F95C023C84185CA752AB806000000488B9C2478010000488B4D604833CCE8%x%x%x%x%x%x004881C480010000415F"
  }
  local r248_15 = { DeepInstinct64 = "^4883EC08C7", DeepInstinct32 = "^83EC04C7" }
  if not isnull(p248_0)
    and not isnull(p248_1)
    and not isnull(p248_3)
    and not isnull(p248_4)
    and not isnull(p248_5)
    and not isnull(p248_6)
    and not isnull(p248_7) then
    if not p248_4.BadInstruction and not p248_4.FunctionBase and not p248_4.KnownBad then
      return false
    end
    local r248_16, r248_17 = pcall(bm.GetModAddress, p248_1, p248_3)
    if r248_16 and r248_17 then
      local r248_18 = ""
      if p248_4.FunctionBase and mp.SIGATTR_LOG_SZ > 0 then
        local r248_19 = string.gsub(p248_1, ",ProcessStart", "")
        local r248_20 = mp.SIGATTR_LOG_SZ
        for r248_21 = r248_20, 1, -1 do
          local r248_22 = sigattr_tail[r248_21]
          if p248_2
            and not isnull(r248_22.attribute)
            and r248_22.attribute == 16522
            and not isnull(r248_22.utf8p1)
            and not isnull(r248_22.utf8p2)
            and string.find(r248_22.utf8p1, r248_19, 1, true)
            and string.find(r248_22.utf8p2, "vmbaseaddress:%d+;.-lastprotectionmask:32") then
            local r248_23 = string.match(r248_22.utf8p2, "vmbaseaddress:(%d+);")
            if not isnull(r248_23) then
              local r248_24 = string.format("%s;%s", r248_18, r248_23)
              r248_18 = r248_24
            end
          elseif not p248_2
            and not isnull(r248_22.attribute)
            and r248_22.attribute == 16505
            and not isnull(r248_22.utf8p1)
            and not isnull(r248_22.utf8p2)
            and (string.find(r248_22.utf8p1, "32:", 1, true)
              or r248_22.utf8p1 == "4:32" and not string.find(r248_22.utf8p2, "vavadmmfname:..")) then
            local r248_25 = string.match(r248_22.utf8p2, "^(%d+);")
            if not isnull(r248_25) then
              local r248_26 = string.format("%s;%s", r248_18, r248_25)
              r248_18 = r248_26
            end
          end
        end
      end
      if r248_18 == "" and not p248_4.BadInstruction then
        return false
      end
      local r248_27, r248_28, r248_29 = pairs(p248_5)
      for r248_30, r248_31 in r248_27, r248_28, r248_29 do
        local r248_32, r248_33 = pcall(bm.GetProcAddress, p248_1, p248_3, r248_31)
        if r248_33 then
          local r248_34 = r248_33 > 4294967295 and mp.SMS_PROC_ARCH_X64 or mp.SMS_PROC_ARCH_X32
          local r248_35, r248_36, r248_37 = pcall(bm.VirtualQuery, r248_33, p248_1)
          if not r248_36 then
            break
          end
          local r248_38, r248_39 = pcall(bm.ReadProcMem, r248_33, 300, p248_1)
          if not r248_38 or not r248_39 then
            break
          end
          local r248_40 = tohex(r248_39)
          local r248_41 = mp.crc32(0, r248_40, 1, 0)
          if r248_13[r248_31] and string.find(r248_40, r248_13[r248_31])
            or r248_31 == "AmsiOpenSession"
              and (string.find(r248_40, r248_14.AmsiOpenSession2)
                or string.find(r248_40, r248_14.AmsiOpenSession3)
                or string.find(r248_40, r248_14.AmsiOpenSession4)
                or string.find(r248_40, r248_14.AmsiOpenSession5))
            or r248_31 == "AmsiScanString"
              and (string.find(r248_40, r248_14.AmsiScanString2)
                or string.find(r248_40, r248_14.AmsiScanString3)
                or string.find(r248_40, r248_14.AmsiScanString4))
            or string.find(r248_40, r248_15.DeepInstinct64)
            or string.find(r248_40, r248_15.DeepInstinct32)
            or p248_4.FunctionBase
              and r248_31 == "EtwEventWrite"
              and (r248_41 == 462378421 or string.find(r248_40, r248_14.EtwEventWrite2)) then
            break
          end
          if p248_4.KnownBad and string.find(r248_40, "^48B8................FFE0") then
            r248_11 = "KnownBad"
            r248_9 = true
            local r248_42 = {}
            r248_42.ProcName = p248_0
            r248_42.DLLName = p248_3
            r248_42.TamperType = r248_11
            r248_42.FuncName = r248_31
            r248_42.FuncAddr = r248_33
            local r248_43 = tostring(r248_41)
            r248_42.CRC32 = r248_43
            r248_42.CpuArch = r248_34
            r248_42.ProcRemote = p248_2
            r248_42.EncMem = r248_40
            local r248_44 = r248_42
            r248_42 = safeJsonSerialize
            r248_43 = r248_44
            r248_42 = r248_42(r248_43)
            r248_10 = r248_42
          end
          if p248_4.FunctionBase
            and r248_18 ~= ""
            and string.find(r248_18, tostring(r248_37.base_addr), 1, true) then
            r248_11 = "FunctionBase"
            r248_9 = true
            local r248_45 = {}
            r248_45.ProcName = p248_0
            r248_45.DLLName = p248_3
            r248_45.TamperType = r248_11
            r248_45.FuncName = r248_31
            r248_45.FuncAddr = r248_33
            r248_45.BaseAddr = r248_37.base_addr
            r248_45.ProcRemote = p248_2
            r248_45.EncMem = r248_40
            local r248_46 = tostring(r248_41)
            r248_45.CRC32 = r248_46
            local r248_47 = r248_45
            r248_45 = safeJsonSerialize
            r248_46 = r248_47
            r248_45 = r248_45(r248_46)
            r248_10 = r248_45
          end
          if p248_4.BadInstruction then
            local r248_48 = mp.x86dasm
            local r248_49 = #r248_39
            local r248_50 = mp.DASM_BREAK_ON_JMP
            local r248_51 = mp.DASM_BREAK_ON_IJMP
            r248_50 = r248_50 + r248_51
            r248_51 = nil
            local r248_52 = r248_48(r248_34, r248_33, r248_39, r248_49, p248_7, r248_33, r248_50)
            if not r248_52 then
              break
            end
            local r248_53, r248_54, r248_55 = pairs(r248_52)
            for r248_56, r248_57 in r248_53, r248_54, r248_55 do
              if p248_6[r248_57.opcode]
                and (r248_57.opcode ~= 51 and r248_57.opcode ~= 49 or r248_57.modrm == 192) then
                r248_11 = "BadInstruction"
                r248_9 = true
                local r248_58 = {}
                r248_58.ProcName = p248_0
                r248_58.DLLName = p248_3
                r248_58.TamperType = r248_11
                r248_58.FuncName = r248_31
                r248_58.FuncAddr = r248_33
                r248_58.Instr = r248_57.opcode
                local r248_59 = tostring(r248_41)
                r248_58.CRC32 = r248_59
                r248_58.CpuArch = r248_34
                r248_58.ProcRemote = p248_2
                r248_58.EncMem = r248_40
                local r248_60 = r248_58
                r248_58 = safeJsonSerialize
                r248_59 = r248_60
                r248_58 = r248_58(r248_59)
                r248_10 = r248_58
                break
              end
            end
          end
          if r248_9 then
            bm.add_related_string(r248_6, r248_10, bm.RelatedStringBMReport)
            TrackPidAndTechnique(p248_1, p248_9,
              string.format("%s_%s_%s_%s", p248_8, r248_12, p248_3, r248_11))
            r248_9 = false
            r248_8 = r248_8 + 1
          end
        end
      end
      if r248_8 > 0 then
        if p248_2 then
          bm.add_related_process(p248_1)
          MpCommon.SetTaintedProcess(p248_1, bm.BM_TAINT_PROTECTVM)
        else
          bm.request_SMS(p248_1, "m")
        end
        local r248_61 = r248_11
        return true, r248_61
      end
      return false
    end
    return false
  end
  return false
end

function is_valid_ip(p249_0)
  if isnull(p249_0) then
    return nil
  end
  return string.find(p249_0, "%d+%.%d+%.%d+%.%d+", 1, false)
end

function extract_urls(p250_0)
  if isnull(p250_0) then
    return {}
  end
  do
    local r250_0 = {}
    local r250_1 = {}
    local r250_2 = {}

    local function r250_3(p251_0)
      p251_0 = string.gsub(p251_0, "[,;%)}%]\\]$", "")
      p251_0 = string.gsub(p251_0, "\\+$", "")
      if not r0_55(p251_0) and not r0_61(p251_0) then
        local r251_0 = string.match
        r251_0 = r251_0(p251_0, "^[hH][tT]+[pP][sS]?://([^/]+)") or string.match(p251_0, "^([^/]+)")
        if r251_0 and not r250_2[r251_0] then
          table.insert(r250_0, p251_0)
          table.insert(r250_1, r251_0)
          r250_2[r251_0] = true
          local r251_1 = string.match(r251_0, "^www%.(.+)")
          if r251_1 then
            r250_2[r251_1] = true
          end
        end
      end
    end

    local r250_4 = p250_0:gsub("[\"']", ""):gsub("%+", ""):gsub("\\", ""):gsub("%s+", "")
    for r250_5 in string.gmatch(p250_0,
      "%-[Rr][Ee][Ss][Tt][Mm][Ee][Tt][Hh][Oo][Dd]%s*['\"]([^'\"]+)['\"]%)?") do
      r250_3(r250_5)
    end
    local r250_6 = false
    for r250_7 in string.gmatch(p250_0, "([hH][tT]+[pP][sS]?://[^%s%\"'<>%(%)]+)") do
      r250_3(r250_7)
      r250_6 = true
    end
    if r250_6 == false then
      for r250_8 in string.gmatch(p250_0, "([%w%-%.]+%.[a-zA-Z][a-zA-Z]+/[^%s%\"'<>,;%)%]}\\]+)") do
        if string.match(r250_8, "^[%w%-%.]+%.[a-zA-Z][a-zA-Z]+/") then
          r250_3(r250_8)
        end
      end
      for r250_9 in string.gmatch(r250_4, '["\']?[%w\\"]+%.[a-zA-Z]+["\']?') do
        local r250_10 = r250_9:gsub("[\\\"']", "")
        if #r250_10 > 6 and r250_10:match("^[%w%-%.]+%.[a-zA-Z]+$") then
          r250_3("http://" .. r250_10)
        end
      end
    end
    local r250_11 = "([^/\\%.vV_%-]%d%d?%d?%.%d%d?%d?%.%d%d?%d?%.%d%d?%d?[^/\\%.vV_%-])" .. "|"
      .. "^(%d%d?%d?%.%d%d?%d?%.%d%d?%d?%.%d%d?%d?[^/\\%.vV_%-])" .. "|"
      .. "([^/\\%.vV_%-]%d%d?%d?%.%d%d?%d?%.%d%d?%d?%.%d%d?%d?)$" .. "|"
      .. "^(%d%d?%d?%.%d%d?%d?%.%d%d?%d?%.%d%d?%d?)$"
    for r250_12 in string.gmatch(p250_0, r250_11) do
      local r250_13 = is_valid_ip(r250_12)
      if r250_13 then
        r250_12 = string.gsub(r250_12, "[,;%)}%]\\]$", "")
        r250_12 = string.gsub(r250_12, "\\+$", "")
        local r250_14 = r0_55
        r250_14 = r250_14(r250_12)
        if not r250_14 and not r250_2[r250_12] then
          table.insert(r250_0, r250_12)
          r250_2[r250_12] = true
        end
      end
    end
    return r250_0, r250_1
  end
end

function ExtractUrlGetReputation(p252_0, p252_1, p252_2, p252_3, p252_4, p252_5, p252_6)
  if p252_0 == nil then
    return nil, nil
  end
  if p252_1 == nil then
    return nil, nil
  end
  p252_2 = p252_2 or false
  p252_3 = p252_3 or 2
  p252_4 = p252_4 or 60
  p252_5 = p252_5 or false
  p252_6 = p252_6 or 2000
  local r252_0 = false
  local r252_1 = {}

  local function r252_2(p253_0, p253_1, p253_2, p253_3)
    local r253_0, r253_1 = pcall(mp.GetUrlReputation, p253_0, p253_1, p253_2, p253_3)
    if r253_0 then
      local r253_2 = r253_1.urls
      for r253_3, r253_4 in ipairs(r253_2) do
        if r253_4.determination == p252_3 and p252_4 <= r253_4.confidence then
          r252_0 = true
        end
      end
      table.insert(r252_1, r253_2)
    end
  end

  local r252_3, r252_4 = extract_urls(p252_0)
  if not isnull(r252_3) and not isnull(r252_4) then
    local r252_5 = r252_4[1]
    local r252_6, r252_7 = r252_3[1], r252_5
    local r252_8 = r252_7:gsub("\\", "/")
    r252_5 = r252_8
    r252_7 = r252_6
    r252_8 = r252_7:gsub("\\", "/")
    r252_6 = r252_8
    if p252_2 then
      local r252_9 = nil
      if not string.match(r252_5, "^(https?)://") then
        local r252_10 = string.match(r252_6, "^(https?)://")
        local r252_11, r252_12, r252_13 = r252_10, "://", r252_5
        r252_5 = r252_11 .. r252_12 .. r252_13
        r252_12 = r252_5
        r252_11 = r252_12.match
        r252_13 = "://([^/]+)"
        r252_11 = r252_11(r252_12, r252_13)
        if is_valid_ip(r252_11) then
          r252_9 = r252_11
        else
          r252_9 = r252_11:match("([^.]+%.[^.]+)$")
        end
        if r252_9 then
          local r252_14 = r252_9
          r252_9 = r252_10 .. "://" .. r252_14
          if r252_5 == r252_9 then
            r252_9 = nil
          end
        end
      end
      if r252_9 then
        local r252_15 = {}
        local r252_16 = r252_9
        r252_15[1] = r252_16
        r252_16 = p252_1
        r252_2(r252_15, r252_16, p252_5, p252_6)
      end
      if r252_5 ~= r252_6 then
        local r252_17 = r252_2
        local r252_18 = {}
        local r252_19 = r252_5
        r252_18[1] = r252_19
        r252_19 = p252_1
        r252_17(r252_18, r252_19, p252_5, p252_6)
      end
    end
    r252_8 = r252_2
    local r252_20 = {}
    local r252_21 = r252_6
    r252_20[1] = r252_21
    r252_21 = p252_1
    r252_8(r252_20, r252_21, p252_5, p252_6)
    r252_8 = r252_0
    r252_20 = r252_1
    return r252_8, r252_20
  end
  return nil, nil
end

function IsNoisyWebProc()
  local r254_0 = string.lower(bm.get_imagepath())
  if r254_0
    and (string.find(r254_0, "\\crowdcrawlerworker.exe", 1, true)
      or string.find(r254_0, "\\search_engine_ranker.exe", 1, true)
      or string.find(r254_0, "\\searchenginedata.exe", 1, true)
      or string.find(r254_0, "\\net_updater32.exe", 1, true)
      or string.find(r254_0, "\\themaposter.exe", 1, true)
      or string.find(r254_0, "\\blackhatseo.exe", 1, true)
      or string.find(r254_0, "\\maw-aio.exe", 1, true)
      or string.find(r254_0, "\\webcontact.exe", 1, true)
      or string.find(r254_0, "\\sitecrawller.exe", 1, true)
      or string.find(r254_0, "\\sidcraker.exe", 1, true)
      or string.find(r254_0, "\\sidwpcraker.exe", 1, true)
      or string.find(r254_0, "\\wp-brute.exe", 1, true)
      or string.find(r254_0, "\\wp-cracker-v2.exe", 1, true)
      or string.find(r254_0, "\\besacrawler.exe", 1, true)
      or string.find(r254_0, "\\cymulate.agent.service.exe", 1, true)
      or string.find(r254_0, "\\cymulate.agent.executor.exe", 1, true)
      or string.find(r254_0, "\\cmscheckerv3.exe", 1, true)
      or string.find(r254_0, "\\honeygain.exe", 1, true)) then
    return true
  end
  return false
end

function IsUriKnownHostname(p255_0)
  if p255_0 ~= nil and p255_0 ~= "" then
    local r255_0 = {
      ".microsoftonline.", ".office365.com", ".outlook.com", ".microsoft.com", ".visualstudio.com",
      ".windows.net", ".msftauth.net", ".msft.net", "aadcdn.ms", ".live.com", ".office.com",
      ".office.net", ".azure.com", ".azure.net", ".azurewebsites.net", ".azureedge.net",
      ".microsoftazuread-sso.com", ".osdinfra.net", ".xboxlive.com", ".skype.com", ".lync.com",
      ".sharepoint.com", ".msappproxy.net", ".powershellgallery.com", ".google.com", ".intel.com",
      ".godaddy.com", ".svc.cloud.microsoft", ".sharepoint-df.com", ".pushnp.svc.ms",
      ".wns.windows.com", ".msedge.net", ".msn.com", ".microsoft.ghe.com", ".msft.ghe.com",
      "mcp.eng.ms", "windowsupdate.com", ".githubcopilot.com", ".anthropic.com", "chatgpt.com",
      "opencode.ai", "claude.ai", "youtube.com", ".digicert.com", ".digicert.cn", ".globalsign.com",
      ".verisign.com", ".ssl.com", ".comodoca.com", ".usertrust.com", ".sectigo.com", ".entrust.net",
      ".symcb.com", ".symcd.com", ".pki.goog", ".geotrust.com", ".lencr.org", ".identrust.com",
      ".thawte.com", ".cfca.com.cn", "ocsp-certum.com", ".adobe.com", ".adobe.io", ".goskope.com",
      ".sentinelone.net", ".rapid7.com", ".checkpoint.com", ".symantec.com", "qualys.eu",
      "qualys.com", "n-able.com", "acronis.com", "managed-protection.com", "gonitro.com",
      ".demonware.net", ".activision.com", ".hangame.com", ".installeranalytics.com", "://adc.com",
      "://maven.scm.adc.com"
    }
    local r255_1 = p255_0:lower()
    for r255_2, r255_3 in ipairs(r255_0) do
      if r255_1:find(r255_3, 1, true) then
        return true
      end
    end
    return false
  end
  return false
end

function getSessionInfo(p256_0, p256_1)
  local r256_0 = {}
  r256_0.SigName = p256_1
  local r256_1 = string.lower(mp.GetProcessCommandLine(p256_0))
  if r256_1 ~= nil then
    r256_0.cmdline = r256_1
  end
  local r256_2, r256_3 = pcall(MpCommon.QuerySessionInformation, p256_0, MpCommon.WTSIsRemoteSession)
  r256_3 = r256_2 and r256_3 or "FALSE"
  r256_0.isRemote = tostring(r256_3)
  local r256_4, r256_5 = pcall(MpCommon.QuerySessionInformation, p256_0, MpCommon.WTSDomainName)
  if r256_4 and r256_5 and r256_5 ~= "" then
    local r256_6 = scrubData(r256_5)
    r256_0.DomainName = tostring(r256_6)
  end
  local r256_7, r256_8 = pcall(MpCommon.QuerySessionInformation, p256_0, MpCommon.WTSUserName)
  if r256_7 and r256_8 and r256_8 ~= "" then
    local r256_9 = scrubData(r256_8)
    r256_0.UserName = tostring(r256_9)
  end
  local r256_10, r256_11 = pcall(MpCommon.QuerySessionInformation, p256_0, MpCommon.WTSClientAddress)
  if r256_10 and r256_11 and r256_11 ~= "" then
    local r256_12 = scrubData(r256_11)
    r256_0.IP = tostring(r256_12)
  end
  local r256_13, r256_14 = pcall(MpCommon.QuerySessionInformation, p256_0, MpCommon.WTSClientName)
  if r256_13 and r256_14 and r256_14 ~= "" then
    local r256_15 = scrubData(r256_14)
    r256_0.ClientName = tostring(r256_15)
  end
  return r256_0
end

local function r0_72(p257_0, p257_1)
  local r257_0, r257_1 = pcall(bm.ReadProcMem, p257_0, p257_1)
  if r257_0 then
    if r257_1 == nil then
      return nil
    end
    if #r257_1 < p257_1 then
      return nil
    end
    return r257_1
  end
  return nil
end

function getCWD_BM()
  local r258_0, r258_1, r258_2, r258_3 = 0, 0, 0, 0
  local r258_4 = bm.GetPEBInfo()
  if r258_4 == nil then
    return nil
  end
  if r258_4.PEBAddr ~= nil and r258_4.PEBAddr ~= 0 then
    if r258_4.ProcArch == mp.SMS_PROC_ARCH_X64 then
      r258_0, r258_1, r258_2, r258_3 = 32, 56, 64, 8
    else
      if r258_4.ProcArch ~= mp.SMS_PROC_ARCH_X32 then
        return nil
      end
      r258_0, r258_1, r258_2, r258_3 = 16, 36, 40, 4
    end
    local r258_5 = r258_4.PEBAddr
    if r258_5 ~= nil and r258_5 ~= 0 then
      local r258_6 = r0_72(r258_5 + r258_0, r258_3)
      if r258_6 == nil then
        return nil
      end
      local r258_7
      if r258_4.ProcArch == mp.SMS_PROC_ARCH_X64 then
        r258_7 = mp.readu_u64(r258_6, 1)
      elseif r258_4.ProcArch == mp.SMS_PROC_ARCH_X32 then
        r258_7 = mp.readu_u32(r258_6, 1)
      else
        r258_7 = 0
      end
      if r258_7 ~= nil and r258_7 ~= 0 then
        local r258_8 = r0_72(r258_7 + r258_1, 2)
        if r258_8 == nil then
          return nil
        end
        local r258_9 = r0_72(r258_7 + r258_2, r258_3)
        if r258_9 == nil then
          return nil
        end
        local r258_10 = mp.readu_u16(r258_8, 1)
        if r258_10 == nil then
          return nil
        end
        if r258_10 == 0 then
          return nil
        end
        local r258_11
        if r258_4.ProcArch == mp.SMS_PROC_ARCH_X64 then
          r258_11 = mp.readu_u64(r258_9, 1)
        elseif r258_4.ProcArch == mp.SMS_PROC_ARCH_X32 then
          r258_11 = mp.readu_u32(r258_9, 1)
        else
          r258_11 = 0
        end
        if r258_11 ~= nil and r258_11 ~= 0 then
          local r258_12 = r0_72(r258_11, r258_10)
          if r258_12 == nil then
            return nil
          end
          local r258_13, r258_14 = pcall(mp.utf16to8, r258_12 .. "\000\000")
          if r258_13 then
            if r258_14 == nil then
              return nil
            end
            return r258_14
          end
          return nil
        end
        return nil
      end
      return nil
    end
    return nil
  end
  return nil
end

function extractTaskCommandArgs(p259_0)
  if type(p259_0) == "string" and p259_0 ~= "" then
    local r259_0 = p259_0:match("<Actions%f[%s>][^>]*>(.-)</Actions%s*>")
    if r259_0 then
      local r259_1 = r259_0:match("<Exec%f[%s>][^>]*>(.-)</Exec%s*>")
      if r259_1 then
        local r259_2 = r259_1:match("<Command%s*>(.-)</Command%s*>")
        r259_2 = r259_2 or r259_1:find("<Command%s*/>") and "" or r259_2
        if r259_2 then
          local r259_3 = r259_1:match("<Arguments%s*>(.-)</Arguments%s*>") or ""
          local r259_4 = r259_2
          if r259_3 ~= "" then
            if r259_2 == "" then
              r259_4 = r259_3
            else
              r259_4 = r259_2 .. " " .. r259_3 or r259_3
            end
          end
          return r259_4, r259_2, r259_3
        end
        return nil, nil, nil
      end
      return nil, nil, nil
    end
    return nil, nil, nil
  end
  return nil, nil, nil
end
