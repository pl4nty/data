-- Threat: !InfrastructureShared
-- Name: 19b304961b05
-- Type: 21
-- Includes: SmbDllSideLoadInfra

if not Infrastructure_IsSmbDllCohortEnabled() then
  return mp.CLEAN
end
if Infrastructure_ReportSmbDllLoad(this_sigattrlog[1], true) ~= mp.INFECTED then
  return mp.CLEAN
end
return mp.INFECTED
