-- Threat: !InfrastructureShared
-- Name: 19b370771965
-- Type: 21
-- Includes: SmbDllSideLoadInfra

if not Infrastructure_IsSmbDllCohortEnabled() then
  return mp.CLEAN
end
if Infrastructure_ReportSmbDllLoad(this_sigattrlog[1], false) ~= mp.INFECTED then
  return mp.CLEAN
end
return mp.INFECTED
