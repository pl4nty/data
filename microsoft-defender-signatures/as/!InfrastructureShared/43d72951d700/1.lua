-- Threat: !InfrastructureShared
-- Name: 43d72951d700
-- Type: 21

local l_0_0 = mp.GetParentProcInfo()
if type(l_0_0) ~= "table" then
  return mp.CLEAN
end
if type(l_0_0.image_path) == "string" then
  local l_0_1 = string.match(string.lower(l_0_0.image_path), "([^\\\\]+)$")
  if l_0_1 == "w3wp.exe" then
    return mp.INFECTED
  end
end
if type(l_0_0.ppid) == "string" and l_0_0.ppid ~= "" then
  local l_0_2 = mp.GetParentProcInfo(l_0_0.ppid)
  if type(l_0_2) == "table" and type(l_0_2.image_path) == "string" then
    local l_0_3 = string.match(string.lower(l_0_2.image_path), "([^\\\\]+)$")
    if l_0_3 == "w3wp.exe" then
      return mp.INFECTED
    end
  end
end
return mp.CLEAN
