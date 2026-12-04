-- Threat: !InfrastructureShared
-- Name: 69b3ec31007e
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = this_sigattrlog[1].matched and this_sigattrlog[1]
  or this_sigattrlog[2].matched and this_sigattrlog[2]
  or this_sigattrlog[3].matched and this_sigattrlog[3]
if r0_0 then
  local r0_1 = r0_0.utf8p1
  if type(r0_1) == "string" and r0_1 ~= "" then
    local r0_2 = nil
    if string.sub(r0_1, 1, 1) == "/" then
      r0_2 = string.match(r0_1, "([^/]+)$")
    else
      r0_2 = string.match(r0_1, "([^\\/]+)$")
    end
    if r0_2 == nil then
      return mp.CLEAN
    end
    r0_2 = string.lower(r0_2)
    if string.sub(r0_2, 1, 4) == "artx"
      or string.sub(r0_2, 1, 5) == "artix"
      or string.sub(r0_2, 1, 5) == "artex" then
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
