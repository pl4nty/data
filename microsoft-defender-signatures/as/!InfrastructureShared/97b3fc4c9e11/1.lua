-- Threat: !InfrastructureShared
-- Name: 97b3fc4c9e11
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = false
if this_sigattrlog[1].matched then
  local l_0_1 = this_sigattrlog[1].utf8p1
  if l_0_1 ~= nil and string.find(l_0_1, "^/tmp/arx_[a-z0-9_]+%.sh$") ~= nil then
    l_0_0 = true
  end
end
if not l_0_0 and this_sigattrlog[2].matched then
  local l_0_2 = this_sigattrlog[2].utf8p1
  if l_0_2 ~= nil and (string.find(l_0_2, "^/tmp/jetty/artexq/[A-Za-z0-9%._%-]+%.java$") ~= nil or string.find(l_0_2, "^/tmp/jetty/artexq/[A-Za-z0-9%._%-]+%.b64$") ~= nil or string.find(l_0_2, "^/tmp/jetty/artexq/[A-Za-z0-9%._%-]+%.class$") ~= nil or string.find(l_0_2, "^/tmp/jetty/artexq/[A-Za-z0-9%._%-]+%.jar$") ~= nil) then
    l_0_0 = true
  end
end
if not l_0_0 and this_sigattrlog[3].matched then
  local l_0_3 = this_sigattrlog[3].utf8p1
  if l_0_3 ~= nil and string.find(l_0_3, "tomcat", 1, true) and string.find(l_0_3, "/webapps/", 1, true) and string.find(l_0_3, "/[A-Za-z0-9%._%-]*tomcat[A-Za-z0-9%._%-]*/webapps/[^/]+/artx%d%d%d%d+_[A-Za-z0-9_%-]+%.jspx$") ~= nil then
    l_0_0 = true
  end
end
if not l_0_0 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1505.003", "AiArtexWebArtifact")
add_parents()
return mp.INFECTED
