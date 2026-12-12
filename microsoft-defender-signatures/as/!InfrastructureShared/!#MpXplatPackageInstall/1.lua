-- Threat: !InfrastructureShared
-- Name: !#MpXplatPackageInstall
-- Type: 13
-- MpAttributes: MpOnModifiedCloseRtpScan & RPF:TopLevelFile

local l_0_0 = string.lower(versioning.GetOrgID() or "")
if l_0_0 ~= "d7c7c745-195f-4223-9c7a-99fb420fd000" and l_0_0 ~= "1beec53c-4b52-4aec-a1b1-716d6da36984" and l_0_0 ~= "da82a2d8-0d12-41a6-b3dc-3b010c59f54a" then
  return mp.CLEAN
end
if l_0_0 == "d7c7c745-195f-4223-9c7a-99fb420fd000" and versioning.IsSampled(1000, false, false, false) ~= true then
  return mp.CLEAN
end

local function l_0_1(l_1_0)
  if l_1_0 == nil then
    return nil
  end
  l_1_0 = string.lower(l_1_0):gsub("\\", "/")
  return l_1_0:match("([^/]+)$")
end

local function l_0_2(l_2_0)
  if l_2_0 == nil then
    return nil
  end
  return string.lower(l_2_0):gsub("\\", "/")
end

local function l_0_3(l_3_0, l_3_1)
  return l_3_0 ~= nil and l_3_0:find(l_3_1, 1, true) ~= nil
end

