-- Threat: !InfrastructureShared
-- Name: 873d71d2b64bc
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetScannedPPID()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
local l_0_2 = {
  "sqlservr.exe"
}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_2) then
  return mp.CLEAN
end
local l_0_3 = mp.hstr_full_log()
if l_0_3 == nil then
  return mp.CLEAN
end
local l_0_4 = {
  proc_1 = l_0_3[1].matched,
  proc_2 = l_0_3[2].matched,
  proc_3 = l_0_3[3].matched,
  remote_1 = l_0_3[4].matched,
  remote_2 = l_0_3[5].matched,
  config_1 = l_0_3[6].matched,
  config_2 = l_0_3[7].matched,
  config_3 = l_0_3[8].matched,
  config_4 = l_0_3[9].matched,
  config_5 = l_0_3[10].matched,
  config_6 = l_0_3[11].matched,
  config_7 = l_0_3[12].matched,
  config_8 = l_0_3[13].matched,
  config_9 = l_0_3[14].matched,
  cloud_1 = l_0_3[15].matched,
  cloud_2 = l_0_3[16].matched,
  cloud_3 = l_0_3[17].matched,
  cloud_4 = l_0_3[18].matched,
  cloud_5 = l_0_3[19].matched,
  cloud_6 = l_0_3[20].matched,
  cloud_7 = l_0_3[21].matched,
  meta_1 = l_0_3[22].matched,
  meta_2 = l_0_3[23].matched,
  meta_3 = l_0_3[24].matched,
  meta_4 = l_0_3[25].matched,
  meta_5 = l_0_3[26].matched,
  sql_1 = l_0_3[27].matched,
  sql_2 = l_0_3[28].matched,
  sql_3 = l_0_3[29].matched,
  sql_4 = l_0_3[30].matched,
  sql_5 = l_0_3[31].matched,
  sql_6 = l_0_3[32].matched,
  sql_7 = l_0_3[33].matched,
  sql_8 = l_0_3[34].matched,
  collect_1 = l_0_3[35].matched,
  collect_3 = l_0_3[36].matched,
  collect_4 = l_0_3[37].matched,
  stage_1 = l_0_3[38].matched,
  stage_2 = l_0_3[39].matched,
  stage_3 = l_0_3[40].matched,
  stage_4 = l_0_3[41].matched,
  stage_5 = l_0_3[42].matched,
  tunnel_1 = l_0_3[43].matched,
  tunnel_2 = l_0_3[44].matched,
  tunnel_3 = l_0_3[45].matched,
  tunnel_4 = l_0_3[46].matched,
  tunnel_5 = l_0_3[47].matched,
  tunnel_6 = l_0_3[48].matched,
  download_1 = l_0_3[49].matched,
  download_3 = l_0_3[50].matched,
  download_4 = l_0_3[51].matched,
  exec_1 = l_0_3[52].matched,
  exec_2 = l_0_3[53].matched,
  exec_3 = l_0_3[54].matched,
  exec_4 = l_0_3[55].matched,
  exec_5 = l_0_3[56].matched,
  hidden_1 = l_0_3[57].matched,
  hidden_2 = l_0_3[58].matched,
  hidden_3 = l_0_3[59].matched,
  dbexec_2 = l_0_3[60].matched,
  dbexec_3 = l_0_3[61].matched,
  dbexec_4 = l_0_3[62].matched,
  dbexec_6 = l_0_3[63].matched,
  dbexfil_2 = l_0_3[64].matched,
  dbexfil_3 = l_0_3[65].matched,
  dbexfil_4 = l_0_3[66].matched,
  dbexfil_5 = l_0_3[67].matched,
  ps13_1 = l_0_3[68].matched,
  ps13_2 = l_0_3[69].matched,
  ps13_4 = l_0_3[70].matched,
  ps13_10 = l_0_3[71].matched,
  esc_1 = l_0_3[72].matched,
  esc_2 = l_0_3[73].matched,
  esc_4 = l_0_3[74].matched,
  esc_7 = l_0_3[75].matched,
  esc_8 = l_0_3[76].matched,
  esc_10 = l_0_3[77].matched
}

local function l_0_5(l_1_0)
  return l_0_4[l_1_0] == true
end

local function l_0_6(l_2_0)
  local l_2_1 = 0
  for l_2_2, l_2_3 in ipairs(l_2_0) do
    if l_0_5(l_2_3) then
      l_2_1 = l_2_1 + 1
    end
  end
  return l_2_1
