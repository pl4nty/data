-- Threat: !InfrastructureShared
-- Name: !#TEL:Trojan:Win32/SmbDllProvenance.A
-- Type: 13
-- Includes: SmbDllSideLoadInfra
-- MpAttributes: RPF:TopLevelFile & BM_MZ_FILE & MpOnOpenOrCloseRtpScan

if not Infrastructure_IsSmbDllCohortEnabled() then
  return mp.CLEAN
end
if Infrastructure_ObserveSmbDllFile() ~= mp.INFECTED then
  return mp.CLEAN
end
return mp.INFECTED
