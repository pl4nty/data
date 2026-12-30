-- Threat: !InfrastructureShared
-- Name: 100b3a2f25eae
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[1]
local l_0_1 = this_sigattrlog[2]
if not l_0_0.matched or not l_0_1.matched then
  return mp.CLEAN
end
if type(l_0_0.utf8p2) ~= "string" or type(l_0_1.utf8p2) ~= "string" or type(l_0_0.utf8p1) ~= "string" or type(l_0_1.utf8p1) ~= "string" or string.sub(l_0_0.utf8p1, -3) ~= "/cp" or string.sub(l_0_1.utf8p1, -4) ~= "/tar" or l_0_0.ppid == nil or l_0_0.ppid ~= l_0_1.ppid or type(l_0_0.timestamp) ~= "number" or type(l_0_1.timestamp) ~= "number" then
  return mp.CLEAN
end
local l_0_2 = l_0_1.timestamp - l_0_0.timestamp
if l_0_2 < 0 or 1200000000 < l_0_2 then
  return mp.CLEAN
end

local function l_0_3(l_1_0)
  local l_1_1 = {}
  if 8192 < #l_1_0 or string.find(l_1_0, "[\"'\\;|&<>%c]") then
    return l_1_1
  end
  for l_1_2 in string.gmatch(l_1_0, "%S+") do
    l_1_1[#l_1_1 + 1] = l_1_2
  end
  return l_1_1
end

local l_0_4 = l_0_3(l_0_0.utf8p2)
if #l_0_4 < 3 then
  return mp.CLEAN
end
local l_0_5 = {
  ["-a"] = true,
  ["-r"] = true,
  ["-R"] = true,
  ["-p"] = true,
  ["-f"] = true,
  ["-v"] = true
}
local l_0_6 = false
local l_0_7 = false
for l_0_8 = 2, #l_0_4 - 1 do
  local l_0_9 = l_0_4[l_0_8]
  if not l_0_6 and l_0_9 == "--" then
    l_0_6 = true
  elseif not l_0_6 and string.sub(l_0_9, 1, 1) == "-" then
    if not l_0_5[l_0_9] then
      return mp.CLEAN
    end
  else
    local l_0_10 = string.match(l_0_9, "([^/]+)$")
    if l_0_10 == "id_rsa" or l_0_10 == "id_ed25519" or l_0_10 == ".env" or l_0_10 == ".pgpass" or l_0_9 == "/etc/shadow" or string.match(l_0_9, "/%.aws/credentials$") or string.match(l_0_9, "%.pem$") then
      l_0_7 = true
    end
  end
end
if not l_0_7 then
  return mp.CLEAN
end
if string.sub(l_0_4[#l_0_4], 1, 1) == "-" then
  return mp.CLEAN
end
local l_0_11 = l_0_3(l_0_1.utf8p2)
if #l_0_11 < 4 then
  return mp.CLEAN
end
local l_0_12 = string.gsub(l_0_11[2], "^%-", "")
if not (not string.find(l_0_12, "[^czjJvf]") and string.find(l_0_12, "c", 1, true)) or string.sub(l_0_12, -1) ~= "f" or string.sub(l_0_11[3], 1, 1) == "-" then
  return mp.CLEAN
end
local l_0_13 = l_0_11[3]
if not string.match(l_0_13, "%.tar$") and not string.match(l_0_13, "%.tgz$") and not string.match(l_0_13, "%.tar%.gz$") and not string.match(l_0_13, "%.tar%.xz$") and not string.match(l_0_13, "%.tar%.bz2$") then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1552.001", "WebWorkerCollection")
TrackPidAndTechniqueBM("BM", "T1560.001", "WebWorkerCollectionArchive")
return mp.INFECTED
