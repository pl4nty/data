-- Threat: !InfrastructureShared
-- Name: 69b3baa0b343
-- Type: 21
-- Includes: BMLuaLib

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local function r0_0(p1_0)
  if type(p1_0) == "string" and p1_0 ~= "" and not (#p1_0 > 65536) then
    local r1_0 = string.lower(p1_0)
    local r1_1 = string.gsub(r1_0, "[%^,\"']", "")
    if string.find(r1_1, "%s/c%s") then
      local r1_2 = string.gsub(r1_1, "%s+", "")
      local r1_3 = string.gsub(r1_2, "[^a-z0-9]", "")
      local r1_4 = contains(r1_2, "for/f")
        and (contains(r1_2, "do@") or containsall(r1_2, { "do(echo", ">", "&&" }))
      local r1_5 = r1_4 and containsall(r1_3, { "curl", "protodefault", "delims" })
      local r1_6 = r1_4
        and containsall(r1_3, { "call", "fin", "ger" })
        and contains(r1_3, { "delims", "tokens" })
      local r1_7 = contains(r1_2, "fing*.exe")
        or contains(r1_0, { "&#x0c;ing*.exe", "\012ing*.exe" })
      local r1_8 = r1_7 and containsall(r1_2, { "for", "do@", ">", "&&", "start/min" })
      local r1_9 = containsall(r1_3, { "set", "curl", "start" })
      r1_9 = r1_9 and containsall(r1_2, { "/v:on", "-o", "&" })
      local r1_10 = containsall(r1_2, { "in(cu)do", "in(sta)do", "-o", "&&" })
      local r1_11 = containsall(r1_3, { "bitsadmin", "transfer", "download", "start" })
        and contains(r1_2, "&&")
      local r1_12, r1_13 = string.gsub(r1_2, ":~", "")
      local r1_14 = r1_13 >= 3
        and containsall(r1_3, { "set", "call", "start" })
        and contains(r1_2, "|%comspec%")
      local r1_15 = containsall(r1_3, { "msiexec", "tokens", "delims", "http" })
        and containsall(r1_2, { "for/f", "delims=@" })
        and string.find(r1_2, "docmd/c%%[a-z]%%[a-z]") ~= nil
      return r1_5 or r1_6 or r1_8 or r1_9 or r1_10 or r1_11 or r1_14 or r1_15
    end
    return false
  end
  return false
end

local r0_1 = nil
local r0_2 = { this_sigattrlog[1] or {}, this_sigattrlog[2] or {} }
for r0_3, r0_4 in ipairs(r0_2) do
  if r0_4.matched == true
    and type(r0_4.utf8p1) == "string"
    and r0_4.utf8p1 ~= ""
    and r0_0(r0_4.utf8p2) then
    local r0_5, r0_6 = mp.CheckUrl(r0_4.utf8p1)
    if r0_5 ~= 1 or r0_6 ~= 1 then
      r0_1 = r0_4
      break
    end
  end
end
if r0_1 == nil then
  return mp.CLEAN
end
bm.add_related_string("clip_cmd", r0_1.utf8p2, bm.RelatedStringBMReport)
bm.add_related_string("source_url", r0_1.utf8p1, bm.RelatedStringBMReport)
return mp.INFECTED
