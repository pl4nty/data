-- Threat: !InfrastructureShared
-- Name: 1cdb3e48e5218
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not l_0_0.matched or type(l_0_0.utf8p2) ~= "string" or l_0_0.ppid == nil or type(l_0_0.timestamp) ~= "number" then
  return mp.CLEAN
end
local l_0_1
for l_0_2, l_0_3 in ipairs({
  this_sigattrlog[2],
  this_sigattrlog[3],
  this_sigattrlog[4],
  this_sigattrlog[5],
  this_sigattrlog[6],
  this_sigattrlog[7]
}) do
  if l_0_3.matched and type(l_0_3.timestamp) == "number" and (l_0_1 == nil or l_0_3.timestamp > l_0_1.timestamp) then
    l_0_1 = l_0_3
  end
end
if l_0_1 == nil or l_0_1.ppid ~= l_0_0.ppid or type(l_0_1.utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = l_0_1.utf8p1
if type(l_0_4) ~= "string" then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_4, "/([^/]+)$")
if l_0_5 ~= "bash" and l_0_5 ~= "dash" and l_0_5 ~= "sh" and l_0_5 ~= "ash" and l_0_5 ~= "ksh" and l_0_5 ~= "zsh" then
  return mp.CLEAN
end
local l_0_6 = l_0_1.timestamp - l_0_0.timestamp
if l_0_6 < 0 or 1200000000 < l_0_6 then
  return mp.CLEAN
end
local l_0_7 = l_0_1.utf8p2
if 8192 < #l_0_7 then
  return mp.CLEAN
end
local l_0_8 = string.match(l_0_7, "^%S+%s+(/[^%s\"'\\;|&<>]+)%s*$") or string.match(l_0_7, "^%S+%s+\"(/[^\"\\]+)\"%s*$") or string.match(l_0_7, "^%S+%s+'(/[^']+)'%s*$")
if l_0_8 == nil or l_0_8 ~= l_0_0.utf8p2 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1140", "WebWorkerDecodedScript")
TrackPidAndTechniqueBM("BM", "T1059.004", "WebWorkerDecodedScriptExec")
return mp.INFECTED
