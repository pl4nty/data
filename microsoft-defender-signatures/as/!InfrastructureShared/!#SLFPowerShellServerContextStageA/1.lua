-- Threat: !InfrastructureShared
-- Name: !#SLF:PowerShell/ServerContextStage.A
-- Type: 13
-- Includes: TechniqueTracker
-- MpAttributes: MpIsAMSIScan

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local function r0_0(p1_0)
  return type(p1_0) == "string"
    and string.match(p1_0, "^pid:[1-9]%d*,ProcessStart:[1-9]%d*$") ~= nil
end

local function r0_1(p2_0)
  if type(p2_0) ~= "string" then
    return
  end
  return string.match(string.lower(p2_0), "([^\\/]+)$")
end

local function r0_2(p3_0)
  return p3_0 == "powershell.exe" or p3_0 == "pwsh.exe"
end

local r0_3 = {
  ["w3wp.exe"] = "w3wp", ["iisexpress.exe"] = "iisexpress", ["httpd.exe"] = "httpd",
  ["nginx.exe"] = "nginx", ["php-cgi.exe"] = "php", ["php.exe"] = "php",
  ["sqlservr.exe"] = "sqlservr", ["sqlagent.exe"] = "sqlagent", ["java.exe"] = "java",
  ["javaw.exe"] = "javaw", ["wsmprovhost.exe"] = "wsmprovhost", ["winrshost.exe"] = "winrshost"
}

local function r0_4(p4_0)
  return r0_3[p4_0] or p4_0 and string.match(p4_0, "^(tomcat)%d*%.exe$")
end

local function r0_5(p5_0, p5_1)
  local r5_0 = r0_1(MpCommon.GetImagePathFromPid(p5_0))
  if r5_0 ~= "wsmprovhost.exe" and r5_0 ~= "winrshost.exe" then
    if r0_2(r5_0) then
      local r5_1 = mp.GetParentProcInfo(p5_0)
      if type(r5_1) == "table" and r0_0(r5_1.ppid) and r5_1.ppid ~= p5_0 then
        local r5_2 = r0_1(r5_1.image_path)
        local r5_3 = r0_4(r5_2)
        if r5_3 then
          return r5_3, "1"
        end
        if r5_2 ~= "cmd.exe" and not r0_2(r5_2) then
          return nil
        end
        local r5_4 = mp.GetParentProcInfo(r5_1.ppid)
        if type(r5_4) == "table"
          and r0_0(r5_4.ppid)
          and r5_4.ppid ~= p5_0
          and r5_4.ppid ~= r5_1.ppid then
          r5_3 = r0_4(r0_1(r5_4.image_path))
          if r5_3 then
            return r5_3, "2", r5_1.ppid, r5_2 == "cmd.exe" and "Cmd" or "PowerShell"
          end
        end
        return
      end
      return nil
    end
    return nil
  end
  if p5_1 then
    return r0_3[r5_0], "0"
  end
  return nil
end

local function r0_6(p6_0, p6_1)
  local r6_0
  local r6_1 = string.sub(p6_0, 1, 2)
  if p6_1 or r6_1 == "\255\254" or r6_1 == "\254\255" or string.find(p6_0, "^[^%z]%z[^%z]%z") then
    if r6_1 == "\255\254" then
      r6_0 = string.sub(p6_0, 3)
    elseif r6_1 == "\254\255" then
      r6_0 = string.gsub(string.sub(p6_0, 3), "(.)(.)", "%2%1")
    else
      r6_0 = p6_0
    end
    p6_0 = r6_0
    if #p6_0 % 2 ~= 0 then
      return nil
    end
    if string.sub(p6_0, -2) == "\000\000" then
      r6_0 = p6_0
    else
      r6_0 = p6_0 .. "\000\000"
    end
    p6_0 = r6_0
    local r6_2, r6_3 = pcall(mp.utf16to8, p6_0)
    if not (r6_2 and type(r6_3) == "string") then
      return nil
    end
    p6_0 = r6_3
  elseif string.sub(p6_0, 1, 3) == "﻿" then
    p6_0 = string.sub(p6_0, 4)
  end
  if string.sub(p6_0, -1) == "\000" then
    r6_0 = string.sub(p6_0, 1, -2)
  else
    r6_0 = p6_0
  end
  p6_0 = r6_0
  local r6_4 = string.find(p6_0, "\000", 1, true)
  if r6_4 or string.sub(p6_0, 1, 2) == "MZ" then
    return nil
  end
  return p6_0
end

local r0_7, r0_8 = 16384, 262144

local function r0_9(p7_0)
  local r7_0 = string.sub(p7_0, 1, 2)
  if r7_0 == "\255\254" then
    return "utf16le", true
  end
  if r7_0 == "\254\255" then
    return "utf16be", true
  end
  if string.find(p7_0, "^[^%z]%z[^%z]%z") then
    return "utf16le", false
  end
  return "utf8", false
end

