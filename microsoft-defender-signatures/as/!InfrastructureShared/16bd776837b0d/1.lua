-- Threat: !InfrastructureShared
-- Name: 16bd776837b0d
-- Type: 21
-- Includes: TechniqueTracker

if IsTacticObservedGlobal("credentialdumping_concrete") then
  return mp.INFECTED
end
return mp.CLEAN
