-- Threat: !InfrastructureShared
-- Name: 5c78dce524ed
-- Type: 21

if mp.GetHSTRCallerId() ~= mp.HSTR_CALLER_SMS then
  return mp.CLEAN
end
return mp.INFECTED
