-- Threat: !InfrastructureShared
-- Name: 43d76fc10f8b
-- Type: 21

local l_0_0 = mp.hstr_full_log()
if type(l_0_0) ~= "table" then
  return mp.CLEAN
end
if not l_0_0[1] or not l_0_0[1].matched then
  return mp.CLEAN
end
local l_0_1 = mp.GetScannedPPID()
if type(l_0_1) ~= "string" or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = mp.GetProcessCommandLine(l_0_1)
if type(l_0_2) ~= "string" or l_0_2 == "" or 32768 < #l_0_2 then
  return mp.CLEAN
end

local function l_0_3(l_1_0)
  return string.match(string.lower(l_1_0), "[^\\/]+$") or ""
end

local l_0_4 = mp.GetParentProcInfo()
if type(l_0_4) ~= "table" or type(l_0_4.image_path) ~= "string" or l_0_3(l_0_4.image_path) ~= "w3wp.exe" or type(l_0_4.ppid) ~= "string" or l_0_4.ppid == "" or l_0_4.ppid == l_0_1 then
  return mp.CLEAN
end
local l_0_5 = mp.GetProcessCommandLine(l_0_4.ppid)
if type(l_0_5) ~= "string" or l_0_5 == "" or 32768 < #l_0_5 then
  return mp.CLEAN
end
local l_0_6 = MpCommon.CommandLineToArgv(l_0_5)
if type(l_0_6) ~= "table" then
  return mp.CLEAN
end
local l_0_7 = false
for l_0_8 = 2, #l_0_6 - 1 do
  if type(l_0_6[l_0_8]) == "string" and string.lower(l_0_6[l_0_8]) == "-ap" and type(l_0_6[l_0_8 + 1]) == "string" and string.lower(l_0_6[l_0_8 + 1]) == "defaultapppool" then
    l_0_7 = true
  end
end
if not l_0_7 then
  return mp.CLEAN
end
local l_0_9, l_0_10 = string.match(l_0_2, "^%s*\"([^\"]+)\"%s+(.+)$")
if l_0_9 == nil then
  l_0_9, l_0_10 = string.match(l_0_2, "^%s*([^%s]+)%s+(.+)$")
end
if l_0_9 == nil or l_0_3(l_0_9) ~= "cmd.exe" then
  return mp.CLEAN
end
local l_0_11 = false
while not l_0_11 do
  local l_0_12, l_0_13 = string.match(l_0_10, "^%s*(/[^%s]+)%s+(.+)$")
  if l_0_12 == nil then
    return mp.CLEAN
  end
  l_0_12 = string.lower(l_0_12)
  if l_0_12 == "/c" then
    l_0_11 = true
  elseif l_0_12 ~= "/d" and l_0_12 ~= "/s" and l_0_12 ~= "/q" then
    return mp.CLEAN
  end
  l_0_10 = l_0_13
end
if string.sub(l_0_10, 1, 1) == "\"" and string.sub(l_0_10, -1) == "\"" then
  local l_0_14 = string.find(l_0_10, "\"", 2, true)
  if l_0_14 == #l_0_10 or l_0_14 == 2 then
    l_0_10 = string.sub(l_0_10, 2, -2)
  end
end
local l_0_15 = MpCommon.CommandLineToArgv(l_0_10)
if type(l_0_15) ~= "table" or type(l_0_15[1]) ~= "string" then
  return mp.CLEAN
end
local l_0_16 = l_0_3(l_0_15[1])
local l_0_18 = l_0_16 == "curl" or l_0_16 == "curl.exe"
local l_0_20 = l_0_16 == "wget" or l_0_16 == "wget.exe"
if not l_0_18 and not l_0_20 then
  return mp.CLEAN
