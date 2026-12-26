-- Threat: !InfrastructureShared
-- Name: WebContainment
-- Type: 1
-- Includes: LuaFuncHelper, AppomalyHelpers, Path

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local function r0_0(p1_0)
  return p1_0 == "asp"
    or p1_0 == "aspx"
    or p1_0 == "ashx"
    or p1_0 == "asmx"
    or p1_0 == "axd"
    or p1_0 == "cshtml"
    or p1_0 == "vbhtml"
    or p1_0 == "jsp"
    or p1_0 == "jspx"
    or p1_0 == "jspf"
    or p1_0 == "php"
    or p1_0 == "php3"
    or p1_0 == "php4"
    or p1_0 == "php5"
    or p1_0 == "php7"
    or p1_0 == "php8"
    or p1_0 == "phtml"
end

function Infrastructure_IsAIAttackAttribute(p2_0)
  local r2_0 = {
    "artex", "webshell", "offsecai", "supsaspx.z!mtb", "iismemleak", "iisnemes", "numberedwebpage"
  }
  return Contains_any_caseinsenstive(p2_0, r2_0)
end

local function r0_1(p3_0)
  if type(p3_0) == "string" and p3_0 ~= "" then
    local r3_0 = p3_0:gsub("/", "\\")
    p3_0 = r3_0
    local r3_1 = p3_0
    r3_0 = r3_1.sub
    r3_0 = r3_0(r3_1, 1, 4)
    if r3_0 == "\\??\\" then
      p3_0 = p3_0:sub(5)
    end
    local r3_2 = normalize_path(p3_0)
    p3_0 = r3_2
    if p3_0 then
      local r3_3 = p3_0
      local r3_4 = r3_3.sub
      if r3_4(r3_3, 1, 4) == "unc\\" then
        p3_0 = "\\\\" .. p3_0:sub(5)
      end
      local r3_5, r3_6 = p3_0:match("^(%a:\\)(.*)$")
      if r3_5 then
        r3_4, r3_3 = r3_5, r3_6
      else
        local r3_7, r3_8 = p3_0:match("^(\\\\[^\\]+\\[^\\]+\\)(.*)$")
        r3_4, r3_3 = r3_7, r3_8
      end
      if r3_4 then
        local r3_9 = {}
        for r3_10 in r3_3:gmatch("[^\\]+") do
          if r3_10 == ".." then
            if not next(r3_9) then
              return nil
            end
            table.remove(r3_9)
          elseif r3_10 ~= "." then
            r3_9[#r3_9 + 1] = r3_10
          end
        end
        return r3_4 .. table.concat(r3_9, "\\")
      end
      return nil
    end
    return nil
  end
  return nil
end

local function r0_2(p4_0)
  return p4_0:lower():gsub("^!?#", ""):gsub("^bm:[^:]+:", ""):gsub("^!?#", ""):gsub("^detection:",
    ""):gsub("^alf:", ""):gsub("^slf:", ""):gsub("^tel:", ""):gsub("^script:", ""):gsub("^scpt:", "")
end

local function r0_3(p5_0)
  return {}, p5_0
end

function Infrastructure_QueryServerContainmentDetectionSeeds(p6_0)
  if type(p6_0) == "table" then
    local r6_0 = {
      WindowSeconds = true, FilePath = true, Directory = true, ProcessId = true,
      DetectionName = true, DirectoryEligible = true
    }
    for r6_1 in pairs(p6_0) do
      if not r6_0[r6_1] then
        return r0_3("Unknown filter: " .. tostring(r6_1))
      end
    end
    local r6_2 = p6_0.WindowSeconds
    if type(r6_2) == "number" and r6_2 > 0 and r6_2 <= 86400 then
      for r6_3, r6_4 in ipairs({ "FilePath", "Directory", "ProcessId", "DetectionName" }) do
        if p6_0[r6_4] ~= nil and (type(p6_0[r6_4]) ~= "string" or p6_0[r6_4] == "") then
          return r0_3(r6_4 .. " must be a nonempty string")
        end
      end
      if p6_0.ProcessId and not p6_0.ProcessId:match("^pid:%d+,ProcessStart:%d+") then
        return r0_3("ProcessId must be a full process-instance ID")
      end
      if p6_0.DirectoryEligible ~= nil and type(p6_0.DirectoryEligible) ~= "boolean" then
        return r0_3("DirectoryEligible must be a boolean")
      end
      local r6_5 = p6_0.FilePath and r0_1(p6_0.FilePath)
      local r6_6 = p6_0.Directory and r0_1(p6_0.Directory .. "\\")
      if p6_0.FilePath and not r6_5 then
        return r0_3("FilePath must be an absolute Windows path")
      end
      if p6_0.Directory and not r6_6 then
        return r0_3("Directory must be an absolute Windows path")
      end
      r6_6 = r6_6 and r6_6:gsub("\\+$", "") .. "\\"
      local r6_7 = p6_0.DetectionName and r0_2(p6_0.DetectionName)
      if r6_7 == "" then
        return r0_3("DetectionName must include a detection name")
      end
      local r6_8 = "ServerContainmentDetectionSeeds"
      local r6_9, r6_10 = pcall(MpCommon.RollingQueueQuery, r6_8)
      if r6_9 then
        if r6_10 == nil then
          return {}
        end
        if type(r6_10) == "table" then
          local r6_11 = MpCommon.GetCurrentTimeT()
          local r6_12 = {}
          for r6_13, r6_14 in ipairs(r6_10) do
            if type(r6_14) ~= "table"
              or type(r6_14.key) ~= "string"
              or type(r6_14.value) ~= "string" then
              return r0_3("Malformed queue entry")
            end
            local r6_15 = safeJsonDeserialize(r6_14.value)
            if type(r6_15) ~= "table"
              or type(r6_15.Score) ~= "number"
              or type(r6_15.ObservedAt) ~= "number"
              or type(r6_15.Attributes) ~= "table"
              or not next(r6_15.Attributes) then
              return r0_3("Malformed detection seed")
            end
            if r6_15.ObservedAt <= r6_11 and r6_11 - r6_15.ObservedAt < r6_2 then
              local r6_16 = r0_1(r6_15.FilePath)
              local r6_17 = r6_16 and r6_16:match("^(.*\\)[^\\]+$")
              local r6_18 = r6_7 == nil
              local r6_19
              if r6_7 then
                local r6_20, r6_21, r6_22 = ipairs(r6_15.Attributes)
                r6_19 = r6_18
                for r6_23, r6_24 in r6_20, r6_21, r6_22 do
                  if type(r6_24) == "table"
                    and r6_24.Kind == "Detection"
                    and type(r6_24.Name) == "string"
                    and r0_2(r6_24.Name) == r6_7 then
                    r6_19 = true
                    break
                  end
                end
              else
                r6_19 = r6_18
              end
              if (not r6_5 or r6_16 == r6_5)
                and (not r6_6 or r6_17 == r6_6)
                and (not p6_0.ProcessId or r6_15.ProcessId == p6_0.ProcessId)
                and (p6_0.DirectoryEligible == nil
                  or r6_15.DirectoryEligible == p6_0.DirectoryEligible)
                and r6_19 then
                r6_15.QueueKey = r6_14.key
                r6_15.Queue = r6_8
                r6_12[#r6_12 + 1] = r6_15
              end
            end
          end
          table.sort(r6_12,
            function(p7_0, p7_1)
              if p7_0.ObservedAt == p7_1.ObservedAt then
                return p7_0.QueueKey < p7_1.QueueKey
              end
              local r7_0 = p7_0.ObservedAt > p7_1.ObservedAt
              return r7_0
            end)
          return r6_12
        end
        return r0_3("Invalid queue response")
      end
      return r0_3("Queue lookup failed: " .. tostring(r6_10))
    end
    return r0_3("WindowSeconds must be greater than zero and at most 86400")
  end
  return r0_3("Expected a query table")
end

function Infrastructure_HasServerContainmentDetectionSeeds(p8_0)
  local r8_0, r8_1 = Infrastructure_QueryServerContainmentDetectionSeeds(p8_0)
  if r8_1 then
    return nil, r8_1
  end
  return next(r8_0) ~= nil
end

function Infrastructure_GetServerContainmentProcessSeeds(p9_0, p9_1, p9_2)
  if type(p9_0) == "string" and p9_0 ~= "" then
    if type(p9_1) == "number" and p9_1 > 0 and p9_1 <= 86400 then
      if p9_2 ~= nil and type(p9_2) ~= "boolean" then
        return {}, 0, "Invalid concrete-only flag"
      end
      local r9_0, r9_1
      if p9_2 then
        local r9_2, r9_3 = Infrastructure_QueryServerContainmentDetectionSeeds({
            WindowSeconds = p9_1
          })
        r9_0, r9_1 = r9_2, r9_3
      else
        local r9_4, r9_5 = pcall(Infrastructure_GetRecentAISeeds)
        r9_0 = r9_5
        if not r9_4 then
          local r9_6 = {}
          return r9_6, 0, "Queue lookup failed: " .. tostring(r9_0)
        end
        r9_1 = nil
      end
      if r9_1 then
        local r9_7 = {}
        local r9_8 = r9_1
        return r9_7, 0, r9_8
      end
      if next(r9_0) then
        local r9_9 = {}
        for r9_10 = 1, 16 do
          if not p9_0 then
            break
          end
          if r9_9[p9_0] then
            break
          end
          if type(p9_0) ~= "string" or p9_0 == "" then
            return {}, 0, "Invalid ancestor process-instance ID"
          end
          r9_9[p9_0] = true
          local r9_11, r9_12 = pcall(mp.GetParentProcInfo, p9_0)
          if not r9_11 then
            local r9_13 = {}
            return r9_13, 0, "Parent lookup failed: " .. tostring(r9_12)
          end
          if r9_12 == nil then
            break
          end
          if type(r9_12) ~= "table" then
            return {}, 0, "Invalid parent process information"
          end
          p9_0 = r9_12.ppid
        end
        local r9_14 = {}
        local r9_15 = 0
        local r9_16 = MpCommon.GetCurrentTimeT()
        for r9_17, r9_18 in ipairs(r9_0) do
          if r9_9[r9_18.ProcessId] and r9_18.ObservedAt <= r9_16 and r9_16 - r9_18.ObservedAt < p9_1 then
            r9_14[#r9_14 + 1] = r9_18
            if r9_18.Score > r9_15 then
              r9_15 = r9_18.Score
            end
          end
        end
        return r9_14, r9_15
      end
      return {}, 0
    end
    return {}, 0, "WindowSeconds must be greater than zero and at most 86400"
  end
  return {}, 0, "Missing process-instance ID"
end

function Infrastructure_MatchServerContainmentWebDrop(p10_0, p10_1, p10_2)
  local r10_0, r10_1
  local r10_2 = r0_1(p10_0)
  if r10_2 then
    local r10_3 = r10_2:match("%.([%w]+)$")
    if r0_0(r10_3) then
      if type(p10_1) == "string" and p10_1:match("^pid:%d+,ProcessStart:%d+$") then
        p10_2 = p10_2 == nil and 3600 or p10_2
        local r10_4, r10_5 = Infrastructure_QueryServerContainmentDetectionSeeds({
            WindowSeconds = p10_2, ProcessId = p10_1
          })
        if r10_5 then
          return false, {}, r10_5
        end
        local r10_6 = r10_2:match("^(.*\\)[^\\]+$")
        local r10_7 = {}
        for r10_8, r10_9 in ipairs(r10_4) do
          local r10_10, r10_11, r10_12 = ipairs(r10_9.Attributes)
          r10_0, r10_1 = false, false
          for r10_13, r10_14 in r10_10, r10_11, r10_12 do
            if type(r10_14) == "table"
              and r10_14.Kind == "Detection"
              and type(r10_14.Name) == "string" then
              r10_0 = true
              local r10_15 = r10_14.Name
              r10_15 = r10_15:lower()
              r10_15 = r10_15:gsub("^!?#", "")
              local r10_16 = r10_9.DirectoryEligible
              r10_16 = r10_16 ~= true
                and (r10_9.FilePath == nil or r10_14.PathRole == "ProcessOnly")
              if r10_16 and (r10_15:match("^bm:threat:") or r0_2(r10_15):match("^behavior[:/]")) then
                r10_1 = true
              end
            end
          end
          r10_10 = {}
          r10_11 = r0_1(r10_9.FilePath)
          if r10_0
            and r10_9.DirectoryEligible == true
            and r10_11
            and r10_11:match("^(.*\\)[^\\]+$") == r10_6
            and r10_11:match("%.([%w]+)$") == r10_3 then
            r10_10[#r10_10 + 1] = "SameDirectoryAndProcess"
          end
          if r10_1 then
            r10_10[#r10_10 + 1] = "BehavioralDetectionAndProcess"
          end
          if next(r10_10) then
            r10_7[#r10_7 + 1] = { Reasons = r10_10, Seed = r10_9 }
          end
        end
        if next(r10_7) then
          return true, {
            WindowSeconds = p10_2, WouldBlockFile = r10_2, Directory = r10_6, ProcessId = p10_1,
            SeedEvidence = r10_7
          }
        end
        return false, {}
      end
      return false, {}, "Expected a full dropper process-instance ID"
    end
    return false, {}
  end
  return false, {}, "Expected an absolute dropped-file path"
end

function Infrastructure_RecordWebContainmentSeed(p11_0, p11_1, p11_2)
  local r11_0, r11_1, r11_2, r11_3, r11_4
  local r11_5 = r0_1(p11_1)
  local r11_6 = r11_5 and r11_5:match("%.([%w]+)$")
  local r11_7 = {
    ["trojan:script/webshellz.a!mtb"] = "Page", ["trojan:script/webshellz.b!mtb"] = "Page",
    ["trojan:win32/webshellz.b!mtb"] = "Page", ["trojan:win32/webshellz.c!mtb"] = "Page",
    ["offsecai.z!mtb"] = "Page", ["trojan:win32/suspautomatediisactivity.a"] = "ProcessOnly",
    ["trojan:win32/suspw3wpsrv.a"] = "ProcessOnly",
    ["trojan:script/aillmsectionrecon.a"] = "ProcessOnly",
    ["trojan:win32/aipscredandstage.a"] = "ProcessOnly",
    ["trojan:win32/aipsdropandexfil.a"] = "ProcessOnly",
    ["trojan:win32/aiserverlolbinexec.a"] = "ProcessOnly",
    ["trojan:win32/aiwebtoolrelaystage.a"] = "ProcessOnly",
    ["trojan:win32/airemoteschtaskspssystem.a"] = "ProcessOnly",
    ["trojan:win32/aiserverdecodeandsql.a"] = "ProcessOnly",
    ["backdoor:win32/exchgreflectiveassembly.a!suspassembly"] = "ProcessOnly",
    ["behavior:win32/suspreconfromiis.b"] = "ProcessOnly",
    ["behavior:win32/followwebshell.a"] = "Page",
    ["behavior:win32/followwebshell.f"] = "ProcessOnly",
    ["behavior/followwebshell.a!webshell"] = "Page", ["behavior/followwebshell.f!webshell"] = "Page",
    ["behavior/followwebshell.n!webshell"] = "CandidatePage",
    ["behavior:win32/artexpagedrop.a!webshell"] = "Page",
    ["behavior:win32/artexforkaspnetcompile.a"] = "CompilationArtifact",
    ["behavior:win32/artexforktask.a"] = "ProcessOnly",
    ["behavior:win32/webshellpsdecode.a!mtb"] = "ProcessOnly",
    ["behavior:win32/supsaspx.z!mtb"] = "Page", ["backdoor:js/potentialwebshell"] = "Page",
    ["behavior:win32/webshellcertutildrop.a"] = "Page", ["backdoor:asp/artexaspxshell.a"] = "Page"
  }
  local r11_8 = {}
  local r11_9, r11_10, r11_11 = false, nil, 0
  r11_0, r11_1, r11_2 = ipairs(p11_0)
  r11_3, r11_4 = false, false
  for r11_12, r11_13 in r11_0, r11_1, r11_2 do
    local r11_14 = string.lower(r11_13):gsub("^!?#", "")
    local r11_15 = r0_2(r11_13)
    local r11_16 = r11_7[r11_15] ~= nil or Infrastructure_IsAIAttackAttribute(r11_13)
    local r11_17
    local r11_18 = not p11_2 and r0_0(r11_6)
    if r11_18 then
      r11_17 = r11_14:match("^detection:") ~= nil
    else
      r11_17 = r11_18
    end
    local r11_19 = r11_15
    local r11_20 = r11_19.match
    r11_20 = r11_20(r11_19, "!#?[ws]contain$") or r11_15:match("^behavior:win32/postcompromiseweb")
    r11_19 = r11_16 or r11_17
    if not r11_20 and (r11_19 or string.find(r11_14, "webshell", 1, true)) then
      local r11_21, r11_22, r11_23 = "Attribute", 5, r11_14
      if r11_23:match("^detection:") or r11_14:match("^bm:threat:") then
        r11_21, r11_22 = "Detection", 100
      else
        local r11_24 = r11_14
        if r11_24:match("^slf:") then
          r11_21, r11_22 = "SyncLowfi", 20
        else
          r11_24 = r11_14
          if r11_24:match("^alf:") or r11_14:match("^bm:lowfi:") then
            r11_21, r11_22 = "Lowfi", 10
          elseif r11_14:match("^tel:") then
            r11_21, r11_22 = "Telemetry", 5
          end
        end
      end
      local r11_25 = p11_2 and "ProcessOnly" or r11_7[r11_15] or "Page"
      r11_22 = r11_25 == "CandidatePage" and r11_22 > 2 and 2 or r11_22
      local r11_26 = #r11_8 + 1
      local r11_27 = {
        Name = r11_13, Kind = r11_21, Weight = r11_22, Primary = r11_19, PathRole = r11_25,
        SeedReason = not r11_16 and r11_17 and "DetectedWebFile" or nil
      }
      r11_8[r11_26] = r11_27
      if not r11_9 then
        r11_9 = r11_19
      end
      if not r11_4 then
        if r11_19 then
          r11_4 = r11_21 == "Detection"
        else
          r11_4 = r11_19
        end
      end
      if not r11_3 then
        if r11_19 then
          r11_3 = r11_25 == "Page"
        else
          r11_3 = r11_19
        end
      end
      if r11_11 < r11_22 then
        r11_26 = r11_22
        r11_10 = r11_13
        r11_11 = r11_26
      end
    end
  end
  if r11_9 then
    local r11_28 = GetCurrentPPID()
    local r11_29 = add_parents_mp()
    local r11_30 = nil
    if r11_29 and r11_29[1] then
      r11_30 = r0_1(r11_29[1].ImagePath)
    end
    local r11_31 = r11_4 and "ServerContainmentDetectionSeeds"
      or "ServerContainmentDetectionSeeds_Lowfi"
    local r11_32 = {}
    r11_32.Attributes = r11_8
    r11_32.Score = r11_11
    local r11_33 = MpCommon.GetCurrentTimeT()
    r11_32.ObservedAt = r11_33
    r11_32.Queue = r11_31
    r11_32.FilePath = r11_5
    if r11_5 then
      r11_33 = r11_5:match("^(.*\\)[^\\]+$")
    else
      r11_33 = r11_5
    end
    r11_32.Directory = r11_33
    local r11_34 = r11_3 and r0_0(r11_6)
    r11_32.DirectoryEligible = r11_34
    r11_32.ProcessId = r11_28
    r11_32.ProcessPath = r11_30
    local r11_35 = r11_30 and r11_30:match("([^\\]+)$")
    r11_32.ProcessName = r11_35
    local r11_36 = r11_29 or {}
    r11_32.Parents = r11_36
    r11_32.ProcessContext = r11_30 and "Available" or "Unavailable"
    local r11_37 = safeJsonSerialize(r11_32)
    if type(r11_37) == "string" and r11_37 ~= "" then
      local r11_38 = r11_5 or ""
      local r11_39, r11_40 = "|", r11_10
      r11_38 = r11_38 .. "|" .. (r11_28 or "") .. r11_39 .. r11_40
      local r11_41 = AppendToRollingQueue
      r11_39 = r11_38
      r11_40 = r11_37
      return r11_41(r11_31, r11_39, r11_40, 86400, 100, 1)
    end
    return false
  end
  return false
end

function Infrastructure_IsWebServerProcess(p12_0, p12_1)
  if type(p12_0) == "string" then
    local r12_0 = string.lower(p12_0)
    r12_0 = r12_0:match("([^\\]+)$")
    if r12_0 ~= "w3wp.exe"
      and r12_0 ~= "sqlservr.exe"
      and r12_0 ~= "httpd.exe"
      and r12_0 ~= "apache.exe"
      and r12_0 ~= "tomcat.exe"
      and (not r12_0 or not r12_0:match("^tomcat%d+%.exe$")) then
      if r12_0 == "java.exe" or r12_0 == "javaw.exe" then
        local r12_1 = mp.GetProcessCommandLine(p12_1)
        if r12_1 then
          r12_1 = string.lower(r12_1)
          return string.find(r12_1, "-dcatalina.", 1, true) ~= nil
            or string.find(r12_1, "org.apache.catalina.startup.bootstrap", 1, true) ~= nil
        end
      end
      return false
    end
    return true
  end
  return false
end

function Infrastructure_FindWebServerAncestor(p13_0, p13_1, p13_2)
  local r13_0 = {}
  local r13_1 = 0
  while p13_0 do
    if not p13_1 or r13_0[p13_1] then
      break
    end
    r13_0[p13_1] = true
    if Infrastructure_IsWebServerProcess(p13_0, p13_1) then
      return p13_0, p13_1
    end
    if p13_2 and p13_2 <= r13_1 then
      break
    end
    local r13_2 = mp.GetParentProcInfo(p13_1)
    if not r13_2 then
      break
    end
    p13_0 = r13_2.image_path
    p13_1 = r13_2.ppid
    r13_1 = r13_1 + 1
  end
  return nil, nil
end

function Infrastructure_GetIISWebWriteContext(p14_0, p14_1, p14_2)
  local r14_0 = { Match = "NotIIS", Bonus = 0 }
  if type(p14_1) == "string" and p14_1:lower():match("([^\\]+)$") == "w3wp.exe" then
    r14_0.Match = "Unavailable"
    local r14_1 = r0_1(p14_0)
    if r14_1 then
      local r14_2, r14_3 = pcall(MpCommon.ExpandEnvironmentVariables,
        "%windir%\\system32\\inetsrv\\config\\applicationHost.config")
      if r14_2 and type(r14_3) == "string" and r14_3 ~= "" then
        local r14_4, r14_5 = pcall(MpCommon.GetIisInstallPaths, r14_3)
        if r14_4 and type(r14_5) == "table" then
          local r14_6 = nil
          r14_0.PoolStatus = "Unavailable"
          if type(p14_2) == "string" and p14_2 ~= "" then
            local r14_7, r14_8 = pcall(mp.GetProcessCommandLine, p14_2)
            if r14_7 and type(r14_8) == "string" then
              r14_6 = r14_8:lower():match('%-ap%s+"([^"]+)"')
              if r14_6 then
                r14_0.ApplicationPool = r14_6
                r14_0.PoolStatus = "Available"
              end
            elseif not r14_7 then
              r14_0.Error = tostring(r14_8)
            end
          end
          r14_0.Match = "NoMatchingRoot"
          local r14_9 = -1
          for r14_10, r14_11 in ipairs(r14_5) do
            if type(r14_11) ~= "table" or type(r14_11.Path) ~= "string" or r14_11.Path == "" then
              r14_0.Error = r14_0.Error or "Invalid IIS physical mapping"
            else
              local r14_12 = r14_11.Path
              if r14_12:find("%", 1, true) then
                local r14_13, r14_14 = pcall(MpCommon.ExpandEnvironmentVariables, r14_12)
                if r14_13
                  and type(r14_14) == "string"
                  and r14_14 ~= ""
                  and not r14_14:find("%", 1, true) then
                  r14_12 = r14_14
                else
                  r14_12 = nil
                  r14_0.Error = r14_0.Error
                    or r14_13 and "Unresolved IIS physical path"
                    or tostring(r14_14)
                    or "Unresolved IIS physical path"
                end
              end
              r14_12 = r14_12 and r0_1(r14_12 .. "\\")
              if r14_12 then
                r14_12 = r14_12:gsub("\\+$", "")
                local r14_15 = r14_6
                  and type(r14_11.PoolName) == "string"
                  and r14_11.PoolName:lower() == r14_6
                local r14_16 = r14_1:sub(1, #r14_12 + 1)
                local r14_17 = r14_12 .. "\\"
                if r14_16 == r14_17 and (#r14_12 > r14_9 or #r14_12 == r14_9 and r14_15) then
                  r14_9 = #r14_12
                  r14_0.Match = r14_15 and "SameAppPool" or "AnyIISRoot"
                  r14_0.Bonus = r14_15 and 50 or 20
                  r14_0.PhysicalPath = r14_12 .. "\\"
                  r14_0.MatchedPool = r14_11.PoolName
                end
              else
                r14_0.Error = r14_0.Error or "Invalid IIS physical path"
              end
            end
          end
          return r14_0
        end
        r14_0.Error = r14_4 and "IIS physical mappings unavailable"
          or tostring(r14_5)
          or "IIS physical mappings unavailable"
        return r14_0
      end
      r14_0.Error = r14_2 and "IIS configuration path unavailable"
        or tostring(r14_3)
        or "IIS configuration path unavailable"
      return r14_0
    end
    r14_0.Error = "Invalid candidate path"
    return r14_0
  end
  return r14_0
end

function Infrastructure_GetWebContainmentSeeds(p15_0)
  local r15_0 = r0_1(p15_0)
  local r15_1 = r15_0 and r15_0:match("^(.*\\)[^\\]+$")
  local r15_2 = {}
  local r15_3, r15_4 = 0, false
  if r15_1 then
    local r15_5 = Infrastructure_GetRecentAISeeds()
    local r15_6, r15_7, r15_8 = ipairs(r15_5)
    local r15_9 = r15_4
    for r15_10, r15_11 in r15_6, r15_7, r15_8 do
      if r15_11.Directory == r15_1 and type(r15_11.FilePath) == "string" then
        r15_2[#r15_2 + 1] = r15_11
        if r15_11.Score > r15_3 then
          r15_3 = r15_11.Score
        end
        if not r15_9 then
          r15_9 = r15_11.DirectoryEligible == true
        end
      end
    end
    if r15_9 then
      return r15_2, r15_3, r15_0
    end
    return {}, 0, r15_0
  end
  return r15_2, r15_3, r15_0
end

function Infrastructure_ReportWebContainmentDirectoryContext(p16_0, p16_1)
  local r16_0 = {}
  local r16_1 = {}
  local r16_2 = {}
  for r16_3, r16_4 in ipairs(p16_0) do
    local r16_5 = r0_1(r16_4)
    local r16_6 = r16_5 and r16_5:match("^(.*\\)[^\\]+$")
    if r16_6 and not r16_2[r16_5] then
      r16_2[r16_5] = true
      if not r16_0[r16_6] then
        r16_0[r16_6] = { Directory = r16_6, Files = {}, Seeds = {} }
        r16_1[#r16_1 + 1] = r16_0[r16_6]
      end
      local r16_7 = r16_0[r16_6]
      r16_7.Files[#r16_7.Files + 1] = r16_4
    end
  end
  if not next(r16_1) then
    return
  end
  local r16_8 = Infrastructure_GetRecentAISeeds()
  for r16_9, r16_10 in ipairs(r16_8) do
    local r16_11 = r16_10.DirectoryEligible == true and r0_1(r16_10.FilePath)
    local r16_12 = r16_11 and r16_11:match("^(.*\\)[^\\]+$")
    local r16_13 = r16_12 and r16_0[r16_12]
    if r16_13 then
      r16_13.Seeds[#r16_13.Seeds + 1] = {
        Queue = r16_10.Queue, FilePath = r16_10.FilePath, Attributes = r16_10.Attributes,
        Score = r16_10.Score, ObservedAt = r16_10.ObservedAt
      }
    end
  end
  for r16_14 in pairs(GetRollingQueueAsHashTable("ContainWebshellPath") or {}) do
    local r16_15 = type(r16_14) == "string" and r0_1(r16_14 .. "\\")
    local r16_16 = r16_15 and r16_15:gsub("\\+$", "") .. "\\"
    local r16_17 = r16_16 and r16_0[r16_16]
    if r16_17 then
      r16_17.Containment = { Queue = "ContainWebshellPath", Path = r16_14 }
    end
  end
  local r16_18 = {}
  for r16_19, r16_20 in ipairs(r16_1) do
    if next(r16_20.Seeds) or r16_20.Containment then
      r16_18[#r16_18 + 1] = r16_20
    end
  end
  if not next(r16_18) then
    return
  end
  local r16_21 = {
    Mode = "TelemetryOnly", Scope = "ExactDirectory", Evidence = r16_18, ScoreBonus = 50,
    original_score = p16_1, updated_score = p16_1 + 50
  }
  local r16_22, r16_23 = safeJsonSerialize(r16_21, 200)
  if type(r16_22) == "string" and r16_22 ~= "" then
    bm.add_related_string("WebContainmentDirectoryContext", r16_22, bm.RelatedStringBMReport)
  else
    bm.add_related_string("WebContainmentDirectoryContextError",
      tostring(r16_23 or "Failed to serialize directory evidence"), bm.RelatedStringBMReport)
  end
end

local function r0_4(p17_0)
  return type(p17_0) == "string" and p17_0:match("^pid:%d+,ProcessStart:%d+") ~= nil
end

local function r0_5(p18_0, p18_1)
  local r18_0 = {}
  local r18_1 = {}
  for r18_2 = 1, 16 do
    if not r0_4(p18_0) or r18_0[p18_0] then
      return nil
    end
    r18_0[p18_0] = true
    r18_1[#r18_1 + 1] = { Pid = p18_0, ImagePath = p18_1 }
    if type(p18_1) == "string" and p18_1:lower():match("([^\\]+)$") == "w3wp.exe" then
      return { ProcessId = p18_0, ProcessPath = p18_1 }, nil, r18_1
    end
    local r18_3, r18_4 = pcall(mp.GetParentProcInfo, p18_0)
    if not r18_3 then
      return nil, tostring(r18_4)
    end
    if not r18_4 then
      return nil
    end
    local r18_5 = r18_4.ppid
    p18_1 = r18_4.image_path
    p18_0 = r18_5
  end
  return nil
end

local function r0_6(p19_0)
  if r0_4(p19_0.ProcessId)
    and type(p19_0.ProcessPath) == "string"
    and p19_0.ProcessPath:lower():match("([^\\]+)$") == "w3wp.exe" then
    return { ProcessId = p19_0.ProcessId, ProcessPath = p19_0.ProcessPath }
  end
  for r19_0, r19_1 in ipairs(type(p19_0.Parents) == "table" and p19_0.Parents or {}) do
    if type(r19_1) == "table"
      and r0_4(r19_1.Pid)
      and type(r19_1.ImagePath) == "string"
      and r19_1.ImagePath:lower():match("([^\\]+)$") == "w3wp.exe" then
      return { ProcessId = r19_1.Pid, ProcessPath = r19_1.ImagePath }
    end
  end
end

function Infrastructure_CaptureLuaWebDropEvidence(p20_0, p20_1, p20_2)
  local r20_0 = r0_1(p20_0)
  if r20_0 and r0_0(r20_0:match("%.([%w]+)$")) and r0_4(p20_1) then
    local r20_1, r20_2, r20_3 = r0_5(p20_1, p20_2)
    if r20_1 then
      local r20_4 = MpCommon.GetCurrentTimeT()
      return {
        {
          FilePath = p20_0, ProcessId = p20_1, ProcessPath = p20_2, Parents = r20_3, Worker = r20_1,
          ObservedAt = r20_4, EventId = "LuaFileDrop:" .. tostring(r20_4), Source = "LuaFileScan"
        }
      }
    end
    return {}, r20_2
  end
  return {}
end

function Infrastructure_RecordWebDropEvidence(p21_0, p21_1, p21_2)
  local r21_0 = r0_1(p21_0)
  if not (r21_0 and r0_0(r21_0:match("%.([%w]+)$"))) then
    return
  end
  local r21_1 = GetCurrentPPID()
  if not (r0_4(r21_1) and type(p21_2) == "number") then
    return
  end
  local r21_2, r21_3 = r0_5(r21_1, bm.get_imagepath())
  if r21_2 then
    local r21_4 = r21_1 .. "|" .. tostring(p21_2) .. "|" .. r21_0
    if GetRollingQueueKeyValue("PFAppWebDropEvidence", r21_4) then
      return true
    end
    local r21_5 = {
      FilePath = p21_0, ReportedPath = p21_1, ProcessId = r21_1, Worker = r21_2,
      ObservedAt = MpCommon.GetCurrentTimeT(), EventId = tostring(p21_2)
    }
    local r21_6, r21_7 = safeJsonSerialize(r21_5)
    if type(r21_6) == "string" and r21_6 ~= "" then
      if AppendToRollingQueue("PFAppWebDropEvidence", r21_4, r21_6, 86400, 100, 1) then
        return true
      end
      return true, "Failed to preserve file event"
    end
    return true, tostring(r21_7 or "Failed to serialize file event")
  end
  return nil, r21_3
end

function Infrastructure_GetWebDropEvidence(p22_0, p22_1)
  local r22_0 = {}
  local r22_1 = {}
  for r22_2, r22_3 in ipairs(p22_1) do
    r22_0[r22_3] = true
  end
  local r22_4 = MpCommon.GetCurrentTimeT()
  for r22_5, r22_6 in pairs(GetRollingQueueAsHashTable("PFAppWebDropEvidence") or {}) do
    local r22_7 = safeJsonDeserialize(r22_6)
    if type(r22_7) == "table"
      and r22_7.ProcessId == p22_0
      and type(r22_7.ObservedAt) == "number"
      and r22_7.ObservedAt <= r22_4
      and r22_4 - r22_7.ObservedAt < 1800
      and (r22_0[r22_7.FilePath] or r22_0[r22_7.ReportedPath]) then
      r22_1[#r22_1 + 1] = r22_7
    end
  end
  table.sort(r22_1,
    function(p23_0, p23_1)
      if p23_0.ObservedAt == p23_1.ObservedAt then
        local r23_0 = tostring(p23_0.EventId)
        local r23_1 = tostring(p23_0.FilePath)
        r23_0 = r23_0 .. r23_1
        r23_1 = tostring
        r23_1 = r23_1(p23_1.EventId) .. tostring(p23_1.FilePath)
        r23_0 = r23_0 < r23_1
        return r23_0
      end
      local r23_2 = p23_0.ObservedAt > p23_1.ObservedAt
      return r23_2
    end)
  while #r22_1 > 20 do
    table.remove(r22_1)
  end
  return r22_1
end

local function r0_7(p24_0)
  local r24_0, r24_1, r24_2
  if type(p24_0) == "table" then
    local r24_3, r24_4 = false, false
    r24_0, r24_1 = false, r24_3
    for r24_5 = 1, 3 do
      local r24_6 = p24_0["Evidence_L" .. r24_5]
      if type(r24_6) == "table" then
        local r24_7, r24_8, r24_9 = ipairs(r24_6)
        local r24_10 = r24_1
        for r24_11, r24_12 in r24_7, r24_8, r24_9 do
          if not r24_0 then
            r24_0 = r24_12 == "downloadstring"
              or r24_12 == "downloadfile"
              or r24_12 == "invoke%-webrequest"
              or r24_12 == "bitsadmin.*http"
              or r24_12 == "certutil.*http"
          end
          if not r24_10 then
            r24_10 = r24_12 == "invoke%-expression"
              or r24_12 == "system.reflection.assembly"
              or r24_12 == ".invoke%("
          end
        end
        r24_7 = pairs
        r24_8 = type(r24_6.Urls)
        r24_8 = r24_8 == "table" and r24_6.Urls or {}
        for r24_13, r24_14 in r24_7(r24_8) do
          if type(r24_14) == "table" and r24_14.BadUrlRep == true then
            r24_4 = true
          end
        end
        r24_1 = r24_10
      end
    end
    r24_2, r24_3 = r24_0, r24_1
    if not (r24_2 and r24_3 or r24_4 and (r24_2 or r24_3)) then
      return
    end
    return { Download = r24_2, Execute = r24_3, BadUrlReputation = r24_4 }
  end
  return nil
end

local function r0_8(p25_0)
  for r25_0, r25_1 in ipairs(p25_0.Attributes) do
    local r25_2 = type(r25_1)
    r25_2 = r25_2 == "table" and type(r25_1.Name) == "string" and r25_1.Name:lower()
    if r25_2
      and (r25_2:find("webshell", 1, true)
        or r25_2:find("backdoor:win32/exchgreflectiveassembly.a!suspassembly", 1, true)) then
      return true
    end
  end
  return false
end

local function r0_9(p26_0)
  for r26_0, r26_1 in ipairs(p26_0.Attributes) do
    if type(r26_1) == "table"
      and r26_1.Kind == "Detection"
      and r26_1.Primary == true
      and r26_1.PathRole == "Page"
      and type(r26_1.Name) == "string"
      and r26_1.Name:lower():find("webshell", 1, true) then
      return true
    end
  end
  return false
end

function Infrastructure_MatchWebSeedPageDrop(p27_0, p27_1)
  local r27_0 = r0_1(p27_0)
  if r27_0 then
    if r0_0(r27_0:match("%.([%w]+)$")) then
      if type(p27_1) == "string" and p27_1:match("^pid:%d+,ProcessStart:%d+$") then
        local r27_1 = r27_0:match("^(.*\\)[^\\]+$")
        local r27_2, r27_3 = Infrastructure_QueryServerContainmentDetectionSeeds({
            WindowSeconds = 1800, Directory = r27_1, ProcessId = p27_1, DirectoryEligible = true
          })
        if r27_3 then
          return false, {}, r27_3
        end
        local r27_4 = {}
        for r27_5, r27_6 in ipairs(r27_2) do
          local r27_7 = r0_6(r27_6)
          if r0_1(r27_6.FilePath) ~= r27_0 and r27_7 and r27_7.ProcessId == p27_1 and r0_9(r27_6) then
            r27_4[#r27_4 + 1] = r27_6
          end
        end
        if next(r27_4) then
          return true, {
            WindowSeconds = 1800, WouldBlockFile = r27_0, Directory = r27_1, ProcessId = p27_1,
            WorkerProcessId = p27_1, SeedEvidence = r27_4
          }
        end
        return false, {}
      end
      return false, {}, "Expected a full dropper process-instance ID"
    end
    return false, {}
  end
  return false, {}, "Expected an absolute dropped-file path"
end

function Infrastructure_MatchWebSeedDropExec(p28_0, p28_1, p28_2)
  local r28_0 = r0_1(p28_0)
  if r28_0 then
    if r0_0(r28_0:match("%.([%w]+)$")) then
      for r28_1, r28_2 in ipairs({ p28_1 or false, p28_2 or false }) do
        if type(r28_2) ~= "string" or not r28_2:match("^pid:%d+,ProcessStart:%d+$") then
          return false, {}, "Expected full dropper and IIS worker process-instance IDs"
        end
      end
      local r28_3, r28_4 = Infrastructure_QueryServerContainmentDetectionSeeds({
          WindowSeconds = 1800
        })
      if r28_4 then
        return false, {}, r28_4
      end
      local r28_5 = {}
      for r28_6, r28_7 in ipairs(r28_3) do
        if r28_7.ProcessId == p28_1 or r28_7.ProcessId == p28_2 then
          for r28_8, r28_9 in ipairs(r28_7.Attributes) do
            if type(r28_9) == "table" and type(r28_9.Name) == "string" and r28_9.Kind == "Detection" then
              r28_5[#r28_5 + 1] = { Reason = "ConcreteDetectionAndProcess", Seed = r28_7 }
              break
            end
          end
        end
      end
      if next(r28_5) then
        return true, {
          WindowSeconds = 1800, WouldBlockFile = r28_0, Directory = r28_0:match("^(.*\\)[^\\]+$"),
          ProcessId = p28_1, WorkerProcessId = p28_2, SeedEvidence = r28_5
        }
      end
      return false, {}
    end
    return false, {}
  end
  return false, {}, "Expected an absolute dropped-file path"
end

function Infrastructure_CorrelateWebContainment(p29_0)
  if type(p29_0) == "table" and type(p29_0.Reason) == "table" then
    local r29_0 = MpCommon.GetCurrentTimeT()
    local r29_1 = {}
    local r29_2 = {}
    local r29_3 = {}
    local r29_4 = {}
    for r29_5, r29_6 in pairs(p29_0.Reason) do
      if type(r29_5) == "string"
        and type(r29_6) == "table"
        and type(r29_6.TimeStamp) == "number"
        and r29_6.TimeStamp <= r29_0
        and r29_0 - r29_6.TimeStamp < 1800 then
        if r29_5:match("^AnomalousFileNameDrop%[")
          or r29_5:match("^AnomalousFileDropExploratoryCmd%[")
          or r29_5:match("^SuspFileDrop%[") then
          local r29_7 = r29_5:match("^(%w+)%[")
          for r29_8, r29_9 in ipairs(type(r29_6.WebFileEvents) == "table" and r29_6.WebFileEvents
              or {}) do
            if #r29_1 < 400
              and type(r29_9) == "table"
              and type(r29_9.ObservedAt) == "number"
              and r29_9.ObservedAt <= r29_6.TimeStamp
              and r29_0 - r29_9.ObservedAt < 1800
              and type(r29_9.Worker) == "table"
              and type(r29_9.EventId) == "string"
              and r29_9.EventId ~= ""
              and r0_4(r29_9.Worker.ProcessId) then
              local r29_10 = r0_1(r29_9.FilePath)
              local r29_11 = r29_10 and r29_10:match("^(.*\\)[^\\]+$")
              if r29_7 == "SuspFileDrop" then
                local r29_12 = type(r29_6.Directory)
                r29_12 = r29_12 == "string"
                  and type(r29_6.FileName) == "string"
                  and not r29_6.FileName:find("[/\\]")
                  and r0_1(r29_6.Directory .. "\\" .. r29_6.FileName)
                local r29_13 = r29_5:match("^SuspFileDrop%[(%d+)%]")
                if not (r29_12
                  and r29_12 == r29_10
                  and r0_4(r29_9.ProcessId)
                  and r29_9.ProcessId:match("^pid:(%d+),") == r29_13) then
                  r29_10 = nil
                end
                r29_10, r29_11 = r29_10, r29_6.Directory
              end
              if r29_10 and r0_0(r29_10:match("%.([%w]+)$")) then
                r29_1[#r29_1 + 1] = {
                  Reason = r29_5, Kind = r29_7, Directory = r29_11, TimeStamp = r29_9.ObservedAt,
                  ProcessId = r29_9.ProcessId, FilePath = r29_10, Worker = r29_9.Worker,
                  EventId = r29_9.EventId, Source = r29_9.Source, ProcessPath = r29_9.ProcessPath,
                  Parents = r29_9.Parents
                }
              end
            end
          end
        elseif r29_5:match("^SuspDownload%[") or r29_5:match("^Base64Cmd_child%[") then
          local r29_14 = r29_6.CmdGradingInfo or r29_6.Base64GradingInfo
          local r29_15 = r0_7(r29_14)
          if r29_15 and #r29_2 < 20 and r0_4(r29_6.Pid) then
            local r29_16 = r0_6({
                ProcessId = r29_6.Pid, ProcessPath = r29_6.ProcessName, Parents = r29_6.Parents
              })
            if not r29_16 then
              local r29_17 = nil
              r29_16, r29_17 = r0_5(r29_6.Pid, r29_6.ProcessName)
              if r29_17 then
                r29_4[#r29_4 + 1] = r29_17
              end
            end
            if r29_16 then
              r29_2[#r29_2 + 1] = {
                Reason = r29_5, TimeStamp = r29_6.TimeStamp, ProcessId = r29_6.Pid, Worker = r29_16,
                Capabilities = r29_15
              }
            end
          end
        end
      end
    end
    if not next(r29_1) and not next(r29_2) then
      return false, r29_3, r29_4
    end
    table.sort(r29_1,
      function(p30_0, p30_1)
        if p30_0.TimeStamp == p30_1.TimeStamp then
          local r30_0 = p30_0.EventId .. p30_0.FilePath .. p30_0.Reason < p30_1.EventId
            .. p30_1.FilePath .. p30_1.Reason
          return r30_0
        end
        local r30_1 = p30_0.TimeStamp > p30_1.TimeStamp
        return r30_1
      end)
    while #r29_1 > 20 do
      table.remove(r29_1)
    end
    table.sort(r29_2,
      function(p31_0, p31_1)
        if p31_0.TimeStamp == p31_1.TimeStamp then
          return p31_0.Reason < p31_1.Reason
        end
        local r31_0 = p31_0.TimeStamp > p31_1.TimeStamp
        return r31_0
      end)
    local r29_18 = {}

    local function r29_19(p32_0, p32_1, p32_2, p32_3, p32_4)
      if r29_18[p32_0] then
        return
      end
      local r32_0 = p32_0 .. "|" .. p32_2.ProcessId .. "|" .. tostring(p32_1.ObservedAt) .. "|"
        .. (p32_1.FilePath or p32_1.ProcessId or "") .. "|"
        .. (p32_3 and p32_3.EventId .. "|" .. p32_3.FilePath or "") .. "|"
        .. (p32_4 and p32_4.Reason .. tostring(p32_4.TimeStamp) or "")
      if GetRollingQueueKeyValue("PFAppWebSeedCorrelations", r32_0) then
        r29_18[p32_0] = true
        return
      end
      local r32_1 = r29_3
      local r32_2 = #r29_3 + 1
      local r32_3 = {
        DedupKey = r32_0, Pattern = p32_0, Mode = "TelemetryOnly", WindowSeconds = 1800,
        Worker = p32_2
      }
      if p32_0 == "PageDrop" and p32_1 then
        local r32_4 = p32_1
      else
        local r32_4 = {
          Queue = p32_1.Queue, Attributes = p32_1.Attributes, FilePath = p32_1.FilePath,
          ObservedAt = p32_1.ObservedAt, ProcessId = p32_1.ProcessId
        }
      end
      r32_3.Seed = r32_4
      r32_3.Drop = p32_3
      r32_3.Command = p32_4
      r32_1[r32_2] = r32_3
      r29_18[p32_0] = true
    end

    local r29_20 = {}
    for r29_21, r29_22 in ipairs(r29_1) do
      if (r29_22.Kind == "AnomalousFileNameDrop" or r29_22.Kind == "SuspFileDrop")
        and not r29_18.PageDrop then
        local r29_23 = r0_6(r29_22.Worker)
        if r29_23 then
          local r29_24 = r29_22.FilePath:match("^(.*\\)[^\\]+$")
          local r29_25 = r29_22.Kind == "SuspFileDrop" and r29_22.ProcessId or nil
          local r29_26 = r29_24 .. "|" .. (r29_25 or "")
          local r29_27 = r29_20[r29_26]
          if not r29_27 then
            local r29_28 = nil
            r29_27, r29_28 = Infrastructure_QueryServerContainmentDetectionSeeds({
                Directory = r29_22.Directory, ProcessId = r29_25, WindowSeconds = 1800,
                DirectoryEligible = true
              })
            r29_20[r29_26] = r29_27
            if r29_28 then
              r29_4[#r29_4 + 1] = r29_28
            end
          end
          for r29_29, r29_30 in ipairs(r29_27) do
            local r29_31 = r0_1(r29_30.FilePath)
            local r29_32 = r0_6(r29_30)
            if r0_4(r29_30.ProcessId)
              and r29_31
              and r29_31 ~= r29_22.FilePath
              and r0_0(r29_31:match("%.([%w]+)$"))
              and r29_32
              and r29_32.ProcessId == r29_23.ProcessId
              and r29_30.ObservedAt <= r29_22.TimeStamp
              and r0_9(r29_30) then
              r29_19("PageDrop", r29_30, r29_23, r29_22)
              if r29_18.PageDrop then
                break
              end
            end
          end
        end
      end
    end
    if next(r29_2) then
      local r29_33 = Infrastructure_GetRecentAISeeds()
      table.sort(r29_33,
        function(p33_0, p33_1)
          if p33_0.ObservedAt == p33_1.ObservedAt then
            local r33_0 = p33_0.Queue
            local r33_1 = tostring
            local r33_2 = p33_0.FilePath or p33_0.ProcessId or ""
            r33_1 = r33_1(r33_2)
            r33_0 = r33_0 .. r33_1
            r33_1 = p33_1.Queue
            local r33_3 = tostring
            local r33_4 = p33_1.FilePath or p33_1.ProcessId or ""
            r33_1 = r33_1 .. r33_3(r33_4)
            r33_0 = r33_0 < r33_1
            return r33_0
          end
          local r33_5 = p33_0.ObservedAt > p33_1.ObservedAt
          return r33_5
        end)
      for r29_34, r29_35 in ipairs(r29_33) do
        if r29_0 - r29_35.ObservedAt < 1800
          and r0_4(r29_35.ProcessId)
          and (r29_35.FilePath == nil or type(r29_35.FilePath) == "string")
          and r0_8(r29_35) then
          local r29_36 = r0_6(r29_35)
          if r29_36 then
            local r29_37 = r0_1(r29_35.FilePath)
            local r29_38 = r29_37 and r29_37:match("^(.*\\)[^\\]+$")
            local r29_39 = nil
            for r29_40, r29_41 in ipairs(r29_2) do
              if r29_41.Worker.ProcessId == r29_36.ProcessId
                and r29_35.ObservedAt <= r29_41.TimeStamp
                and r29_35.ProcessId ~= r29_41.ProcessId then
                r29_39 = r29_41
                break
              end
            end
            for r29_42, r29_43 in ipairs(r29_1) do
              if r29_43.Kind ~= "SuspFileDrop"
                and r29_35.DirectoryEligible == true
                and r29_38
                and r29_43.FilePath ~= r29_37
                and r29_43.FilePath:match("^(.*\\)[^\\]+$") == r29_38
                and r29_43.Worker.ProcessId == r29_36.ProcessId
                and r29_35.ObservedAt <= r29_43.TimeStamp
                and r29_39 then
                if r29_35.Queue ~= "ServerContainmentDetectionSeeds"
                  or r29_43.Kind ~= "AnomalousFileDropExploratoryCmd" then
                  if r29_35.Queue == "ServerContainmentDetectionSeeds_Lowfi" then
                    r29_19("LowfiChain", r29_35, r29_36, r29_43, r29_39)
                  end
                else
                  r29_19("DropExec", r29_35, r29_36, r29_43, r29_39)
                end
              end
            end
            if r29_35.Queue == "ServerContainmentDetectionSeeds" and r29_39 then
              r29_19("WorkerExec", r29_35, r29_36, nil, r29_39)
            end
          end
        end
      end
      return next(r29_3) ~= nil, r29_3, r29_4
    end
    return next(r29_3) ~= nil, r29_3, r29_4
  end
  return false, {}, { "Invalid multi-step profile" }
end

function Infrastructure_ValidateWebCorrelation(p34_0, p34_1)
  local r34_0 = type(p34_1) == "string" and safeJsonDeserialize(p34_1)
  if type(r34_0) == "table"
    and type(r34_0.AdditionalInfo) == "string"
    and type(safeJsonDeserialize(r34_0.AdditionalInfo)) == "table" then
    local r34_1 = r34_0.Correlation
    local r34_2 = p34_0 == "PageDrop"
      or p34_0 == "DropExec"
      or p34_0 == "WorkerExec"
      or p34_0 == "LowfiChain"
    if r34_2
      and type(r34_1) == "table"
      and r34_1.Pattern == p34_0
      and r34_1.Mode == "TelemetryOnly"
      and r34_1.WindowSeconds == 1800
      and type(r34_1.Worker) == "table"
      and r0_4(r34_1.Worker.ProcessId)
      and type(r34_1.Seed) == "table"
      and type(r34_1.Seed.ObservedAt) == "number"
      and type(r34_1.Seed.Attributes) == "table"
      and next(r34_1.Seed.Attributes)
      and (p34_0 ~= "LowfiChain" or r34_1.Seed.Queue == "ServerContainmentDetectionSeeds_Lowfi")
      and (p34_0 == "LowfiChain" or r34_1.Seed.Queue == "ServerContainmentDetectionSeeds")
      and (p34_0 == "WorkerExec" or type(r34_1.Drop) == "table")
      and (r34_1.Drop == nil
        or type(r34_1.Drop) == "table"
          and type(r34_1.Drop.FilePath) == "string"
          and r34_1.Drop.FilePath ~= "")
      and (p34_0 == "PageDrop" or type(r34_1.Command) == "table")
      and (r34_1.Command == nil or type(r34_1.Command) == "table") then
      return true, r34_0
    end
    return false, {}, "Invalid correlation payload"
  end
  return false, {}, "Invalid original multi-step context"
end
