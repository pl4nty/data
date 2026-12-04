-- Threat: !InfrastructureShared
-- Name: 3741f95e88c2
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = "%d+%.%d+"
if string.match(l_0_0, "^Mozilla/5%.0 %(Windows NT %d+%.%d+; Win%d+; x%d+%) Cybermes/" .. l_0_1 .. " %(Recon Crawler%)$") == nil and string.match(l_0_0, "^Mozilla/5%.0 %(Windows NT %d+%.%d+; Win%d+; x%d+%) Cybermes/" .. l_0_1 .. " %(Security Assessment%)$") == nil and string.match(l_0_0, "^Mozilla/5%.0 %(Windows NT %d+%.%d+; Win%d+; x%d+%) Cybermes/" .. l_0_1 .. " %(API Fuzzer%)$") == nil and string.match(l_0_0, "^Mozilla/5%.0 %(Windows NT %d+%.%d+; Win%d+; x%d+%) Cybermes/" .. l_0_1 .. " %(Subdomain Recon%)$") == nil and string.match(l_0_0, "^Cybermes%-AIGateway%-Auditor/" .. l_0_1 .. "$") == nil and string.match(l_0_0, "^Cybermes%-ExamAuditor/" .. l_0_1 .. "$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