end
local l_0_21 = l_0_18 and {
  ["-H"] = "opaque",
  ["--header"] = "opaque",
  ["-A"] = "opaque",
  ["--user-agent"] = "opaque",
  ["-e"] = "opaque",
  ["--referer"] = "opaque",
  ["-u"] = "opaque",
  ["--user"] = "opaque",
  ["-x"] = true,
  ["--proxy"] = true,
  ["-m"] = true,
  ["--max-time"] = true,
  ["--connect-timeout"] = true,
  ["--retry"] = true,
  ["--retry-delay"] = true,
  ["--output-dir"] = true,
  ["--cacert"] = true,
  ["--capath"] = true,
  ["--resolve"] = true,
  ["--connect-to"] = true
} or {
  ["-U"] = "opaque",
  ["--user-agent"] = "opaque",
  ["--header"] = "opaque",
  ["--referer"] = "opaque",
  ["-T"] = true,
  ["--timeout"] = true,
  ["-t"] = true,
  ["--tries"] = true,
  ["--waitretry"] = true,
  ["-P"] = true,
  ["--directory-prefix"] = true,
  ["--ca-certificate"] = true
}
local l_0_22 = l_0_18 and {
  ["--location"] = true,
  ["--silent"] = true,
  ["--show-error"] = true,
  ["--fail"] = true,
  ["--insecure"] = true,
  ["--compressed"] = true,
  ["--no-progress-meter"] = true,
  ["--create-dirs"] = true,
  ["--retry-connrefused"] = true
} or {
  ["--quiet"] = true,
  ["--no-verbose"] = true,
  ["--verbose"] = true,
  ["--no-check-certificate"] = true,
  ["--continue"] = true,
  ["-nv"] = true
}
local l_0_23 = false
local l_0_24 = false
local l_0_25 = true
local l_0_26 = false
local l_0_27 = l_0_18 and "^%-[sSfLkvq]*o(.*)$" or "^%-[qv]*O(.*)$"
local l_0_28 = l_0_18 and "^%-[sSfLkvq]+$" or "^%-[qv]+$"
local l_0_29 = 2
while l_0_29 <= #l_0_15 do
  local l_0_30 = l_0_15[l_0_29]
  if type(l_0_30) ~= "string" then
    return mp.CLEAN
  end
  local l_0_31, l_0_32 = string.match(l_0_30, "^(%-%-[^=]+)=(.*)$")
  l_0_31 = l_0_31 or l_0_30
  local l_0_33 = string.match(l_0_30, l_0_27)
  if l_0_25 and string.sub(l_0_30, 1, 1) == "-" then
    l_0_26 = false
  end
  if l_0_25 and l_0_30 == "--" then
    l_0_25 = false
  elseif l_0_25 and (l_0_33 ~= nil or l_0_18 and l_0_31 == "--output" or l_0_20 and l_0_31 == "--output-document") then
    if l_0_33 ~= nil then
      l_0_32 = l_0_33 ~= "" and l_0_33 or nil
    end
    if l_0_32 == nil then
      l_0_29 = l_0_29 + 1
      l_0_32 = l_0_15[l_0_29]
    end
    if type(l_0_32) ~= "string" or l_0_32 == "" then
      return mp.CLEAN
    end
    local l_0_34 = string.match(string.lower(l_0_32), "([^\\/:]+):?$")
    l_0_24 = l_0_32 ~= "-" and l_0_34 ~= nil and l_0_34 ~= "nul" and not string.match(l_0_34, "^nul%.")
  elseif l_0_25 and l_0_18 and (l_0_30 == "--remote-name" or string.match(l_0_30, "^%-[sSfLkvq]*O[sSfLkvq]*$")) then
    l_0_24 = true
  elseif l_0_25 and l_0_18 and l_0_31 == "--url" then
    if l_0_32 == nil then
      l_0_29 = l_0_29 + 1
      l_0_32 = l_0_15[l_0_29]
    end
    if type(l_0_32) ~= "string" then
      return mp.CLEAN
    end
    l_0_23 = l_0_23 or string.match(string.lower(l_0_32), "^https?://[^/%s?#]+") ~= nil
  elseif l_0_25 and string.sub(l_0_30, 1, 1) == "-" then
    local l_0_35 = string.sub(l_0_30, 1, 2)
    local l_0_36 = l_0_21[l_0_31] or l_0_21[l_0_35]
    if l_0_36 then
      if l_0_21[l_0_35] and 2 < #l_0_30 then
        l_0_32 = string.sub(l_0_30, 3)
      end
      if l_0_32 == nil then
        l_0_29 = l_0_29 + 1
        l_0_32 = l_0_15[l_0_29]
      end
      if type(l_0_32) ~= "string" or l_0_32 == "" then
        return mp.CLEAN
      end
      l_0_26 = l_0_36 == "opaque"
    elseif l_0_32 ~= nil or not l_0_22[l_0_31] and not string.match(l_0_30, l_0_28) then
      return mp.CLEAN
    end
  elseif not l_0_26 and string.match(string.lower(l_0_30), "^https?://[^/%s?#]+") then
    l_0_23 = true
  end
  l_0_29 = l_0_29 + 1
end
if not l_0_23 or not l_0_24 then
  return mp.CLEAN
end
return mp.INFECTED