local function l_0_4(l_4_0)
  local l_4_1 = {}
  if l_4_0 == nil then
    return l_4_1
  end
  for l_4_2 in l_4_0:gmatch("[^/]+") do
    l_4_1[#l_4_1 + 1] = l_4_2
  end
  return l_4_1
end

local function l_0_5(l_5_0)
  return (l_5_0:gsub("([^%w])", "%%%1"))
end

local function l_0_6(l_6_0)
  mp.set_mpattribute(l_6_0)
end

local l_0_7 = l_0_1(mp.get_contextdata(mp.CONTEXT_DATA_PROCESSNAME))
local l_0_8 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
local l_0_9 = l_0_2(mp.getfilename(mp.FILEPATH_QUERY_LOWERCASE))
if l_0_8 == nil or l_0_9 == nil then
  return mp.CLEAN
end
local l_0_10 = {
  dotnet = true,
  nuget = true,
  mono = true,
  ["mono-sgen64"] = true,
  msbuild = true
}
local l_0_11 = {cargo = true}
local l_0_12 = {php = true, composer = true}
local l_0_13 = {
  java = true,
  mvn = true,
  mvnw = true
}
local l_0_14 = {
  node = true,
  nodejs = true,
  npm = true,
  npx = true,
  pnpm = true,
  yarn = true,
  bun = true,
  corepack = true
}
local l_0_15 = {
  install = true,
  i = true,
  ci = true,
  add = true,
  update = true,
  up = true,
  upgrade = true,
  exec = true,
  dlx = true,
  x = true
}
local l_0_16 = {
  ["npm-cli.js"] = true,
  ["npx-cli.js"] = true,
  ["pnpm.cjs"] = true,
  ["pnpm.js"] = true,
  ["yarn.js"] = true,
  ["yarn.cjs"] = true,
  ["corepack.cjs"] = true,
  npm = true,
  npx = true,
  pnpm = true,
  yarn = true,
  corepack = true
}

local function l_0_17(l_7_0)
  for l_7_1 in l_7_0:gmatch("%S+") do
    if l_0_15[l_7_1] then
      return true
    end
  end
  return false
end

local function l_0_18(l_8_0, l_8_1)
  if l_8_0 == nil or l_8_1 == nil then
    return false
  end
  local l_8_2 = string.lower(l_8_1):gsub("[\"']", " ")
  if l_8_0 == "node" or l_8_0 == "nodejs" then
    local l_8_3
    for l_8_4 in l_8_2:gmatch("%S+") do
      local l_8_5 = l_0_1(l_8_4)
      if l_0_16[l_8_5] then
        l_8_3 = l_8_5
        break
      end
    end
    if l_8_3 == nil then
      return false
    end
    if l_8_3 == "npx" or l_8_3 == "npx-cli.js" then
      return true
    end
  elseif not l_0_14[l_8_0] then
    return false
  elseif l_8_0 == "npx" then
    return true
  end
  return l_0_17(l_8_2)
end

local function l_0_19(l_9_0, l_9_1)
  local l_9_2 = l_9_0
  for l_9_3 = 0, 5 do
    local l_9_4 = mp.GetProcessCommandLine(l_9_1)
    if l_0_18(l_9_2, l_9_4) then
      return true
    end
    if l_9_3 == 5 then
      break
    end
    local l_9_5 = mp.GetParentProcInfo(l_9_1)
    if l_9_5 == nil or l_9_5.ppid == nil then
      break
    end
    l_9_2 = l_0_1(l_9_5.image_path)
    l_9_1 = l_9_5.ppid
  end
  return false
end

if l_0_8 == "package.json" and l_0_7 ~= nil and l_0_14[l_0_7] and (l_0_3(l_0_9, "/node_modules/") or l_0_3(l_0_9, "/_npx/") or l_0_3(l_0_9, "/.npm/_cacache/tmp/")) then
  local l_0_20 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
  if l_0_20 ~= nil and l_0_19(l_0_7, l_0_20) then
    l_0_6("MpNodePackageInstall")
    return mp.INFECTED
  end
end
if l_0_8 == "metadata" and (l_0_3(l_0_9, ".dist-info/metadata") or l_0_3(l_0_9, "/pip-metadata-")) then
  l_0_6("MpPythonPackageInstall")
  return mp.INFECTED
end
if l_0_8 == "pkg-info" and (l_0_3(l_0_9, ".egg-info/pkg-info") or l_0_3(l_0_9, "/pip-install-")) then
  l_0_6("MpPythonPackageInstall")
  return mp.INFECTED
end
if l_0_8 == "record" and l_0_3(l_0_9, ".dist-info/record") then
  l_0_6("MpPythonPackageInstall")
  return mp.INFECTED
end

local function l_0_21(l_10_0)
  return l_10_0 ~= nil and l_10_0:match("^%d+%.%d+") ~= nil
end

local function l_0_22(l_11_0, l_11_1)
  local l_11_2 = l_0_4(l_11_0)
  local l_11_3 = #l_11_2
  if l_11_3 < 3 or l_11_2[l_11_3] ~= l_11_1 then
    return false
  end
  local l_11_4 = l_11_2[l_11_3 - 1]
  local l_11_5 = l_11_2[l_11_3 - 2]
  if not l_0_21(l_11_4) then
    return false
  end
  if l_11_1 == ".nupkg.metadata" then
    return l_11_5 ~= nil and l_11_5 ~= ""
  end
  return l_11_1 == l_11_5 .. ".nuspec"
end

if l_0_8:sub(-7) == ".nuspec" and l_0_8 ~= ".nuspec" and l_0_7 ~= nil and l_0_10[l_0_7] and l_0_22(l_0_9, l_0_8) then
  l_0_6("MpNuGetPackageInstall")
  return mp.INFECTED
end
if l_0_8 == ".nupkg.metadata" and l_0_7 ~= nil and l_0_10[l_0_7] and l_0_22(l_0_9, l_0_8) then
  l_0_6("MpNuGetPackageInstall")
  return mp.INFECTED
end
if l_0_8 == "cargo.toml" and l_0_7 ~= nil and l_0_11[l_0_7] and (l_0_3(l_0_9, "/registry/src/") or l_0_3(l_0_9, "/git/checkouts/") or l_0_3(l_0_9, "/vendor/")) then
  l_0_6("MpCargoPackageInstall")
  return mp.INFECTED
end
if l_0_8 == "composer.json" and l_0_3(l_0_9, "/vendor/") then
  l_0_6("MpComposerPackageInstall")
  return mp.INFECTED
end
if (l_0_8 == "installed.json" or l_0_8 == "installed.php" or l_0_8 == "installedversions.php") and l_0_3(l_0_9, "/vendor/composer/") and (l_0_7 == nil or l_0_12[l_0_7] or l_0_7 == "unzip") then
  l_0_6("MpComposerPackageInstall")
  return mp.INFECTED
end

local function l_0_23(l_12_0, l_12_1, l_12_2)
  if l_12_0 == l_12_1 .. "-" .. l_12_2 .. ".pom" then
    return true
  end
  if l_12_0:match("^" .. l_0_5(l_12_1 .. "-" .. l_12_2 .. "-") .. "[^/]+%.pom$") then
    return true
  end
  local l_12_3 = l_12_2:match("^(.*)%-snapshot$")
  if l_12_3 ~= nil then
    local l_12_4 = l_12_1 .. "-" .. l_12_3 .. "-"
    if l_12_0:match("^" .. l_0_5(l_12_4) .. "%d%d%d%d%d%d%d%d%.%d%d%d%d%d%d%-%d+%.pom$") then
      return true
    end
    if l_12_0:match("^" .. l_0_5(l_12_4) .. "%d%d%d%d%d%d%d%d%.%d%d%d%d%d%d%-%d+%-[^/]+%.pom$") then
      return true
    end
  end
  return false
end

local function l_0_24(l_13_0, l_13_1)
  local l_13_2 = l_0_4(l_13_0)
  local l_13_3 = #l_13_2
  if l_13_3 < 5 or l_13_2[l_13_3] ~= l_13_1 then
    return false
  end
  local l_13_4 = l_13_2[l_13_3 - 1]
  local l_13_5 = l_13_2[l_13_3 - 2]
  if l_13_5 == nil or l_13_5 == "" or l_13_4 == nil or l_13_4 == "" then
    return false
  end
  return l_0_23(l_13_1, l_13_5, l_13_4)
end

local l_0_26 = l_0_8:sub(-4) == ".pom" and l_0_24(l_0_9, l_0_8)
local l_0_28 = l_0_8:find(".pom.", 1, true) ~= nil and l_0_8:sub(-4) == ".tmp" and l_0_24(l_0_9:gsub("%.pom%..*%.tmp$", ".pom"), l_0_8:gsub("%.pom%..*%.tmp$", ".pom"))
if (l_0_26 or l_0_28) and l_0_7 ~= nil and l_0_13[l_0_7] then
  l_0_6("MpMavenPackageInstall")
  return mp.INFECTED
end
return mp.CLEAN
