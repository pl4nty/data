-- Threat: !InfrastructureShared
-- Name: 84b3e6fe9549
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = string.lower(bm.get_imagepath() or "")
if not string.find(r0_0, "\\rave-desktop\\", 1, true) and not string.match(r0_0, "\\rave%.exe$") then
  if string.match(r0_0, "\\system32\\dns%.exe$") then
    return mp.CLEAN
  end
  local r0_1 = string.match(r0_0, "([^\\]+)$") or r0_0
  if r0_1 ~= "dns.exe"
    and r0_1 ~= "named.exe"
    and r0_1 ~= "unbound.exe"
    and r0_1 ~= "warp-svc.exe"
    and not string.find(r0_0, "\\windnsplugin\\", 1, true) then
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
    r0_1 = string.match
    r0_1 = r0_1(r0_0, "([^\\]+)$") or r0_0
    local r0_4 = {
      ["chrome.exe"] = true, ["msedge.exe"] = true, ["msedgewebview2.exe"] = true,
      ["firefox.exe"] = true, ["browser.exe"] = true, ["brave.exe"] = true, ["opera.exe"] = true,
      ["vivaldi.exe"] = true, ["iexplore.exe"] = true, ["node.exe"] = true, ["bun.exe"] = true,
      ["deno.exe"] = true, ["nslookup.exe"] = true, ["dig.exe"] = true, ["ping.exe"] = true,
      ["dnscryptproxy.exe"] = true, ["dnscrypt-proxy.exe"] = true, ["zsatunnel.exe"] = true,
      ["tailscaled.exe"] = true, ["coredns.exe"] = true, ["adguardhome.exe"] = true,
      ["infatica_agent.exe"] = true, ["host-switch.exe"] = true, ["com.docker.backend.exe"] = true,
      ["xray.exe"] = true, ["sing-box.exe"] = true
    }
    if not r0_4[r0_1]
      and not string.match(r0_1, "^pythonw?[%d%.]*%.exe$")
      and not string.find(r0_1, "torrent", 1, true)
      and not string.match(r0_1, "^domainworker%.") then
      bm.add_related_string("ArtexInfraDnsSet", "hosted", bm.RelatedStringBMReport)
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
