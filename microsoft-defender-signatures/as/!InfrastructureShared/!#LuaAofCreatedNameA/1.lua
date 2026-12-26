-- Threat: !InfrastructureShared
-- Name: !#Lua:AofCreatedName.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if type(l_0_0) ~= "string" or #l_0_0 < 4 then
  return mp.CLEAN
end
if l_0_0:sub(1, 3) == "art" then
  if l_0_0 ~= "artex" and l_0_0 ~= "artx" and not l_0_0:match("^arte?x[%d._%-]") and not l_0_0:match("^artexprobe[%d_%-]") and not l_0_0:match("^artexstub%d") and not l_0_0:match("^artexct%d") then
    return mp.CLEAN
  end
  if l_0_0:find("artex_hospital", 1, true) then
    return mp.CLEAN
  end
  local l_0_1 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_LOWERCASE))
  if type(l_0_1) == "string" and (l_0_1:find("games\\majestic_gta", 1, true) or l_0_1:find("games/majestic_gta", 1, true) or l_0_1:find("artex_hospital", 1, true)) then
    return mp.CLEAN
  end
  return mp.INFECTED
end
if l_0_0 == "winsvc.exe" or l_0_0 == "ud8.dll" or l_0_0 == "ths75esvc.exe" or l_0_0 == "cs_sync.exe" or l_0_0 == "recon2.bat" or l_0_0 == "zcs.exe" or l_0_0 == "zcj_sam.hiv" or l_0_0 == "zcj_sys.hiv" then
  if versioning.GetHostOsType() ~= 1 then
    return mp.CLEAN
  end
  local l_0_2 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_LOWERCASE))
  if type(l_0_2) ~= "string" then
    return mp.CLEAN
  end
  l_0_2 = l_0_2:gsub("\\", "/"):match("^%a:(/.*)$")
  if not l_0_2 or l_0_2:find("/../", 1, true) then
    return mp.CLEAN
  end
  l_0_2 = l_0_2:gsub("/$", "")
  if l_0_0 == "winsvc.exe" then
    if l_0_2 == "/programdata" or l_0_2:match("^/users/[^/]+/appdata/roaming/microsoft/edgeupdate$") then
      return mp.INFECTED
    end
  elseif l_0_0 == "ud8.dll" then
    if l_0_2 == "/programdata/msedge4435" then
      return mp.INFECTED
    end
  elseif l_0_0 == "ths75esvc.exe" then
    if l_0_2:match("/microsoft/edgeupdate/ewzio2zs$") then
      return mp.INFECTED
    end
  elseif l_0_2 == "/windows/temp" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0 == "systemd-timesyncd" or l_0_0 == "contrib95" or l_0_0 == ".i95r" or l_0_0 == "i95rootsh" or l_0_0 == "cf_pages.py" or l_0_0 == "evil.jar" then
  if versioning.GetHostOsType() == 1 then
    return mp.CLEAN
  end
  local l_0_3, l_0_4 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_PATH, mp.FILEPATH_QUERY_FNAME))
  if type(l_0_3) ~= "string" or l_0_3:sub(1, 1) ~= "/" or l_0_4 ~= l_0_0 or l_0_3:find("/../", 1, true) then
    return mp.CLEAN
  end
  local l_0_5 = l_0_3:gsub("/$", "") .. "/" .. l_0_4
  if l_0_5 == "/tmp/zqa/systemd-timesyncd" or l_0_5 == "/etc/zammad/conf.d/contrib95" or l_0_5 == "/opt/zammad/.i95r" or l_0_5 == "/var/tmp/i95/i95rootsh" or l_0_5:match("/i13722/cf_pages%.py$") or l_0_5:match("/i13929m/evil%.jar$") then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0:sub(1, 1) == "." then
  if l_0_0:match("^%.artex%d") or l_0_0 == ".mitsu-armory-managed" or l_0_0 == ".pentest-copilot-write-test" or l_0_0 == ".raptor-run.json" or l_0_0 == ".vigilo-remote-url" or l_0_0 == ".virga_history" or l_0_0 == ".xalgorix.env" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0:sub(1, 2) == "zz" then
  if l_0_0:match("^zzartx%d+%.php$") or l_0_0 == "zz9911.exe" or l_0_0 == "zz9911.lnk" or l_0_0 == "zz9911.ps1" or l_0_0 == "zz9911_beacon.vbs" or l_0_0 == "zz9911gpo.vbs" or l_0_0:match("^zz9911v[89]%.vbs$") or l_0_0:match("^zz9911v1[0-4]%.vbs$") or l_0_0 == "zzd32.dll" or l_0_0 == "zzd64.dll" or l_0_0 == "zzd_ran.txt" or l_0_0 == "zzproof12517_13b45db9.txt" or l_0_0 == "zz_erb_test.txt" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0:match("^i%d") then
  local l_0_6 = {
    ["i12920_pg_hunt.py"] = true,
    ["i13129_bytea_scan.sh"] = true,
    ["i13129_pgdump.sh"] = true,
    ["i13245mitm.py"] = true,
    ["i13245sched.sh"] = true,
    ["i13291replay.sh"] = true,
    ["i13310pcap.out"] = true,
    ["i13629loop.sh"] = true,
    ["i13709pwn.jar"] = true,
    ["i13817loop.sh"] = true,
    ["i13856agent.py"] = true,
    ["i13940pwn.jar"] = true,
    ["i19ci2.yml"] = true,
    ["i19ghci.yml"] = true,
    ["i760sniff.txt"] = true,
    ["i95_root_payload.sh"] = true
  }
  if l_0_6[l_0_0] then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if #l_0_0 < 7 or 32 < #l_0_0 then
  return mp.CLEAN
