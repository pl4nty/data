-- Threat: !InfrastructureShared
-- Name: 84b32515a91e
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
