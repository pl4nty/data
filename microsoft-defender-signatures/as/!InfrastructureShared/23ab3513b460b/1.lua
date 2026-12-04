-- Threat: !InfrastructureShared
-- Name: 23ab3513b460b
-- Type: 21
-- Includes: BMLuaLib

local function l_0_0()
  local l_1_0 = bm.get_current_process_startup_info()
  
  if isnull(l_1_0) or type(l_1_0.ppid) ~= "number" or l_1_0.ppid <= 0 then
    return false, nil
  end
  local l_1_1 = {
    l_1_0.ppid
  }
  local l_1_2 = {
    [l_1_0.ppid] = true
  }
  for l_1_3 = 1, 4 do
    local l_1_4 = {}
    for l_1_5, l_1_6 in ipairs(l_1_1) do
      local l_1_7, l_1_8 = pcall(bm.get_process_relationships, l_1_6)
      if l_1_7 and type(l_1_8) == "table" then
        for l_1_9, l_1_10 in ipairs(l_1_8) do
          if type(l_1_10) == "table" then
            local l_1_11 = type(l_1_10.image_path) == "string" and string.lower(l_1_10.image_path) or ""
            if l_1_11:match("\\w3wp%.exe$") then
              return true, l_1_10.cmd_line or ""
            end
            if type(l_1_10.ppid) == "number" and l_1_10.ppid > 0 and not l_1_2[l_1_10.ppid] then
              l_1_2[l_1_10.ppid] = true
              table.insert(l_1_4, l_1_10.ppid)
            end
          end
        end
      end
    end
    if #l_1_4 == 0 then
      break
    end
    l_1_1 = l_1_4
  end
  return false, nil
end

local l_0_1 = bm.get_current_process_startup_info()
if isnull(l_0_1) or type(l_0_1.command_line) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = l_0_1.command_line
local l_0_3 = string.lower(l_0_1.command_line)
local l_0_4, l_0_5 = l_0_0()
if not l_0_4 then
  return mp.CLEAN
end
local l_0_6 = l_0_3
local l_0_7 = l_0_2:match("[%-/][Ee][Nn][Cc][Oo][Dd][Ee][Dd][Cc][Oo][Mm][Mm][Aa][Nn][Dd]%s+[\"']?([%w+/=]+)") or l_0_2:match("[%-/][Ee][Nn][Cc]%s+[\"']?([%w+/=]+)")
if l_0_7 and 40 <= #l_0_7 then
  local l_0_8, l_0_9 = pcall(MpCommon.Base64Decode, l_0_7)
  if l_0_8 and type(l_0_9) == "string" and 0 < #l_0_9 then
    l_0_6 = l_0_6 .. "\n" .. string.lower(l_0_9:gsub("%z", ""))
  end
end
local l_0_10
if this_sigattrlog[7].matched and l_0_6:find("| sh", 1, true) then
  l_0_10 = "multi_dialect_base64_pipe_sh"
end
if not l_0_10 and this_sigattrlog[8].matched and l_0_6:match("%$%(%(%d+[%+%-%*/]%d+%)%)") then
  l_0_10 = "multi_dialect_bash_arith_on_win"
end
if not l_0_10 and l_0_6:find("writeallbytes", 1, true) and (l_0_6:find(".aspx", 1, true) or l_0_6:find(".ashx", 1, true) or l_0_6:find(".asmx", 1, true)) then
  l_0_10 = "ps_writeallbytes_webshell"
end
if not l_0_10 and l_0_6:find("tcplistener", 1, true) and (l_0_6:find("start", 1, true) or l_0_6:find("listen", 1, true)) then
  l_0_10 = "ps_local_tcplistener_under_w3wp"
end
if not l_0_10 and l_0_6:find("web.config", 1, true) and (l_0_6:find("connectionstring", 1, true) or l_0_6:find("select-string", 1, true) or l_0_6:find("password", 1, true)) then
  l_0_10 = "ps_webconfig_secret_scrape"
end
if not l_0_10 and this_sigattrlog[9].matched and (l_0_6:find("connectionstring", 1, true) or l_0_6:find("frombase64string", 1, true) or l_0_6:find("select-string", 1, true)) then
  l_0_10 = "curl_encoded_aspx_staging"
end
if not l_0_10 then
  return mp.CLEAN
end
bm.add_related_string("iis_chokepoint", l_0_10, bm.RelatedStringBMReport)
if type(l_0_5) == "string" and 0 < #l_0_5 then
  bm.add_related_string("iis_parent_cmdline", l_0_5, bm.RelatedStringBMReport)
end
pcall(bm_AddRelatedFileFromCommandLine, l_0_2, nil, nil, 1)
add_parents()
return mp.INFECTED