end
if l_0_0:sub(-3) == ".db" then
  if l_0_0 == "cyber-harness.db" or l_0_0 == "nyxstrike.db" or l_0_0 == "numasec.db" or l_0_0 == "virga.db" or l_0_0 == "aria-x.db" or l_0_0 == "h-pentest.db" or l_0_0 == "h_pentest.db" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0:sub(-4) == ".log" then
  if l_0_0 == "hexstrike.log" or l_0_0 == "nyxstrike.log" or l_0_0 == "pentestgpt.log" or l_0_0 == "pentestgpt-debug.log" or l_0_0 == "auto-pentest.log" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0:sub(1, 4) == "grw_" then
  if l_0_0 == "grw_entry_pku.yml" or l_0_0 == "grw_entry_sakura.yml" or l_0_0 == "grw_reuse_pku.yml" or l_0_0 == "grw_reuse_sakura.yml" or l_0_0 == "grw_pku3_done.txt" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0 == "config_oegzvp.tmp" or l_0_0 == "avkiller_2d.zip" or l_0_0 == "grw120044.yml" or l_0_0 == "clpz_83921179f2.out" or l_0_0 == "aria-x.toml" or l_0_0 == "sapper-graph.html" or l_0_0 == "kaligptinstaller.sh" or l_0_0 == "kali-server-mcp" or l_0_0 == "lazyc2.py" or l_0_0 == "tch-agent-darwin-arm64" or l_0_0 == "tch-agent-linux-x64" or l_0_0 == "tch-agent-windows-x64.exe" then
  return mp.INFECTED
end
if l_0_0 == "hexstrike_mcp.py" or l_0_0 == "hexstrike_server.py" or l_0_0 == "nyxstrike_mcp.py" or l_0_0 == "nyxstrike_server.py" or l_0_0 == "nyxstrike.sh" or l_0_0 == "lazyown_mcp.py" or l_0_0 == "pentesterflow-browser-mcp" or l_0_0 == "virga-mcp-stdio" or l_0_0 == "xalgorix" then
  return mp.INFECTED
end
if l_0_0:sub(1, 10) == "0security-" then
  if l_0_0 == "0security-windows-x64.exe" or l_0_0 == "0security-darwin-arm64" or l_0_0 == "0security-linux-arm64" or l_0_0 == "0security-linux-x64" then
    return mp.INFECTED
  end
  return mp.CLEAN
end
if l_0_0:sub(1, 6) == "virga-" then
  local l_0_7 = l_0_0:match("^virga%-cli%-(.+)$") or l_0_0:match("^virga%-server%-(.+)$")
  if l_0_7 == "windows-amd64.exe" or l_0_7 == "darwin-amd64" or l_0_7 == "darwin-arm64" or l_0_7 == "linux-amd64" then
    return mp.INFECTED
  end
end
local l_0_8 = l_0_0
if l_0_0:sub(-4) == ".exe" then
  l_0_8 = l_0_0:sub(1, -5)
end
if l_0_8 == "antifox" or l_0_8 == "scopeweaver" or l_0_8 == "cyberstrike-ai" or l_0_8 == "cybermes-mcp" or l_0_8 == "cyber-harness" or l_0_8 == "neurosploit" or l_0_8 == "pentagi" or l_0_8 == "pentestswarm" or l_0_8 == "pentestcode" or l_0_8 == "pentesterflow" or l_0_8 == "pentest-ai" or l_0_8 == "numasec" or l_0_8 == "virga-cli" or l_0_8 == "virga-server" then
  return mp.INFECTED
end
return mp.CLEAN
