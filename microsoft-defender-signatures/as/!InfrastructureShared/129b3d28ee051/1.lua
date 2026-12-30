-- Threat: !InfrastructureShared
-- Name: 129b3d28ee051
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not l_0_0.matched or type(l_0_0.utf8p2) ~= "string" or type(l_0_0.utf8p1) ~= "string" or string.sub(l_0_0.utf8p1, -7) ~= "/base64" or l_0_0.ppid == nil or type(l_0_0.timestamp) ~= "number" then
  return mp.CLEAN
end
local l_0_1
for l_0_2, l_0_3 in ipairs({
  this_sigattrlog[2],
  this_sigattrlog[3]
}) do
  if l_0_3.matched and type(l_0_3.timestamp) == "number" and (l_0_1 == nil or l_0_3.timestamp > l_0_1.timestamp) then
    l_0_1 = l_0_3
  end
end
if l_0_1 == nil or l_0_1.ppid ~= l_0_0.ppid or type(l_0_1.utf8p1) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = l_0_1.timestamp - l_0_0.timestamp
if l_0_4 < 0 or 1200000000 < l_0_4 then
  return mp.CLEAN
end
local l_0_5 = l_0_1.utf8p1
if not (not (4096 < #l_0_5) and string.sub(l_0_5, 1, 1) == "/" and string.match(l_0_5, "/%.[^/]+%.sh$")) or string.find(l_0_5, "/../", 1, true) or string.find(l_0_5, "/./", 1, true) then
  return mp.CLEAN
end
local l_0_6 = l_0_0.utf8p2
if 8192 < #l_0_6 or string.find(l_0_6, "[\"'\\;|&<>%c]") then
  return mp.CLEAN
end
local l_0_7 = false
local l_0_8 = true
local l_0_9 = false
for l_0_10 in string.gmatch(l_0_6, "%S+") do
  if l_0_8 then
    l_0_8 = false
  elseif l_0_10 == "--" then
    l_0_9 = true
  elseif not l_0_9 and (l_0_10 == "--decode" or string.match(l_0_10, "^%-[di]+$") and string.find(l_0_10, "d", 1, true)) then
    l_0_7 = true
  end
end
if not l_0_7 then
  return mp.CLEAN
end
local l_0_11 = bm.get_process_relationships(l_0_0.ppid)
if type(l_0_11) ~= "table" then
  return mp.CLEAN
end
for l_0_12, l_0_13 in ipairs(l_0_11) do
  local l_0_15 = type(l_0_13.image_path) == "string" and string.match(l_0_13.image_path, "/([^/]+)$")
  if l_0_13.ppid ~= nil and type(l_0_13.reason_ex) == "number" and mp.bitand(l_0_13.reason_ex, 1) == 1 and (l_0_15 == "bash" or l_0_15 == "dash" or l_0_15 == "sh" or l_0_15 == "ash" or l_0_15 == "ksh" or l_0_15 == "zsh") then
    bm.trigger_sig("WebWorkerDecodedHiddenScript", l_0_5, l_0_13.ppid)
  end
end
return mp.CLEAN
