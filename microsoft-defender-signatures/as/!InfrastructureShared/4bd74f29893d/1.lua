-- Threat: !InfrastructureShared
-- Name: 4bd74f29893d
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = mp.GetScannedPPID()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
l_0_1 = l_0_1:gsub("%^", "")
l_0_1 = l_0_1:gsub("'", "")
l_0_1 = l_0_1:gsub(",", "")
l_0_1 = l_0_1:gsub("%s+", " ")
local l_0_2 = {
  "service_account",
  "private_key",
  "private_key_id",
  "client_email",
  "client_secret",
  "refresh_token",
  "access_token",
  "api_key",
  "apikey",
  "connectionstring",
  "machinekey",
  "appsettings",
  "password",
  "secret",
  "credential",
  "firebase",
  "firebase_key.json",
  "web.config",
  "data source",
  "user id",
  "initial catalog",
  "authorization",
  "bearer",
  "aws_secret_access_key",
  "aws_access_key_id",
  "azure_client_secret"
}
local l_0_3 = {
  "readallbytes",
  "get-content",
  "writeallbytes",
  "writealltext",
  "tobase64string",
  "frombase64string",
  "out-file",
  "set-content"
}
local l_0_4 = {
  "net use",
  "admin$",
  "c$",
  "e$",
  "f$",
  ".ps1",
  ".json",
  ".config"
}
if not contains(l_0_1, l_0_2) then
  return mp.CLEAN
end
if not contains(l_0_1, l_0_3) then
  return mp.CLEAN
end
if not contains(l_0_1, l_0_4) then
  return mp.CLEAN
end
return mp.INFECTED
