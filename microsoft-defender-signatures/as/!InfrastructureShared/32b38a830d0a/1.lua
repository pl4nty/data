-- Threat: !InfrastructureShared
-- Name: 32b38a830d0a
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = string.lower(bm.get_imagepath() or "")
if not string.match(r0_0, "\\system32\\dns%.exe$")
  and not string.find(r0_0, "\\rave-desktop\\", 1, true)
  and not string.match(r0_0, "\\rave%.exe$") then
  local r0_1 = string.match(r0_0, "([^\\]+)$") or r0_0
  if r0_1 ~= "dns.exe"
    and r0_1 ~= "named.exe"
    and r0_1 ~= "unbound.exe"
    and r0_1 ~= "warp-svc.exe"
    and not string.find(r0_0, "\\windnsplugin\\", 1, true) then
    if r0_1 ~= "infatica_agent.exe" and r0_1 ~= "host-switch.exe" then
      if r0_1 == "svchost.exe" then
        local r0_2 = bm.get_current_process_startup_info()
        local r0_3 = type(r0_2)
        r0_3 = r0_3 == "table"
          and type(r0_2.command_line) == "string"
          and string.lower(r0_2.command_line)
          or ""
        if string.find(r0_3, "dnscache", 1, true) or string.find(r0_3, "networkservice", 1, true) then
          return mp.CLEAN
        end
      end
      bm.add_related_string("ArtexInfraDnsSet", "named", bm.RelatedStringBMReport)
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
