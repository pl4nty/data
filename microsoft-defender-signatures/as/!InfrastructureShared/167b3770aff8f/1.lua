-- Threat: !InfrastructureShared
-- Name: 167b3770aff8f
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0, l_0_1
if this_sigattrlog[5].matched then
  l_0_0 = this_sigattrlog[5].utf8p2
  l_0_1 = "delimMarker"
elseif this_sigattrlog[6].matched then
  l_0_0 = this_sigattrlog[6].utf8p2
  l_0_1 = "delimMarker"
elseif this_sigattrlog[7].matched then
  l_0_0 = this_sigattrlog[7].utf8p2
  l_0_1 = "b64Marker"
elseif this_sigattrlog[8].matched then
  l_0_0 = this_sigattrlog[8].utf8p2
  l_0_1 = "Recon"
elseif this_sigattrlog[9].matched then
  l_0_0 = this_sigattrlog[9].utf8p2
  l_0_1 = "CurlHidden"
end
if l_0_0 and l_0_1 then
  if l_0_1 == "Recon" then
    l_0_0 = string.lower(l_0_0)
    if string.find(l_0_0, "id", 1, true) and string.find(l_0_0, "uname -a", 1, true) and string.find(l_0_0, "hostname", 1, true) then
      TrackPidAndTechniqueBM("BM", "AIToolkit", "ReconSequence")
    end
  elseif l_0_1 == "CurlHidden" then
    l_0_0 = string.lower(l_0_0)
    if string.match(l_0_0, "/tmp/%.[^/%.%s]") or string.match(l_0_0, "/tmp/[^%s]-/%.[^/%.%s]") then
      TrackPidAndTechniqueBM("BM", "AIToolkit", l_0_1)
    end
  else
    TrackPidAndTechniqueBM("BM", "AIToolkit", l_0_1)
  end
  return mp.INFECTED
end
return mp.CLEAN
