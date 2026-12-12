-- Threat: !InfrastructureShared
-- Name: WebContainment
-- Type: 1
-- Includes: LuaFuncHelper, AppomalyHelpers, Path

function Infrastructure_IsAIAttackAttribute(l_1_0)
  local l_1_1 = {
    "artex",
    
    "webshell",
    "offsecai",
    "supsaspx.z!mtb"
  }
  return Contains_any_caseinsenstive(l_1_0, l_1_1)
end

local function l_0_0(l_2_0)
  if type(l_2_0) ~= "string" or l_2_0 == "" then
    return nil
  end
  l_2_0 = l_2_0:gsub("/", "\\")
  if l_2_0:sub(1, 4) == "\\??\\" then
    l_2_0 = l_2_0:sub(5)
  end
  l_2_0 = normalize_path(l_2_0)
  if not l_2_0 then
    return nil
  end
  if l_2_0:sub(1, 4) == "unc\\" then
    l_2_0 = "\\\\" .. l_2_0:sub(5)
  end
  local l_2_1, l_2_2 = l_2_0:match("^(%a:\\)(.*)$")
  if not l_2_1 then
    l_2_1, l_2_2 = l_2_0:match("^(\\\\[^\\]+\\[^\\]+\\)(.*)$")
  end
  if not l_2_1 then
    return nil
  end
  local l_2_3 = {}
  for l_2_4 in l_2_2:gmatch("[^\\]+") do
    if l_2_4 == ".." then
      if not next(l_2_3) then
        return nil
      end
      table.remove(l_2_3)
    elseif l_2_4 ~= "." then
      l_2_3[#l_2_3 + 1] = l_2_4
    end
  end
  return l_2_1 .. table.concat(l_2_3, "\\")
end

function Infrastructure_RecordWebContainmentSeed(l_3_0, l_3_1, l_3_2)
  local l_3_3 = {
    ["trojan:script/webshellz.a!mtb"] = "Page",
    ["trojan:script/webshellz.b!mtb"] = "Page",
    ["trojan:win32/webshellz.b!mtb"] = "Page",
    ["trojan:win32/webshellz.c!mtb"] = "Page",
    ["offsecai.z!mtb"] = "Page",
    ["trojan:win32/suspautomatediisactivity.a"] = "ProcessOnly",
    ["trojan:script/aillmsectionrecon.a"] = "ProcessOnly",
    ["trojan:win32/aipscredandstage.a"] = "ProcessOnly",
    ["trojan:win32/aipsdropandexfil.a"] = "ProcessOnly",
    ["trojan:win32/aiserverlolbinexec.a"] = "ProcessOnly",
    ["trojan:win32/aiwebtoolrelaystage.a"] = "ProcessOnly",
    ["trojan:win32/airemoteschtaskspssystem.a"] = "ProcessOnly",
    ["trojan:win32/aiserverdecodeandsql.a"] = "ProcessOnly",
    ["backdoor:win32/exchgreflectiveassembly.a!suspassembly"] = "ProcessOnly",
    ["behavior:win32/followwebshell.a"] = "Page",
    ["behavior:win32/followwebshell.f"] = "ProcessOnly",
    ["behavior/followwebshell.a!webshell"] = "Page",
    ["behavior/followwebshell.f!webshell"] = "Page",
    ["behavior/followwebshell.n!webshell"] = "CandidatePage",
    ["behavior:win32/artexpagedrop.a!webshell"] = "Page",
    ["behavior:win32/artexforkaspnetcompile.a"] = "CompilationArtifact",
    ["behavior:win32/artexforktask.a"] = "ProcessOnly",
    ["behavior:win32/webshellpsdecode.a!mtb"] = "ProcessOnly",
    ["behavior:win32/supsaspx.z!mtb"] = "Page",
    ["backdoor:js/potentialwebshell"] = "Page",
    ["behavior:win32/webshellcertutildrop.a"] = "Page",
    ["backdoor:asp/artexaspxshell.a"] = "Page"
  }
  local l_3_4 = {}
  local l_3_5 = false
  local l_3_6
  local l_3_7 = 0
  local l_3_8 = false
  local l_3_9 = false
  for l_3_10, l_3_11 in ipairs(l_3_0) do
    local l_3_12 = string.lower(l_3_11):gsub("^!?#", "")
    local l_3_13 = l_3_12:gsub("^bm:[^:]+:", ""):gsub("^!?#", ""):gsub("^detection:", ""):gsub("^alf:", ""):gsub("^slf:", ""):gsub("^tel:", ""):gsub("^script:", ""):gsub("^scpt:", "")
    local l_3_15 = l_3_3[l_3_13] ~= nil or Infrastructure_IsAIAttackAttribute(l_3_11)
    if l_3_15 or string.find(l_3_12, "webshell", 1, true) then
      local l_3_16 = "Attribute"
      local l_3_17 = 5
      if l_3_12:match("^detection:") or l_3_12:match("^bm:threat:") then
        l_3_16, l_3_17 = "Detection", 100
      elseif l_3_12:match("^slf:") then
        l_3_16, l_3_17 = "SyncLowfi", 20
      elseif l_3_12:match("^alf:") or l_3_12:match("^bm:lowfi:") then
        l_3_16, l_3_17 = "Lowfi", 10
      elseif l_3_12:match("^tel:") then
        l_3_16, l_3_17 = "Telemetry", 5
      end
      local l_3_18 = l_3_2 and "ProcessOnly" or l_3_3[l_3_13] or "Page"
      if l_3_18 == "CandidatePage" and 2 < l_3_17 then
        l_3_17 = 2
      end
      l_3_4[#l_3_4 + 1] = {
        Name = l_3_11,
        Kind = l_3_16,
        Weight = l_3_17,
        Primary = l_3_15,
        PathRole = l_3_18
      }
      l_3_5 = l_3_5 or l_3_15
      l_3_9 = l_3_9 or l_3_15 and l_3_16 == "Detection"
      l_3_8 = l_3_8 or l_3_15 and l_3_18 == "Page"
      if l_3_7 < l_3_17 then
        l_3_7, l_3_6 = l_3_17, l_3_11
      end
    end
  end
  if not l_3_5 then
    return false
  end
  local l_3_19 = l_0_0(l_3_1)
  local l_3_20 = l_3_19 and l_3_19:match("%.([%w]+)$")
  local l_3_21 = {
    asp = true,
    aspx = true,
    ashx = true,
    asmx = true,
    axd = true,
    cshtml = true,
    vbhtml = true,
    jsp = true,
    jspx = true,
    jspf = true,
    php = true,
    php3 = true,
    php4 = true,
    php5 = true,
    php7 = true,
    php8 = true,
    phtml = true
  }
  local l_3_22 = GetCurrentPPID()
  local l_3_23 = add_parents_mp()
  local l_3_24
  if l_3_23 and l_3_23[1] then
    l_3_24 = l_0_0(l_3_23[1].ImagePath)
  end
  local l_3_25 = l_3_9 and "AIBlocked" or "AIDetectionAll"
  local l_3_27 = {
    Attributes = l_3_4,
    Score = l_3_7,
    ObservedAt = MpCommon.GetCurrentTimeT(),
    Queue = l_3_25,
    FilePath = l_3_19,
    Directory = l_3_19 and l_3_19:match("^(.*\\)[^\\]+$"),
    DirectoryEligible = l_3_8 and l_3_21[l_3_20] == true,
    ProcessId = l_3_22,
    ProcessPath = l_3_24,
    ProcessName = l_3_24 and l_3_24:match("([^\\]+)$"),
    Parents = l_3_23 or {},
    ProcessContext = l_3_24 and "Available" or "Unavailable"
  }
  local l_3_28 = safeJsonSerialize(l_3_27)
  if type(l_3_28) ~= "string" or l_3_28 == "" then
    return false
  end
  local l_3_29 = (l_3_19 or "") .. "|" .. (l_3_22 or "") .. "|" .. l_3_6
  return AppendToRollingQueue(l_3_25, l_3_29, l_3_28, 259200, 100, 1)
end

function Infrastructure_IsWebServerProcess(l_4_0, l_4_1)
  if type(l_4_0) ~= "string" then
    return false
  end
  local l_4_2 = string.lower(l_4_0):match("([^\\]+)$")
  if l_4_2 == "w3wp.exe" or l_4_2 == "sqlservr.exe" or l_4_2 == "httpd.exe" or l_4_2 == "apache.exe" or l_4_2 == "tomcat.exe" or l_4_2 and l_4_2:match("^tomcat%d+%.exe$") then
    return true
  end
  if l_4_2 == "java.exe" or l_4_2 == "javaw.exe" then
    local l_4_3 = mp.GetProcessCommandLine(l_4_1)
    if l_4_3 then
      l_4_3 = string.lower(l_4_3)
      return string.find(l_4_3, "-dcatalina.", 1, true) ~= nil or string.find(l_4_3, "org.apache.catalina.startup.bootstrap", 1, true) ~= nil
    end
  end
  return false
end

function Infrastructure_FindWebServerAncestor(l_5_0, l_5_1)
  local l_5_2 = {}
  while l_5_0 and l_5_1 and not l_5_2[l_5_1] do
    l_5_2[l_5_1] = true
    if Infrastructure_IsWebServerProcess(l_5_0, l_5_1) then
      return l_5_0, l_5_1
    end
    local l_5_3 = mp.GetParentProcInfo(l_5_1)
    if not l_5_3 then
      break
    end
    l_5_0 = l_5_3.image_path
    l_5_1 = l_5_3.ppid
  end
  return nil, nil
end

function Infrastructure_GetRecentAISeeds()
  local l_6_0 = {}
  local l_6_1 = 0
  for l_6_2, l_6_3 in ipairs({
    "AIBlocked",
    "AIDetectionAll"
  }) do
    local l_6_4 = GetRollingQueueAsHashTable(l_6_3)
    for l_6_5, l_6_6 in pairs(l_6_4 or {}) do
      if type(l_6_6) == "string" then
        local l_6_7 = safeJsonDeserialize(l_6_6)
        if type(l_6_7) == "table" and type(l_6_7.Score) == "number" and type(l_6_7.Attributes) == "table" and next(l_6_7.Attributes) then
          l_6_0[#l_6_0 + 1] = l_6_7
          if l_6_1 < l_6_7.Score then
            l_6_1 = l_6_7.Score
          end
        end
      end
    end
  end
  return l_6_0, l_6_1
end

function Infrastructure_GetWebContainmentSeeds(l_7_0)
  local l_7_1 = l_0_0(l_7_0)
  local l_7_2 = l_7_1 and l_7_1:match("^(.*\\)[^\\]+$")
  local l_7_3 = {}
  local l_7_4 = 0
  local l_7_5 = false
  if not l_7_2 then
    return l_7_3, l_7_4, l_7_1
  end
  local l_7_6 = Infrastructure_GetRecentAISeeds()
  for l_7_7, l_7_8 in ipairs(l_7_6) do
    if l_7_8.Directory == l_7_2 and type(l_7_8.FilePath) == "string" then
      l_7_3[#l_7_3 + 1] = l_7_8
      if l_7_4 < l_7_8.Score then
        l_7_4 = l_7_8.Score
      end
      l_7_5 = l_7_5 or l_7_8.DirectoryEligible == true
    end
  end
  if not l_7_5 then
    return {}, 0, l_7_1
  end
  return l_7_3, l_7_4, l_7_1
end
