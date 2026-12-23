-- Threat: !InfrastructureShared
-- Name: 32b3547485f1
-- Type: 21
-- Includes: BMLuaLib, AppomalyHelpers, LuaFuncHelper, WebContainment

if this_sigattrlog[1].matched and this_sigattrlog[1].utf8p2 then
  local l_0_0 = this_sigattrlog[1].utf8p2
  local l_0_1 = safeJsonDeserialize(l_0_0)
  if not l_0_1 then
    return mp.CLEAN
  end
  local l_0_2 = GetRollingQueueAsHashTable("ExtendedDeviceProperties")
  if l_0_2 then
    bm.add_related_string("DeviceInfo", safeJsonSerialize(l_0_2), bm.RelatedStringBMReport)
  end
  if l_0_1.AppName and contains(l_0_1.AppName, "VSCode") then
    l_0_1.InstalledExtensions = GetRollingQueueKeysAsString("InstalledExtensions_VSCode")
  end
  local l_0_3, l_0_4 = safeJsonSerialize(l_0_1)
  if type(l_0_3) == "string" and l_0_3 ~= "" then
    bm.add_related_string("AdditionalInfo", l_0_3, bm.RelatedStringBMReport)
  end
  ReportAppomalyAIContext(l_0_1.Score)
  local l_0_5, l_0_6, l_0_7 = Infrastructure_CorrelateWebContainment(l_0_1)
  if type(l_0_3) ~= "string" or l_0_3 == "" then
    l_0_7[#l_0_7 + 1] = tostring(l_0_4 or "Failed to serialize original multi-step context")
  elseif l_0_5 then
    for l_0_8, l_0_9 in ipairs(l_0_6) do
      local l_0_10, l_0_11 = safeJsonSerialize({AdditionalInfo = l_0_3, Correlation = l_0_9}, 200)
      if type(l_0_10) ~= "string" or l_0_10 == "" then
        l_0_7[#l_0_7 + 1] = tostring(l_0_11 or "Failed to serialize correlation")
      else
        bm.trigger_sig("PFAppWebSeed" .. l_0_9.Pattern, l_0_10)
        if not AppendToRollingQueue("PFAppWebSeedCorrelations", l_0_9.DedupKey, "1", 1800, 100, 1) then
          l_0_7[#l_0_7 + 1] = "Failed to deduplicate correlation"
        end
      end
    end
  end
  if next(l_0_7) then
    bm.add_related_string("WebCorrelationError", table.concat(l_0_7, "; "), bm.RelatedStringBMReport)
  end
  if l_0_1.Score and l_0_1.Score > 30 then
    local l_0_12 = l_0_0
    local l_0_13 = {}
    local l_0_14 = {}
    local l_0_15 = false
    for l_0_16, l_0_17 in pairs(l_0_1) do
      l_0_13[l_0_16] = l_0_17
    end
    for l_0_18, l_0_19 in pairs(type(l_0_1.Reason) == "table" and l_0_1.Reason or {}) do
      if type(l_0_19) == "table" then
        local l_0_20 = {}
        for l_0_21, l_0_22 in pairs(l_0_19) do
          if l_0_21 == "WebFileEvents" then
            l_0_15 = true
          else
            l_0_20[l_0_21] = l_0_22
          end
        end
        l_0_14[l_0_18] = l_0_20
      else
        l_0_14[l_0_18] = l_0_19
      end
    end
    if l_0_15 then
      l_0_13.Reason = l_0_14
      local l_0_23
      l_0_12, l_0_23 = safeJsonSerialize(l_0_13)
      if type(l_0_12) ~= "string" then
        bm.add_related_string("WebCorrelationError", tostring(l_0_23 or "Failed to isolate legacy remediation evidence"), bm.RelatedStringBMReport)
      end
    end
    
    local function l_0_24()
      local l_1_0 = 0
      local l_1_1 = GetRollingQueue("RecentThreatsOnMachine")
      if (not l_1_1 or not next(l_1_1)) and not QueryPersistContextNoPath("LastTimeQueriedThreats", "true") then
        local l_1_2 = 1800
        local l_1_3 = 100
        l_1_1 = MpCommon.EnumThreatHistory("", l_1_2, 0)
        SetPersistContextNoPath("LastTimeQueriedThreats", "true", l_1_2)
        for l_1_4, l_1_5 in ipairs(l_1_1) do
          local l_1_6 = {
            "!#CMD:PowershellProcess"
          }
          if not contains(l_1_5.ThreatName, l_1_6) then
            AppendToRollingQueue("RecentThreatsOnMachine", tostring(l_1_5.ThreatName), tostring(l_1_5.Severity), l_1_2, l_1_3)
          end
        end
      end
      if #l_1_1 == 0 then
        return {}, 0
      end
      l_1_1 = GetRollingQueue("RecentThreatsOnMachine")
      local l_1_7 = {
        Exploit = 5,
        CVE = 5,
        SuspIIS = 5,
        HighRiskHasMotW = 2,
        ["Susp.*Discovery"] = 2
      }
      for l_1_8, l_1_9 in ipairs(l_1_1) do
        if l_1_9.value ~= 1 then
          l_1_0 = l_1_0 + l_1_9.value
        end
        for l_1_10, l_1_11 in pairs(l_1_7) do
          if string.find(l_1_9.key, l_1_10, 1, false) then
            l_1_0 = l_1_0 + l_1_11
            break
          end
        end
      end
      return l_1_1, l_1_0
    end
    
    local l_0_25, l_0_26 = l_0_24()
    if 5 < l_0_26 and type(l_0_12) == "string" and string.find(l_0_12, "Susfile_extension", 1, true) then
      local l_0_27 = {}
      l_0_27.Remediation_Reason = "RecentDetection"
      l_0_27.Evidence = l_0_0
      l_0_27.RecentDetections = convert_to_hashtable(l_0_25)
      l_0_27.RecentDetections_Score = l_0_26
      bm.trigger_sig("Remediation_2_AnomalyMultiStage", safeJsonSerialize(l_0_27))
    end
    bm.add_related_string("RecentDetections", safeJsonSerialize(l_0_25), bm.RelatedStringBMReport)
    bm.add_related_string("RecentDetections_Score", l_0_26, bm.RelatedStringBMReport)
  end
  local l_0_28 = bm.get_current_process_startup_info()
  if l_0_28 then
    add_related_anomalydetections(l_0_28.ppid)
  end
  local l_0_29 = add_parents_mp()
  if l_0_29 then
    bm.add_related_string("ParentsInfo", safeJsonSerialize(l_0_29), bm.RelatedStringBMReport)
  end
  reportRelevantUntrustedEntitiesForPid(l_0_28.ppid)
  local l_0_30 = l_0_1.Reason
  if l_0_30 and type(l_0_30) == "table" then
    for l_0_31, l_0_32 in pairs(l_0_30) do
      if string.find(l_0_31, "SuspDownload", 1, true) then
        do
          local l_0_33 = l_0_32.CmdGradingInfo
          if l_0_33 and l_0_33.Evidence_L1 then
            local l_0_34 = l_0_33.Evidence_L1.Urls
            for l_0_35, l_0_36 in pairs(l_0_34) do
              if l_0_36.BadUrlRep then
                local l_0_37 = {}
                l_0_37.Remediation_Reason = "BadUrlRep"
                l_0_37.Evidence = l_0_0
                bm.trigger_sig("Remediation_AnomalyMultiStage", safeJsonSerialize(l_0_37))
                break
              end
              if 30 <= l_0_36.Url_Score then
                local l_0_38 = {}
                l_0_38.Remediation_Reason = "HighScoreUrl"
                l_0_38.Evidence = l_0_0
                bm.trigger_sig("Remediation_AnomalyMultiStage", safeJsonSerialize(l_0_38))
                break
              end
            end
          end
        end
      elseif string.find(l_0_31, "Base64Cmd_child", 1, true) then
        local l_0_39 = l_0_32.Base64GradingInfo
        for l_0_40 = 1, 3 do
          if l_0_39 and l_0_39["Evidence_L" .. l_0_40] then
            local l_0_41 = l_0_39["Evidence_L" .. l_0_40].Urls
            for l_0_42, l_0_43 in pairs(l_0_41) do
              if l_0_43.BadUrlRep then
                local l_0_44 = {}
                l_0_44.Remediation_Reason = "BadUrlRep"
                l_0_44.Evidence = l_0_0
                bm.trigger_sig("Remediation_AnomalyMultiStage", safeJsonSerialize(l_0_44))
                break
              end
              if 30 <= l_0_43.Url_Score then
                local l_0_45 = {}
                l_0_45.Remediation_Reason = "HighScoreUrl"
                l_0_45.Evidence = l_0_0
                bm.trigger_sig("Remediation_AnomalyMultiStage", safeJsonSerialize(l_0_45))
                break
              end
            end
          end
        end
      end
    end
  end
end
local l_0_46, l_0_47 = pcall(reportBmInfo)
if not l_0_46 and l_0_47 then
  bm.add_related_string("bmInfoFailReason", tostring(l_0_47), bm.RelatedStringBMReport)
end
return mp.INFECTED
