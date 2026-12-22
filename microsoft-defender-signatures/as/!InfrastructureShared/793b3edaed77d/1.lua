-- Threat: !InfrastructureShared
-- Name: 793b3edaed77d
-- Type: 21
-- Includes: WebContainment, LuaFuncHelper

for l_0_0, l_0_1 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false,
  this_sigattrlog[4] or false,
  this_sigattrlog[5] or false,
  this_sigattrlog[6] or false,
  this_sigattrlog[7] or false,
  this_sigattrlog[8] or false,
  this_sigattrlog[9] or false
}) do
  if l_0_1 and l_0_1.matched and l_0_1.utf8p1 then
    local l_0_2 = "BM:" .. tostring(l_0_1.utf8p2) .. ":" .. l_0_1.utf8p1
    Infrastructure_RecordWebContainmentSeed({l_0_2})
  end
end
for l_0_3, l_0_4 in ipairs({
  this_sigattrlog[11] or false,
  this_sigattrlog[12] or false,
  this_sigattrlog[13] or false,
  this_sigattrlog[14] or false,
  this_sigattrlog[15] or false,
  this_sigattrlog[19] or false,
  this_sigattrlog[20] or false,
  this_sigattrlog[21] or false,
  this_sigattrlog[22] or false,
  this_sigattrlog[23] or false,
  this_sigattrlog[24] or false,
  this_sigattrlog[16] or false,
  this_sigattrlog[17] or false,
  this_sigattrlog[18] or false,
  this_sigattrlog[25] or false,
  this_sigattrlog[26] or false,
  this_sigattrlog[27] or false
}) do
  if l_0_4 and l_0_4.matched and type(l_0_4.utf8p2) == "string" then
    local l_0_6 = l_0_4.utf8p1 == "BM_BLOCKPROCESSCREATE" and "THREAT" or l_0_4.utf8p1 == "CmdLowfi" and "LOWFI"
    if l_0_6 then
      local l_0_7 = l_0_4.utf8p2:match("^name=([^;]+)") or l_0_4.utf8p2:match("^([^;]+)")
      if l_0_7 then
        Infrastructure_RecordWebContainmentSeed({
          "BM:" .. l_0_6 .. ":" .. l_0_7
        }, nil, true)
      end
    end
  end
end
for l_0_8, l_0_9 in ipairs({
  this_sigattrlog[28] or false,
  this_sigattrlog[29] or false,
  this_sigattrlog[30] or false,
  this_sigattrlog[31] or false,
  this_sigattrlog[32] or false,
  this_sigattrlog[33] or false,
  this_sigattrlog[34] or false,
  this_sigattrlog[35] or false,
  this_sigattrlog[36] or false
}) do
  if l_0_9 and l_0_9.matched and type(l_0_9.utf8p1) == "string" then
    local l_0_11 = l_0_9.utf8p2 == "INFECTED" and "THREAT" or l_0_9.utf8p2 == "LOFI" and "LOWFI"
    if l_0_11 then
      Infrastructure_RecordWebContainmentSeed({
        "BM:" .. l_0_11 .. ":" .. l_0_9.utf8p1
      }, nil, true)
    end
  end
end
local l_0_12 = this_sigattrlog[10]
if l_0_12 and l_0_12.matched then
  local l_0_13 = "TEL:Behavior:Win32/SuspReconFromIIS.B"
  if not Infrastructure_RecordWebContainmentSeed({l_0_13}, nil, true) then
    bm.add_related_string("IISObservationError", "Failed to record recon seed", bm.RelatedStringBMReport)
  end
  local l_0_14 = GetCurrentPPID()
  local l_0_15 = bm.get_imagepath()
  if type(l_0_14) ~= "string" or l_0_14 == "" or type(l_0_15) ~= "string" or l_0_15:lower():match("([^\\]+)$") ~= "w3wp.exe" then
    bm.add_related_string("IISObservationError", "Recon trigger lacks IIS process context", bm.RelatedStringBMReport)
  elseif not GetRollingQueueKeyValue("WebContainmentObservedIIS", l_0_14) then
    local l_0_16, l_0_17 = safeJsonSerialize({
      ProcessId = l_0_14,
      ProcessPath = l_0_15,
      Source = l_0_13,
      CommandLine = l_0_12.utf8p2,
      ObservedAt = MpCommon.GetCurrentTimeT(),
      Mode = "TelemetryOnly"
    })
    if type(l_0_16) ~= "string" or l_0_16 == "" then
      bm.add_related_string("IISObservationError", l_0_17 or "Failed to serialize IIS observation", bm.RelatedStringBMReport)
    elseif not AppendToRollingQueue("WebContainmentObservedIIS", l_0_14, l_0_16, 3600, 100, 1) then
      bm.add_related_string("IISObservationError", "Failed to store IIS observation", bm.RelatedStringBMReport)
    end
  end
end
return mp.CLEAN
