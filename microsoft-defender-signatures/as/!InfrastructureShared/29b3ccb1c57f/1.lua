-- Threat: !InfrastructureShared
-- Name: 29b3ccb1c57f
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
local l_0_2 = string.match(l_0_1, "/tn%s+\"([^\"]+)\"") or string.match(l_0_1, "/tn%s+(%S+)")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_2, "([^\\]+)$") or l_0_2
if string.match(l_0_3, "^artex%-llm") or string.match(l_0_3, "^artex worker autoscale") or string.match(l_0_3, "^artex%-ensure%-pagefile") then
  return mp.CLEAN
end
if string.match(l_0_3, "^artex") or string.match(l_0_3, "^artx") or string.match(l_0_3, "^arx%d") or string.match(l_0_3, "^pm_i%d") then
  if l_0_2 == "artex server" or l_0_2 == "artextunnel" then
    local l_0_4 = bm.get_imagepath()
    if type(l_0_4) == "string" and l_0_4:lower():match("\\powershell%.exe$") then
      local l_0_5, l_0_6 = pcall(mp.GetParentProcInfo)
      if l_0_5 and type(l_0_6) == "table" and type(l_0_6.image_path) == "string" then
        local l_0_7 = l_0_6.image_path:lower():match("([^\\]+)$")
        if l_0_2 == "artex server" and l_0_7 == "deepseek harness.exe" or l_0_2 == "artextunnel" and l_0_7 == "opencode-pty.exe" then
          return mp.CLEAN
        end
      end
    end
  end
  bm.add_related_string("ArtexTaskName", l_0_2, bm.RelatedStringBMReport)
  return mp.INFECTED
end
return mp.CLEAN