end

local l_0_7 = {
  "proc_1",
  "proc_2",
  "proc_3"
}
local l_0_8 = {"remote_1", "remote_2"}
local l_0_9 = {
  "config_3",
  "config_4",
  "config_5",
  "config_6",
  "config_7",
  "config_8",
  "config_9"
}
local l_0_10 = {
  "cloud_2",
  "cloud_3",
  "cloud_4",
  "cloud_5",
  "cloud_6",
  "cloud_7"
}
local l_0_11 = {
  "sql_1",
  "sql_2",
  "sql_3",
  "sql_4",
  "sql_5",
  "sql_6",
  "sql_7",
  "sql_8"
}
local l_0_12 = {
  "collect_1",
  "config_2",
  "collect_3",
  "collect_4"
}
local l_0_13 = {
  "stage_1",
  "stage_2",
  "stage_3",
  "stage_4",
  "stage_5"
}
local l_0_14 = {
  "download_1",
  "download_3",
  "download_4"
}
if l_0_6(l_0_7) < 1 then
  return mp.CLEAN
end
if l_0_5("config_1") and l_0_5("config_2") and 2 <= l_0_6(l_0_9) then
  return mp.INFECTED
end
if l_0_5("cloud_1") and l_0_5("collect_1") and (l_0_5("collect_3") or l_0_5("stage_2")) then
  return mp.INFECTED
end
if 2 <= l_0_6(l_0_10) and 1 <= l_0_6(l_0_12) and 1 <= l_0_6(l_0_13) then
  return mp.INFECTED
end
if l_0_5("meta_1") and (l_0_5("meta_2") or l_0_5("meta_3") and l_0_5("meta_4")) then
  return mp.INFECTED
end
if (l_0_5("sql_1") or l_0_5("sql_2")) and 3 <= l_0_6(l_0_11) and 1 <= l_0_6(l_0_8) then
  return mp.INFECTED
end
if l_0_5("collect_4") and l_0_5("stage_1") and l_0_5("stage_5") and 1 <= l_0_6(l_0_8) then
  return mp.INFECTED
end
if l_0_5("collect_1") and l_0_5("collect_3") and (l_0_5("stage_2") or l_0_5("stage_3")) and (l_0_5("cloud_1") or 1 <= l_0_6(l_0_10)) then
  return mp.INFECTED
end
if l_0_5("tunnel_1") and l_0_5("tunnel_2") and l_0_5("tunnel_3") and l_0_5("tunnel_4") and l_0_5("tunnel_5") then
  return mp.INFECTED
end
if 1 <= l_0_6(l_0_14) and l_0_5("exec_1") and l_0_5("exec_2") and (l_0_5("exec_4") or l_0_5("exec_5")) then
  return mp.INFECTED
end
if l_0_5("tunnel_1") and l_0_5("tunnel_2") and l_0_5("hidden_1") and l_0_5("hidden_2") and l_0_5("hidden_3") then
  return mp.INFECTED
end
if l_0_5("download_1") and l_0_5("dbexec_2") and l_0_5("dbexec_3") and l_0_5("dbexec_6") and l_0_5("download_4") and l_0_5("dbexfil_2") and l_0_5("dbexfil_3") and (l_0_5("dbexfil_4") or l_0_5("dbexfil_5")) then
  return mp.INFECTED
end
if l_0_5("dbexec_2") and l_0_5("dbexec_3") and l_0_5("dbexec_4") and l_0_5("dbexec_6") and l_0_5("download_4") and l_0_5("dbexfil_2") and l_0_5("dbexfil_3") and l_0_5("dbexfil_5") then
  return mp.INFECTED
end
if l_0_5("ps13_1") and l_0_5("ps13_2") and l_0_5("stage_5") and l_0_5("ps13_4") and l_0_5("dbexfil_5") and l_0_5("download_4") and l_0_5("dbexfil_2") and l_0_5("dbexfil_3") and l_0_5("ps13_10") then
  return mp.INFECTED
end
if l_0_5("esc_1") and l_0_5("esc_2") and l_0_5("hidden_1") and l_0_5("esc_4") and l_0_5("esc_7") and l_0_5("esc_10") and l_0_5("download_3") and l_0_5("dbexfil_4") and (l_0_5("esc_8") or l_0_5("config_2")) then
  return mp.INFECTED
end
return mp.CLEAN