local function r0_10(p8_0, p8_1, p8_2, p8_3)
  if p8_1 ~= "utf16le" and p8_1 ~= "utf16be" then
    return r0_6(p8_0, false)
  end
  local r8_0 = p8_2 and 3 or 1
  if not (p8_2 or p8_3 % 2 ~= 1) then
    r8_0 = r8_0 + 1
  end
  local r8_1 = string.sub(p8_0, r8_0)
  if #r8_1 % 2 == 1 then
    r8_1 = string.sub(r8_1, 1, #r8_1 - 1)
  end
  if #r8_1 < 2 then
    return nil
  end
  if p8_1 == "utf16be" then
    r8_1 = string.gsub(r8_1, "(.)(.)", "%2%1")
  end
  if string.sub(r8_1, -2) ~= "\000\000" then
    r8_1 = r8_1 .. "\000\000"
  end
  local r8_2, r8_3 = pcall(mp.utf16to8, r8_1)
  if r8_2 and type(r8_3) == "string" then
    if string.sub(r8_3, -1) == "\000" then
      r8_3 = string.sub(r8_3, 1, -2)
    end
    if string.find(r8_3, "\000", 1, true) then
      return nil
    end
    return r8_3
  end
  return nil
end

local function r0_11(p9_0)
  mp.readprotection(false)
  local r9_0, r9_1 = pcall(mp.readfile, 0, p9_0)
  mp.readprotection(true)
  if r9_0 and r9_1 ~= nil then
    local r9_2 = tostring(r9_1)
    if #r9_2 ~= p9_0 then
      return
    end
    return r0_6(r9_2, false)
  end
  return nil
end

local function r0_12(p10_0)
  local r10_0
  if headerpage == nil then
    r10_0 = nil
  else
    r10_0 = tostring(headerpage) or nil
  end
  local r10_1
  if footerpage == nil then
    r10_1 = nil
  else
    r10_1 = tostring(footerpage) or nil
  end
  if r10_0 and #r10_0 >= p10_0 then
    return r0_6(string.sub(r10_0, 1, p10_0), false), nil, false
  end
  if r10_0 and r10_1 and #r10_0 > 0 and #r10_1 > 0 and p10_0 <= #r10_0 + #r10_1 then
    local r10_2 = #r10_0 + #r10_1 - p10_0
    return r0_6(r10_0 .. string.sub(r10_1, r10_2 + 1), false), nil, false
  end
  if p10_0 <= r0_7 then
    return r0_11(p10_0), nil, false
  end
  if r10_0 and not (#r10_0 < 24) then
    local r10_3, r10_4 = r0_9(r10_0)
    local r10_5 = r0_10(r10_0, r10_3, r10_4, 0)
    if r10_5 and string.sub(r10_5, 1, 2) ~= "MZ" then
      local r10_6 = nil
      if r10_1 and #r10_1 >= 24 then
        r10_6 = r0_10(r10_1, r10_3, false, p10_0 - #r10_1)
      end
      return r10_5, r10_6, true
    end
    return nil, nil, false
  end
  return nil, nil, false
end

local function r0_13(p11_0, p11_1)
  if p11_0 and p11_1 then
    local r11_0, r11_1 = string.match(string.reverse(p11_0), "^([A-Za-z0-9+/=\r\n]+)(['\"])")
    if r11_0 and not (#r11_0 < 64) then
      local r11_2, r11_3 = string.match(p11_1, "^([A-Za-z0-9+/=\r\n]+)(['\"])")
      if r11_2 and not (#r11_2 < 64) and r11_3 == r11_1 then
        return p11_0 .. p11_1
      end
      return nil
    end
    return nil
  end
  return nil
end

local function r0_14(p12_0)
  local r12_0 = string.find(string.reverse(p12_0), "\n", 1, true)
  if r12_0 then
    return string.sub(p12_0, 1, #p12_0 - r12_0)
  end
  local r12_1 = string.find(string.reverse(p12_0), ";", 1, true)
  if r12_1 then
    return string.sub(p12_0, 1, #p12_0 - r12_1)
  end
  return p12_0
end

local function r0_15(p13_0)
  local r13_0 = string.find(p13_0, "\n", 1, true)
  if r13_0 then
    return string.sub(p13_0, r13_0 + 1)
  end
  local r13_1 = string.find(p13_0, ";", 1, true)
  if r13_1 then
    return string.sub(p13_0, r13_1 + 1)
  end
  return p13_0
end

local function r0_16(p14_0)
  if string.find(p14_0, "<#", 1, true) and not string.find(p14_0, "#>", 1, true) then
    return true
  end
  if (string.find(p14_0, [[@'
]], 1, true) or string.find(p14_0, "@'\r\n", 1, true))
    and not string.find(p14_0, "\n'@", 1, true) then
    return true
  end
  if (string.find(p14_0, [[@"
]], 1, true) or string.find(p14_0, '@"\r\n', 1, true))
    and not string.find(p14_0, '\n"@', 1, true) then
    return true
  end
  return false
end

local function r0_17(p15_0)
  if string.find(p15_0, "#>", 1, true) and not string.find(p15_0, "<#", 1, true) then
    return true
  end
  if string.find(p15_0, "\n'@", 1, true)
    and not string.find(p15_0, [[@'
]], 1, true)
    and not string.find(p15_0, "@'\r\n", 1, true) then
    return true
  end
  if string.find(p15_0, '\n"@', 1, true)
    and not string.find(p15_0, [[@"
]], 1, true)
    and not string.find(p15_0, '@"\r\n', 1, true) then
    return true
  end
  return false
end

local function r0_18(p16_0)
  local r16_0 = {}
  local r16_1 = {}
  local r16_2, r16_3 = 1, 384
  while r16_3 > 0 do
    r16_3 = r16_3 - 1
    local r16_4, r16_5, r16_6 = string.find(p16_0, "(['\"#`])", r16_2)
    if not r16_4 then
      local r16_7 = string.sub(p16_0, r16_2)
      r16_0[#r16_0 + 1], r16_1[#r16_1 + 1] = r16_7, r16_7
      return table.concat(r16_0), table.concat(r16_1)
    end
    local r16_8 = r16_4
    local r16_9 = r16_4
    local r16_10 = r16_6 == "'" or r16_6 == '"'
    if r16_6 == "#" then
      if r16_2 < r16_4 and string.sub(p16_0, r16_4 - 1, r16_4 - 1) == "<" then
        r16_8 = r16_4 - 1
        local r16_11, r16_12
        r16_3, r16_11, r16_12 = r16_3, r16_4 + 1, 1
        while r16_12 > 0 and r16_3 > 0 do
          r16_3 = r16_3 - 1
          local r16_13 = string.find(p16_0, "#>", r16_11, true)
          if not r16_13 then
            return nil
          end
          local r16_14 = string.find(p16_0, "<#", r16_11, true)
          if r16_14 and r16_14 < r16_13 then
            local r16_15 = r16_12 + 1
            r16_11 = r16_14 + 2
            r16_12 = r16_15
          else
            local r16_16 = r16_12 - 1
            r16_11 = r16_13 + 2
            r16_12 = r16_16
          end
        end
        if r16_12 ~= 0 then
          return nil
        end
        r16_9 = r16_11 - 1
      else
        local r16_17 = string.find(p16_0, "\n", r16_4 + 1, true)
        r16_3, r16_8, r16_9 = r16_3, r16_8, r16_17 and r16_17 - 1 or #p16_0
      end
    elseif r16_10 then
      local r16_18 = r16_2 < r16_4
        and string.sub(p16_0, r16_4 - 1, r16_4 - 1) == "@"
        and (string.sub(p16_0, r16_4 + 1, r16_4 + 1) == "\n"
          or string.sub(p16_0, r16_4 + 1, r16_4 + 2) == "\r\n")
      if r16_18 then
        r16_8 = r16_4 - 1
        local r16_19 = string.find
        local r16_20 = p16_0
        local r16_21, r16_22 = "\n", r16_6
        local r16_23 = r16_21 .. r16_22 .. "@"
        r16_22 = r16_4 + 1
        r16_19 = r16_19(r16_20, r16_23, r16_22, true)
        if not r16_19 then
          return nil
        end
        r16_3, r16_8, r16_9 = r16_3, r16_8, r16_19 + 2
      else
        local r16_24 = r16_4 + 1
        local r16_25 = r16_6 == '"' and '[`"]' or "'"
        while r16_3 > 0 do
          r16_3 = r16_3 - 1
          local r16_26 = string.find(p16_0, r16_25, r16_24)
          if not r16_26 then
            return nil
          end
          if string.sub(p16_0, r16_26, r16_26) ~= "`"
            and string.sub(p16_0, r16_26 + 1, r16_26 + 1) ~= r16_6 then
            r16_9 = r16_26
            break
          end
          r16_24 = r16_26 + 2
        end
        if r16_9 == r16_4 then
          return nil
        end
      end
    elseif #p16_0 > r16_4 then
      r16_3, r16_8, r16_9 = r16_3, r16_8, r16_4 + 1
    end
    local r16_27 = string.sub(p16_0, r16_2, r16_8 - 1)
    local r16_28 = string.rep(" ", r16_9 - r16_8 + 1)
    r16_0[#r16_0 + 1] = r16_27 .. r16_28
    r16_1[#r16_1 + 1] = r16_27 .. (r16_10 and string.sub(p16_0, r16_8, r16_9) or r16_28)
    r16_2 = r16_9 + 1
  end
end

local function r0_19(p17_0, p17_1)
  for r17_0, r17_1 in ipairs(p17_1) do
    if string.find(p17_0, r17_1, 1, true) then
      return true
    end
  end
  return false
end

local function r0_20(p18_0, p18_1)
  for r18_0, r18_1 in ipairs(p18_1) do
    local r18_2, r18_3 = string.find(p18_0, "%f[%w_%-]" .. r18_1 .. "%f[^%w_%-]")
    if r18_2 then
      return r18_2, r18_3
    end
  end
end

local function r0_21(p19_0, p19_1)
  for r19_0, r19_1 in ipairs(p19_1) do
    if string.find(p19_0, "%." .. r19_1 .. "%f[^%w_%.%-]") then
      return true
    end
  end
  return false
end

local function r0_22(p20_0)
  local r20_0 = string.byte(p20_0, 1)
  for r20_1 = 2, #p20_0 do
    if string.byte(p20_0, r20_1) ~= r20_0 then
      return true
    end
  end
  return false
end

local function r0_23(p21_0, p21_1)
  if p21_0 ~= nil and not (#p21_0 < 128) then
    if p21_1 and #p21_0 % 4 ~= 0 then
      return false
    end
    return string.find(p21_0, "[a-z]") ~= nil and r0_22(p21_0)
  end
  return false
end

local function r0_24(p22_0)
  return r0_23(p22_0, true)
end

local function r0_25(p23_0, p23_1)
  local r23_0 = 0
  for r23_1 in string.gmatch(p23_0, "['\"]([a-z0-9+/]+=?=?)['\"]") do
    r23_0 = r23_0 + 1
    if r0_23(r23_1, p23_1) then
      return true
    end
    if r23_0 == 32 then
      return false
    end
  end
  return false
end

local r0_26 = {
  "writeallbytes", "appendallbytes", "writealltext", "appendalltext", "set%-content", "add%-content",
  "out%-file"
}
local r0_27 = {
  writealltext = true, appendalltext = true, ["set-content"] = true, ["add-content"] = true
}
local r0_28 = {
  "b64", "ps1", "vbs", "cmd", "bat", "exe", "dll", "aspx", "ashx", "asmx", "jsp", "php"
}
local r0_29 = {
  "\\inetpub\\", "\\wwwroot\\", "\\iis_", "\\websites\\", "\\webroot\\", "\\sites\\", "\\htdocs\\",
  "\\app_code\\"
}
local r0_30 = { "aspx", "ashx", "asmx", "ascx", "cshtml", "asp", "php", "jsp", "cs" }
local r0_31 = {
  "b64", "part", "txt", "config", "aspx", "ashx", "asmx", "ascx", "cshtml", "asp", "php", "jsp",
  "cs", "ps1", "exe", "dll"
}
local r0_32 = {
  "b64", "ps1", "vbs", "cmd", "bat", "exe", "dll", "js", "zip", "7z", "aspx", "ashx", "asmx", "asp",
  "php", "jsp"
}
local r0_33 = 96

local function r0_34(p24_0, p24_1, p24_2)
  return r0_21(p24_0, { "b64" })
    or r0_21(p24_0, r0_30)
    or p24_1 and r0_21(p24_0, r0_28)
    or p24_2 and r0_21(p24_0, r0_31)
end

local function r0_35(p25_0, p25_1, p25_2, p25_3, p25_4)
  if string.sub(p25_0, p25_2, p25_3) == "writeallbytes" then
    local r25_0 = string.gsub(string.sub(p25_0, 1, p25_2 - 1), "%s+", "")
    if string.sub(r25_0, -11) ~= "[io.file]::" and string.sub(r25_0, -18) ~= "[system.io.file]::" then
      return nil
    end
    local r25_1, r25_2, r25_3 = string.match(string.sub(p25_1, p25_3 + 1),
      "^%s*%(%s*(['\"])(.-)%1%s*,()")
    if r25_2 and string.find(r25_2, "[\\/]") then
      r25_3 = p25_3 + r25_3
      local r25_4 = string.sub(p25_0, r25_3)
      local r25_5 = string.match(r25_4, "^%s*%[convert%]%s*::%s*frombase64string%s*%(()")
        or string.match(r25_4, "^%s*%[system%.convert%]%s*::%s*frombase64string%s*%(()")
      if r25_5 then
        local r25_6 = string.sub(r25_4, r25_5)
        local r25_7 = string.match(r25_6, "^%s*%$([%a_][%w_]*)%s*%)%s*%)")
        if r25_7 then
          if p25_4[r25_7] then
            return r25_2, r25_1
          end
        else
          local r25_8, r25_9 = string.match(string.sub(p25_1, r25_3 + r25_5 - 1),
            "^%s*(['\"])([a-z0-9+/]+=?=?)%1%s*%)%s*%)")
          if r0_24(r25_9) then
            return r25_2, r25_1
          end
        end
        return
      end
      return nil
    end
    return nil
  end
  return nil
end

local function r0_36(p26_0)
  if p26_0 and not (#p26_0 > 260) then
    p26_0 = string.gsub(p26_0, "/", "\\")
    local r26_0 = string.match(p26_0, "^[a-z]:\\windows\\temp(.*)$")
    if r26_0
      and (r26_0 == "" or string.match(r26_0, "^\\[a-z0-9_.\\%-]*$"))
      and not string.find(r26_0, "\\\\", 1, true) then
      for r26_1 in string.gmatch(r26_0, "[^\\]+") do
        if string.sub(r26_1, -1) == "." then
          return nil
        end
      end
      return (string.gsub(p26_0, "\\$", ""))
    end
    return nil
  end
  return nil
end

local function r0_37(p27_0, p27_1)
  local r27_0 = string.match(p27_0, "^%s*new%-item%s+(.+)$")
  if r27_0 then
    r27_0 = string.gsub(" " .. r27_0, "%s+%-itemtype%s+directory%f[^%w_%-]", " ", 1)
    r27_0 = string.gsub(r27_0, "%s+%-force%f[^%w_%-]", " ", 1)
    local r27_1 = string.match
    r27_1 = r27_1(r27_0, "^%s*%-path%s+(.-)%s*$") or string.match(r27_0, "^%s*(.-)%s*$")
    return r27_1 == "$" .. p27_1 or r27_1 == '"$' .. p27_1 .. '"'
  end
  return false
end

local function r0_38(p28_0, p28_1, p28_2, p28_3, p28_4)
  local r28_0 = 1
  if string.find(p28_0, "[{}]") then
    p28_4 = nil
    p28_3 = nil
    local r28_1 = #p28_0
    r28_0 = r28_1 - string.find(string.reverse(p28_0), "[{}]") + 2
  end
  local r28_2, r28_3 = string.match(p28_0, "^%s*%$([%a_][%w_]*)%s*=()", r28_0)
  if r28_2 then
    local r28_4, r28_5 = string.match(p28_1, "^%s*(['\"])(.-)%1%s*$", r28_3)
    local r28_6 = r0_36(r28_5)
    if r28_6 then
      return r28_2, r28_6
    end
  end
  if not (p28_3
    and (r28_2 and r28_2 ~= p28_3 and p28_2[r28_2]
      or r0_37(p28_1, p28_3)
      or string.match(p28_1, "^%s*out%-null%s*$"))) then
    return
  end
  return p28_3, p28_4
end

local function r0_39(p29_0, p29_1, p29_2, p29_3)
  if string.sub(p29_0, -3) == ".js" then
    local r29_0
    if p29_1 == '"' and p29_2 and r29_0 == p29_2 then
      local r29_1
      p29_0 = p29_3 .. "\\" .. r29_1
    end
    return r0_36(p29_0) ~= nil
  end
  return false
end

local function r0_40(p30_0, p30_1, p30_2, p30_3, p30_4, p30_5)
  local r30_0 = {}
  local r30_1 = {}
  local r30_2 = {}
  local r30_3 = {}
  local r30_4, r30_5, r30_6 = 0, false, false
  local r30_7, r30_8 = nil, nil
  for r30_9, r30_10 in string.gmatch(p30_0, "()[^;\r\n|]+()") do
    r30_4 = r30_4 + 1
    if r0_33 < r30_4 then
      break
    end
    local r30_11 = string.sub(p30_0, r30_9, r30_10 - 1)
    local r30_12 = string.sub(p30_1, r30_9, r30_10 - 1)
    local r30_13, r30_14 = string.match(r30_11, "^%s*%$([%a_][%w_]*)%s*=()")
    if r30_13 then
      local r30_15 = string.sub(r30_12, r30_14)
      local r30_16, r30_17 = string.match(r30_15, "^%s*(['\"])([a-z0-9+/]+=?=?)%1%s*$")
      r30_0[r30_13] = r0_34(r30_15, p30_2, p30_3) or nil
      local r30_18 = r0_20
      local r30_19 = string.sub(r30_11, r30_14)
      r30_1[r30_13] = r30_18(r30_19, { "frombase64string" })
        or r0_25(r30_15, not p30_5) and true
        or nil
      local r30_20 = r0_25
      r30_19 = r30_15
      r30_20 = r30_20(r30_19, false) and true or nil
      r30_3[r30_13] = r30_20
      local r30_21 = r0_23
      r30_19 = r30_17
      r30_2[r30_13] = r30_21(r30_19, not p30_5) or nil
    end
    local r30_22, r30_23 = r0_20(r30_11, r0_26)
    if r30_23 then
      local r30_24 = string.sub(r30_11, r30_22, r30_23)
      if p30_4 or not r30_6 then
        local r30_25, r30_26 = r0_35(r30_11, r30_12, r30_22, r30_23, r30_2)
        if r30_25 then
          r30_6 = true
          if p30_4 then
            local r30_27 = string.find(r30_11, "[{}]")
            local r30_28
            if r30_27 and not (r30_22 < r30_27) then
              r30_28 = false
            else
              r30_28 = r30_7
            end
            if r0_39(r30_25, r30_26, r30_28, r30_8) then
              return true, true
            end
          end
        end
      end
      local r30_29 = string.sub(r30_11, r30_23 + 1)
      local r30_30 = string.sub(r30_12, r30_23 + 1)
      local r30_31 = string.match(r30_29, "^%s*%(?%s*%$([%a_][%w_]*)")
        or string.match(r30_29, "%-path%s+%$([%a_][%w_]*)")
        or string.match(r30_29, "%-literalpath%s+%$([%a_][%w_]*)")
        or string.match(r30_29, "%-filepath%s+%$([%a_][%w_]*)")
      if r0_34(r30_30, p30_2, p30_3) or r30_31 and r30_0[r30_31] then
        r30_5 = true
        local r30_32 = string.match(r30_29, "%-value%s+%$([%a_][%w_]*)")
          or string.match(r30_29, ",%s*%$([%a_][%w_]*)")
          or string.match(r30_29, "^%s*%$[%w_]+%s+%$([%a_][%w_]*)")
        local r30_33 = r0_27[r30_24] == true
        local r30_34
        if r0_20(r30_29, { "frombase64string" }) == nil then
          r30_34 = r0_25
          local r30_35 = r30_30
          r30_34 = r30_34(r30_35, not p30_5 and not r30_33)
          if not r30_34 then
            if r30_32 then
              r30_34 = r30_1[r30_32]
              if not r30_34 then
                if r30_33 then
                  r30_34 = r30_3[r30_32]
                else
                  r30_34 = r30_33
                end
              end
            else
              r30_34 = r30_32
            end
          end
        else
          r30_34 = true
        end
        if r30_34 then
          return true, true
        end
      end
    end
    if p30_4 then
      r30_7, r30_8 = r0_38(r30_11, r30_12, r30_2, r30_7, r30_8)
    end
  end
  return false, r30_6 or r30_5 and p30_2
end

local function r0_41(p31_0, p31_1)
  local r31_0 = { "%-encodedcommand", "%-enc", "%-en", "%-ec", "%-e" }
  if r0_20(p31_0, r31_0) then
    local r31_1 = 0
    for r31_2, r31_3 in string.gmatch(p31_0, "()[^;\r\n|]+()") do
      r31_1 = r31_1 + 1
      if r0_33 < r31_1 then
        return nil
      end
      local r31_4 = string.sub(p31_0, r31_2, r31_3 - 1)
      local r31_5 = r0_20(r31_4, { "powershell%.exe", "pwsh%.exe", "powershell", "pwsh" })
      local r31_6, r31_7 = r0_20(r31_4, r31_0)
      if r31_5 and r31_6 and r31_5 < r31_6 then
        local r31_8 = string.sub(p31_1, r31_2 + r31_7, r31_3 - 1)
        local r31_9 = string.match(r31_8, "^%s+['\"]?([A-Za-z0-9+/]+=?=?)%f[^A-Za-z0-9+/=]")
        if r31_9 and #r31_9 >= 32 and #r31_9 <= 8192 and #r31_9 % 4 == 0 then
          local r31_10, r31_11
          r31_10, r31_11 = pcall(MpCommon.Base64Decode, r31_9)
          if r31_10 and type(r31_11) == "string" and #r31_11 <= 6144 then
            return r0_6(r31_11, true)
          end
        end
      end
    end
    return
  end
  return nil
end

local r0_42 = {
  "%-disablerealtimemonitoring", "%-disablebehaviormonitoring", "%-disablescriptscanning",
  "%-disableioavprotection"
}

local function r0_43(p32_0)
  local r32_0 = "%f[%w_%-]set%-mppreference%f[^%w_%-][^;\r\n|{}]*"
  if r0_20(p32_0, { "set%-mppreference" }) then
    for r32_1, r32_2 in ipairs(r0_42) do
      local r32_3 = r32_0 .. r32_2 .. "%s*:?%s*"
      local r32_4 = string.find
      local r32_5 = p32_0
      local r32_6 = r32_3 .. "%$true%f[^%w_]"
      if r32_4(r32_5, r32_6) or string.find(p32_0, r32_3 .. "1%f[^%w_]") then
        return true
      end
    end
    return false
  end
  return false
end

local function r0_44(p33_0, p33_1, p33_2)
  local r33_0 = string.gsub(p33_1, "/", "\\")
  local r33_1 = r0_19(r33_0,
    {
      "\\windows\\temp\\", "\\programdata\\", "\\users\\public\\", "\\appdata\\local\\temp\\",
      "$env:temp", "$env:tmp", "$env:programdata", "$env:public"
    })
  local r33_2 = r0_19(r33_0, r0_29)
  local r33_3 = r0_20(p33_0, { "frombase64string" }) ~= nil
  local r33_4 = r0_20(p33_0, r0_26)
  local r33_5 = false
  if r33_4 and (r0_34(r33_0, r33_1, r33_2) or r33_3 and r0_20(p33_0, { "writeallbytes" })) then
    local r33_6 = nil
    local r33_7 = r33_3
      and string.find(r33_0, "\\windows\\temp", 1, true)
      and string.find(r33_0, ".js", 1, true) ~= nil
    local r33_8, r33_9 = r0_40(p33_0, p33_1, r33_1, r33_2, r33_7, p33_2)
    r33_5 = r33_9
    if r33_8 then
      local r33_10 = r33_3
      return "EncodedWrite", nil, r33_10
    end
  end
  local r33_11 = r33_2 or r0_21(r33_0, { "aspx", "ashx", "asmx", "jsp", "php" })
  if r33_4
    and r33_11
    and r0_19(p33_1, { "<%@", "<%=", 'runat="server"', "runat='server'" })
    and r0_19(p33_1, { "processstartinfo", "system.diagnostics.process", "runtime.getruntime" }) then
    local r33_12 = r33_3
    return "WebPageWrite", nil, r33_12
  end
  if r33_4
    and r0_21(r33_0, { "aspx", "ashx", "asmx", "php", "jsp" })
    and r0_19(p33_1,
      {
        "processstartinfo", "system.diagnostics.process", "wscript.shell", "win32_process",
        "csharpcodeprovider", "vbcodeprovider", "compileassemblyfromsource", "runtime.getruntime",
        "shell_exec"
      }) then
    local r33_13 = r33_3
    return "WebPageWrite", nil, r33_13
  end
  local r33_14 = r0_20
  local r33_15 = { "invoke%-expression", "iex", "invokescript", "addscript" }
  r33_14 = r33_14(p33_0, r33_15) or string.find(p33_0, "scriptblock%s*%]%s*::%s*create")
  local r33_16 = string.find
  r33_15 = p33_0
  r33_16 = r33_16(r33_15, "reflection%s*%.%s*assembly%s*%]%s*::%s*load%f[^%w_]")
  local r33_17 = r0_20(p33_0,
    {
      "downloadstring", "downloaddata", "downloadfile", "invoke%-webrequest", "invoke%-restmethod",
      "iwr", "irm", "curl", "wget", "getstringasync", "getbytearrayasync"
    })
  if r33_14 and (r33_3 or r33_17) then
    local r33_18 = r33_3
    return "DynamicExecution", nil, r33_18
  end
  if r33_16 and (r33_3 or r33_17) then
    local r33_19 = r33_3
    return "AssemblyLoad", nil, r33_19
  end
  local r33_20 = r0_20(p33_0, { "downloadfile", "downloadfiletaskasync" }) ~= nil
    or r0_20(p33_0, { "invoke%-webrequest", "iwr", "start%-bitstransfer" }) ~= nil
      and r0_20(p33_0, { "%-outfile", "%-destination" }) ~= nil
  if r33_20
    and (string.find(p33_1, "http://", 1, true) ~= nil
      or string.find(p33_1, "https://", 1, true) ~= nil)
    and not r0_19(p33_1,
      {
        "://127.0.0.1", "://localhost", "://[::1]", "microsoft.com", "windowsupdate.com",
        "nuget.org", "powershellgallery.com"
      })
    and ((r33_1 or r33_2) and r0_21(r33_0, r0_32) or r0_21(r33_0, r0_30)) then
    local r33_21 = r33_3
    return "DownloadStage", nil, r33_21
  end
  if r0_43(p33_0) then
    local r33_22 = r33_3
    return "ProtectionChange", nil, r33_22
  end
  if (string.find(p33_0, "%f[%w_]reg%s+save%f[^%w_]")
    or string.find(p33_0, "%f[%w_]reg%.exe%s+save%f[^%w_]"))
    and (string.find(r33_0, "hklm\\sam%f[^%w_\\%.%-]")
      or string.find(r33_0, "hklm\\security%f[^%w_\\%.%-]")
      or string.find(r33_0, "hkey_local_machine\\sam%f[^%w_\\%.%-]")
      or string.find(r33_0, "hkey_local_machine\\security%f[^%w_\\%.%-]")) then
    local r33_23 = r33_3
    return "RegistrySave", nil, r33_23
  end
  local r33_24 = r0_20(p33_0,
    { "get%-content", "get%-itemproperty", "select%-string", "readalltext", "readallbytes" })
  local r33_25 = string.find(r33_0, "\\%.aws\\credentials%f[^%w_%.%-]")
  r33_25 = r33_25
    or string.find(r33_0, "\\%.ssh\\id_[%w_%-]+%f[^%w_%.%-]")
    or string.find(r33_0, "\\ntds%.dit%f[^%w_%.%-]")
  local r33_26 = r33_25 and r0_20(p33_0, { "get%-content", "readalltext", "readallbytes" })
  local r33_27 = r0_20(p33_1, { "msds%-managedpassword" })
  r33_27 = r33_27 and r0_20(p33_0, { "get%-adserviceaccount", "get%-adcomputer", "get%-adobject" })
  local r33_28 = r0_19(r33_0,
    { "web.config", "applicationhost.config", "appsettings.json", "appsettings." })
  local r33_29 = r0_20(p33_1,
    { "connectionstring", "connectionstrings", "password", "apikey", "api_key", "secret" })
  local r33_30 = r0_20(p33_0, { "%-recurse" })
  r33_30 = r33_30 and r0_20(p33_0, { "get%-childitem", "gci" })
  local r33_31 = r33_5 or r0_20(p33_0, { "tobase64string", "export%-csv" })
  if not (r33_26 and (r33_30 or r33_31) or r33_24 and r33_28 and r33_29 and r33_30) then
    local r33_32 = r0_20(p33_0, { "add%-type" })
    r33_32 = r33_32
      and r0_19(p33_1, { "dllimport" })
      and r0_19(p33_1, { "adjusttokenprivileges", "duplicatetokenex", "writeprocessmemory" })
    if r33_32 and r0_19(p33_1, { "openprocesstoken", "openprocess", "createremotethread" }) then
      local r33_33 = r33_3
      return "TokenInterop", nil, r33_33
    end
    local r33_34 = r33_5 and "StageWrite"
      or r33_24 and r33_28 and r33_29 and "ConfigRead"
      or r33_27 and "ManagedPasswordRead"
      or r33_32 and "InteropHint"
      or r33_16 and r33_1 and "AssemblyWithWritablePath"
    local r33_35 = r33_34
    local r33_36 = r33_3
    return nil, r33_35, r33_36
  end
  local r33_37 = r33_3
  return "SecretSearch", nil, r33_37
end

local function r0_45(p34_0, p34_1)
  if p34_0 then
    for r34_0, r34_1 in ipairs({
        "webshell_childproc", "av_tamper_svc_hijack", "WinRMLateralToolingChild", "impair_recovery"
      }) do
      if (p34_1 ~= "ConfigRead" or r34_1 ~= "WinRMLateralToolingChild")
        and IsTacticObservedForPid(p34_0, r34_1, true) then
        return true
      end
    end
    return false
  end
  return false
end

local function r0_46(p35_0, p35_1, p35_2, p35_3, p35_4, p35_5, p35_6, p35_7)
  local r35_0 = "Lua:ServerAmsiV1:"
  mp.set_mpattribute(r35_0 .. "Root:" .. p35_0)
  mp.set_mpattribute(r35_0 .. "Hops:" .. p35_1)
  mp.set_mpattribute(r35_0 .. "Trigger:" .. p35_3)
  mp.set_mpattribute(r35_0 .. "Evidence:" .. p35_4)
  if p35_2 then
    mp.set_mpattribute(r35_0 .. "Bridge:" .. p35_2)
  end
  if p35_5 then
    mp.set_mpattribute(r35_0 .. "Encoding:Base64DecodeToken")
  end
  if p35_6 then
    mp.set_mpattribute(r35_0 .. "Encoding:ChildDecoded")
  end
  if p35_7 then
    mp.set_mpattribute(r35_0 .. "Encoding:SlicedRead")
  end
end

local function r0_47(p36_0, p36_1)
  if p36_0 and not (#p36_0 < 24) then
    local r36_0, r36_1 = r0_18(p36_0)
    if r36_0 then
      r36_0 = string.lower(r36_0)
      local r36_2, r36_3, r36_4 = r0_44(r36_0, string.lower(r36_1), p36_1)
      local r36_5 = false
      if not r36_2 then
        local r36_6 = r0_41(r36_0, r36_1)
        if r36_6 then
          local r36_7, r36_8 = r0_18(r36_6)
          if r36_7 then
            local r36_9, r36_10, r36_11 = r0_44(string.lower(r36_7), string.lower(r36_8), false)
            local r36_12 = r36_9
            r36_2, r36_3, r36_4, r36_5 = r36_12, r36_3 or r36_10, r36_4 or r36_11, true
          end
        end
      end
      return r36_2, r36_3, r36_4, r36_5
    end
    return nil, nil, false, false
  end
  return nil, nil, false, false
end

if versioning.IsServer() and mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) == mp.SCANREASON_AMSI then
  local r0_48 = mp.get_contextdata(mp.CONTEXT_DATA_AMSI_APPNAME)
  if r0_48 ~= nil and type(r0_48) ~= "string" then
    return mp.CLEAN
  end
  r0_48 = r0_48 and string.lower(r0_48) or ""
  local r0_49 = r0_48 == "powershell"
    or r0_48 == "pwsh"
    or string.find(r0_48, "^powershell_") ~= nil
    or string.find(r0_48, "^pwsh_") ~= nil
  if r0_48 ~= "" and not r0_49 then
    return mp.CLEAN
  end
  local r0_50 = mp.getfilesize()
  if type(r0_50) == "number" and not (r0_50 < 24) and not (r0_8 < r0_50) then
    local r0_51 = mp.get_contextdata(mp.CONTEXT_DATA_AMSI_OPERATION_PPID)
    if r0_0(r0_51) then
      local r0_52, r0_53, r0_54, r0_55 = r0_5(r0_51, r0_49)
      if r0_52 then
        local r0_56, r0_57, r0_58 = r0_12(r0_50)
        if r0_56 then
          local r0_59, r0_60 = nil, nil
          local r0_61, r0_62 = false, false
          if r0_58 then
            local r0_63 = r0_13(r0_56, r0_57)
            if r0_63 then
              r0_59, r0_60, r0_61, r0_62 = r0_47(r0_63, true)
            end
            if not r0_59 then
              local r0_64, r0_65, r0_66, r0_67 = r0_47(r0_14(r0_56), true)
              local r0_68 = r0_64
              r0_60 = r0_60 or r0_65
              r0_59 = r0_68
              r0_61 = r0_61 or r0_66
              if not r0_62 then
                r0_62 = r0_67
              end
            end
            if not (r0_59 or not r0_57 or r0_16(r0_56) or r0_17(r0_57)) then
              local r0_69, r0_70, r0_71, r0_72 = r0_47(r0_15(r0_57), true)
              local r0_73 = r0_69
              r0_60 = r0_60 or r0_70
              r0_59 = r0_73
              r0_61 = r0_61 or r0_71
              if not r0_62 then
                r0_62 = r0_72
              end
            end
          else
            r0_59, r0_60, r0_61, r0_62 = r0_47(r0_56, false)
          end
          local r0_74 = nil
          if r0_59 then
            r0_74 = "Content"
          elseif r0_60 then
            if r0_45(r0_51, r0_60) then
              r0_74 = "BmRequester"
            elseif r0_45(r0_54, r0_60) then
              r0_74 = "BmBridge"
            end
          end
          if r0_74 then
            r0_46(r0_52, r0_53, r0_55, r0_74, r0_59 or r0_60, r0_61, r0_62, r0_58)
            return mp.INFECTED
          end
          return mp.CLEAN
        end
        return mp.CLEAN
      end
      return mp.CLEAN
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
