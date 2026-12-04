-- Threat: !InfrastructureShared
-- Name: 27b37c11c3ea
-- Type: 21
-- Includes: SmbDllSideLoadInfra

if not Infrastructure_IsSmbDllCohortEnabled() then
  return mp.CLEAN
end
Infrastructure_ObserveSmbDllLogon(this_sigattrlog[1])
return mp.CLEAN
