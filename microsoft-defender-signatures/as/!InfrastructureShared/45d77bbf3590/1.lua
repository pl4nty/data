-- Threat: !InfrastructureShared
-- Name: 45d77bbf3590
-- Type: 21

local l_0_0 = mp.hstr_full_log()
if type(l_0_0) ~= "table" then
  return mp.CLEAN
end
local l_0_1 = l_0_0[1] and l_0_0[1].matched
local l_0_2 = l_0_0[2] and l_0_0[2].matched
if not l_0_1 and not l_0_2 then
  return mp.CLEAN
end
local l_0_3 = mp.GetScannedPPID()
if type(l_0_3) ~= "string" or l_0_3 == "" then
  return mp.CLEAN
end
local l_0_4 = mp.GetProcessCommandLine(l_0_3)
if type(l_0_4) ~= "string" or l_0_4 == "" or 32768 < #l_0_4 then
  return mp.CLEAN
end
local l_0_5 = MpCommon.CommandLineToArgv(l_0_4)
if type(l_0_5) ~= "table" or type(l_0_5[1]) ~= "string" then
  return mp.CLEAN
end

local function l_0_6(l_1_0)
  return string.match(string.lower(l_1_0), "[^\\/]+$") or ""
end

local l_0_7 = l_0_1 and {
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
local l_0_8 = l_0_1 and {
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
local l_0_9 = false
local l_0_10 = false
local l_0_11 = true
local l_0_12 = false
local l_0_13 = l_0_1 and "^%-[sSfLkvq]*o(.*)$" or "^%-[qv]*O(.*)$"
local l_0_14 = l_0_1 and "^%-[sSfLkvq]+$" or "^%-[qv]+$"
local l_0_15 = 2
while l_0_15 <= #l_0_5 do
  local l_0_16 = l_0_5[l_0_15]
  if type(l_0_16) ~= "string" then
    return mp.CLEAN
  end
  local l_0_17, l_0_18 = string.match(l_0_16, "^(%-%-[^=]+)=(.*)$")
  l_0_17 = l_0_17 or l_0_16
  local l_0_19 = string.match(l_0_16, l_0_13)
  if l_0_11 and string.sub(l_0_16, 1, 1) == "-" then
    l_0_12 = false
  end
  if l_0_11 and l_0_16 == "--" then
    l_0_11 = false
  elseif l_0_11 and (l_0_19 ~= nil or l_0_1 and l_0_17 == "--output" or l_0_2 and l_0_17 == "--output-document") then
    if l_0_19 ~= nil then
      l_0_18 = l_0_19 ~= "" and l_0_19 or nil
    end
    if l_0_18 == nil then
      l_0_15 = l_0_15 + 1
      l_0_18 = l_0_5[l_0_15]
    end
    if type(l_0_18) ~= "string" or l_0_18 == "" then
      return mp.CLEAN
    end
    local l_0_20 = string.match(string.lower(l_0_18), "([^\\/:]+):?$")
    l_0_10 = l_0_18 ~= "-" and l_0_20 ~= nil and l_0_20 ~= "nul" and not string.match(l_0_20, "^nul%.")
  elseif l_0_11 and l_0_1 and (l_0_16 == "--remote-name" or string.match(l_0_16, "^%-[sSfLkvq]*O[sSfLkvq]*$")) then
    l_0_10 = true
  elseif l_0_11 and l_0_1 and l_0_17 == "--url" then
    if l_0_18 == nil then
      l_0_15 = l_0_15 + 1
      l_0_18 = l_0_5[l_0_15]
    end
    if type(l_0_18) ~= "string" then
      return mp.CLEAN
    end
    l_0_9 = l_0_9 or string.match(string.lower(l_0_18), "^https?://[^/%s?#]+") ~= nil
  elseif l_0_11 and string.sub(l_0_16, 1, 1) == "-" then
    local l_0_21 = string.sub(l_0_16, 1, 2)
    local l_0_22 = l_0_7[l_0_17] or l_0_7[l_0_21]
    if l_0_22 then
      if l_0_7[l_0_21] and 2 < #l_0_16 then
        l_0_18 = string.sub(l_0_16, 3)
      end
      if l_0_18 == nil then
        l_0_15 = l_0_15 + 1
        l_0_18 = l_0_5[l_0_15]
      end
      if type(l_0_18) ~= "string" or l_0_18 == "" then
        return mp.CLEAN
      end
      l_0_12 = l_0_22 == "opaque"
    elseif l_0_18 ~= nil or not l_0_8[l_0_17] and not string.match(l_0_16, l_0_14) then
      return mp.CLEAN
    end
  elseif not l_0_12 and string.match(string.lower(l_0_16), "^https?://[^/%s?#]+") then
    l_0_9 = true
  end
  l_0_15 = l_0_15 + 1
end
if not l_0_9 or not l_0_10 then
  return mp.CLEAN
end
local l_0_23 = mp.GetParentProcInfo()
if type(l_0_23) ~= "table" or type(l_0_23.image_path) ~= "string" or type(l_0_23.ppid) ~= "string" or l_0_23.ppid == "" or l_0_23.ppid == l_0_3 then
  return mp.CLEAN
end
if l_0_6(l_0_23.image_path) == "cmd.exe" then
  local l_0_24 = l_0_23.ppid
  l_0_23 = mp.GetParentProcInfo(l_0_24)
  if type(l_0_23) ~= "table" or type(l_0_23.image_path) ~= "string" or type(l_0_23.ppid) ~= "string" or l_0_23.ppid == "" or l_0_23.ppid == l_0_3 or l_0_23.ppid == l_0_24 then
    return mp.CLEAN
  end
end
if l_0_6(l_0_23.image_path) ~= "w3wp.exe" then
  return mp.CLEAN
end
return mp.INFECTED
