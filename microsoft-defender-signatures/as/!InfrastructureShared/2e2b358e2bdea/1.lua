-- Threat: !InfrastructureShared
-- Name: 2e2b358e2bdea
-- Type: 21

local l_0_0 = {
  ["cmd.exe"] = true,
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true,
  ["curl.exe"] = true,
  ["wget.exe"] = true
}
local l_0_1 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["php-cgi.exe"] = true,
  ["httpd.exe"] = true
}
local l_0_2 = bm.get_current_process_startup_info()
if type(l_0_2) ~= "table" or type(l_0_2.command_line) ~= "string" or #l_0_2.command_line > 4096 then
  return mp.CLEAN
end
local l_0_3 = string.lower(bm.get_imagepath() or "")
local l_0_4 = string.match(l_0_3, "([^\\]+)$") or l_0_3
if not l_0_0[l_0_4] then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_2.command_line)
local l_0_6 = string.find(l_0_5, "169.254.169.254", 1, true) or string.find(l_0_5, "metadata.google.internal", 1, true)
if not l_0_6 then
  return mp.CLEAN
end
local l_0_7
if string.find(l_0_5, "/metadata/identity/oauth2/token", 1, true) then
  l_0_7 = "azure-msi-token"
elseif string.find(l_0_5, "/latest/meta-data/iam/security-credentials", 1, true) then
  l_0_7 = "aws-iam-credentials"
elseif string.find(l_0_5, "/computemetadata/v1/instance/service-accounts", 1, true) then
  l_0_7 = "gcp-service-account"
end
if l_0_7 == nil then
  return mp.CLEAN
end
local l_0_8 = l_0_2.ppid
local l_0_9
local l_0_10 = 1
local l_0_11 = false
while l_0_10 <= 4 and l_0_8 ~= nil and l_0_9 == nil do
  local l_0_12, l_0_13 = pcall(mp.GetParentProcInfo, l_0_8)
  if not l_0_12 or type(l_0_13) ~= "table" or type(l_0_13.image_path) ~= "string" then
    l_0_8 = nil
  else
    local l_0_14 = string.match(string.lower(l_0_13.image_path), "([^\\]+)$") or ""
    if l_0_14 == "node.exe" or l_0_14 == "iisnode.exe" or l_0_14 == "dotnet.exe" then
      l_0_11 = true
    end
    if l_0_1[l_0_14] or string.match(l_0_14, "^tomcat%d*%.exe$") then
      l_0_9 = l_0_14
    else
      l_0_8 = l_0_13.ppid
    end
  end
  l_0_10 = l_0_10 + 1
end
if l_0_9 == nil then
  return mp.CLEAN
end
if l_0_11 and l_0_7 == "azure-msi-token" and string.match(l_0_5, "%$[%w_]+%s*=%s*invoke%-restmethod") then
  local l_0_15 = string.find(l_0_5, ">", 1, true) or string.find(l_0_5, "write-output", 1, true) or string.find(l_0_5, "write-host", 1, true) or string.find(l_0_5, "echo ", 1, true) or string.find(l_0_5, "out-file", 1, true) or string.find(l_0_5, "set-content", 1, true) or string.find(l_0_5, "add-content", 1, true) or string.find(l_0_5, "-outfile", 1, true) or string.find(l_0_5, "-method post", 1, true) or string.find(l_0_5, "invoke-webrequest", 1, true) or string.find(l_0_5, "uploadstring", 1, true)
  if not l_0_15 then
    return mp.CLEAN
  end
end
bm.add_related_string("ServerRoot", l_0_9, bm.RelatedStringBMReport)
bm.add_related_string("SafeKillTarget", l_0_4, bm.RelatedStringBMReport)
bm.add_related_string("ImdsTokenRequest", l_0_7, bm.RelatedStringBMReport)
return mp.INFECTED
