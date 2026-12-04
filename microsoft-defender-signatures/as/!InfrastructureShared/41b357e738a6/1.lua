-- Threat: !InfrastructureShared
-- Name: 41b357e738a6
-- Type: 21
-- Includes: SmbDllSideLoadInfra

if not Infrastructure_IsSmbDllCohortEnabled() then
  return mp.CLEAN
end
if this_sigattrlog[1].matched then
  Infrastructure_ObserveSmbDllProcess(this_sigattrlog[1])
  return mp.CLEAN
end
if this_sigattrlog[2].matched then
  Infrastructure_ObserveSmbDllProcess(this_sigattrlog[2])
  return mp.CLEAN
end
if this_sigattrlog[3].matched then
  Infrastructure_ObserveSmbDllProcess(this_sigattrlog[3])
  return mp.CLEAN
end
return mp.CLEAN
