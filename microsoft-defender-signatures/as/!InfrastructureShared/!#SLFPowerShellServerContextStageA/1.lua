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
  ["w3wp.exe"] = "w3wp", ["httpd.exe"] = "httpd", ["sqlservr.exe"] = "sqlservr",
  ["sqlagent.exe"] = "sqlagent", ["java.exe"] = "java", ["javaw.exe"] = "javaw",
  ["wsmprovhost.exe"] = "wsmprovhost", ["winrshost.exe"] = "winrshost"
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

local function r0_7(p7_0)
  mp.readprotection(false)
  local r7_0, r7_1 = pcall(mp.readfile, 0, p7_0)
  mp.readprotection(true)
  if r7_0 and r7_1 ~= nil then
    local r7_2 = tostring(r7_1)
    if #r7_2 ~= p7_0 then
      return
    end
    return r0_6(r7_2, false)
  end
  return nil
end

local function r0_8(p8_0)
  local r8_0 = {}
  local r8_1 = {}
  local r8_2, r8_3 = 1, 384
  while r8_3 > 0 do
    r8_3 = r8_3 - 1
    local r8_4, r8_5, r8_6 = string.find(p8_0, "(['\"#`])", r8_2)
    if not r8_4 then
      local r8_7 = string.sub(p8_0, r8_2)
      r8_0[#r8_0 + 1], r8_1[#r8_1 + 1] = r8_7, r8_7
      return table.concat(r8_0), table.concat(r8_1)
    end
    local r8_8 = r8_4
    local r8_9 = r8_4
    local r8_10 = r8_6 == "'" or r8_6 == '"'
    if r8_6 == "#" then
      if r8_2 < r8_4 and string.sub(p8_0, r8_4 - 1, r8_4 - 1) == "<" then
        r8_8 = r8_4 - 1
        local r8_11, r8_12
        r8_3, r8_11, r8_12 = r8_3, r8_4 + 1, 1
        while r8_12 > 0 and r8_3 > 0 do
          r8_3 = r8_3 - 1
          local r8_13 = string.find(p8_0, "#>", r8_11, true)
          if not r8_13 then
            return nil
          end
          local r8_14 = string.find(p8_0, "<#", r8_11, true)
          if r8_14 and r8_14 < r8_13 then
            local r8_15 = r8_12 + 1
            r8_11 = r8_14 + 2
            r8_12 = r8_15
          else
            local r8_16 = r8_12 - 1
            r8_11 = r8_13 + 2
            r8_12 = r8_16
          end
        end
        if r8_12 ~= 0 then
          return nil
        end
        r8_9 = r8_11 - 1
      else
        local r8_17 = string.find(p8_0, "\n", r8_4 + 1, true)
        r8_3, r8_8, r8_9 = r8_3, r8_8, r8_17 and r8_17 - 1 or #p8_0
      end
    elseif r8_10 then
      local r8_18 = r8_2 < r8_4
        and string.sub(p8_0, r8_4 - 1, r8_4 - 1) == "@"
        and (string.sub(p8_0, r8_4 + 1, r8_4 + 1) == "\n"
          or string.sub(p8_0, r8_4 + 1, r8_4 + 2) == "\r\n")
      if r8_18 then
        r8_8 = r8_4 - 1
        local r8_19 = string.find
        local r8_20 = p8_0
        local r8_21, r8_22 = "\n", r8_6
        local r8_23 = r8_21 .. r8_22 .. "@"
        r8_22 = r8_4 + 1
        r8_19 = r8_19(r8_20, r8_23, r8_22, true)
        if not r8_19 then
          return nil
        end
        r8_3, r8_8, r8_9 = r8_3, r8_8, r8_19 + 2
      else
        local r8_24 = r8_4 + 1
        local r8_25 = r8_6 == '"' and '[`"]' or "'"
        while r8_3 > 0 do
          r8_3 = r8_3 - 1
          local r8_26 = string.find(p8_0, r8_25, r8_24)
          if not r8_26 then
            return nil
          end
          if string.sub(p8_0, r8_26, r8_26) ~= "`"
            and string.sub(p8_0, r8_26 + 1, r8_26 + 1) ~= r8_6 then
            r8_9 = r8_26
            break
          end
          r8_24 = r8_26 + 2
        end
        if r8_9 == r8_4 then
          return nil
        end
      end
    elseif #p8_0 > r8_4 then
      r8_3, r8_8, r8_9 = r8_3, r8_8, r8_4 + 1
    end
    local r8_27 = string.sub(p8_0, r8_2, r8_8 - 1)
    local r8_28 = string.rep(" ", r8_9 - r8_8 + 1)
    r8_0[#r8_0 + 1] = r8_27 .. r8_28
    r8_1[#r8_1 + 1] = r8_27 .. (r8_10 and string.sub(p8_0, r8_8, r8_9) or r8_28)
    r8_2 = r8_9 + 1
  end
end

local function r0_9(p9_0, p9_1)
  for r9_0, r9_1 in ipairs(p9_1) do
    if string.find(p9_0, r9_1, 1, true) then
      return true
    end
  end
  return false
end

local function r0_10(p10_0, p10_1)
  for r10_0, r10_1 in ipairs(p10_1) do
    local r10_2, r10_3 = string.find(p10_0, "%f[%w_%-]" .. r10_1 .. "%f[^%w_%-]")
    if r10_2 then
      return r10_2, r10_3
    end
  end
end

local function r0_11(p11_0, p11_1)
  for r11_0, r11_1 in ipairs(p11_1) do
    if string.find(p11_0, "%." .. r11_1 .. "%f[^%w_%.%-]") then
      return true
    end
  end
  return false
end

local function r0_12(p12_0)
  local r12_0 = not (p12_0 == nil or not (#p12_0 >= 128 and #p12_0 % 4 == 0))
  return r12_0
end

local function r0_13(p13_0)
  local r13_0 = 0
  for r13_1 in string.gmatch(p13_0, "['\"]([a-z0-9+/]+=?=?)['\"]") do
    r13_0 = r13_0 + 1
    if r0_12(r13_1) then
      return true
    end
    if r13_0 == 32 then
      return false
    end
  end
  return false
end

local r0_14 = {
  "writeallbytes", "appendallbytes", "writealltext", "appendalltext", "set%-content", "add%-content",
  "out%-file"
}
local r0_15 = { "b64", "ps1", "vbs", "cmd", "bat", "exe", "dll", "aspx", "ashx", "jsp" }
local r0_16 = 96

local function r0_17(p14_0, p14_1)
  return r0_11(p14_0, { "b64" }) or p14_1 and r0_11(p14_0, r0_15)
end

local function r0_18(p15_0, p15_1, p15_2, p15_3, p15_4)
  if string.sub(p15_0, p15_2, p15_3) == "writeallbytes" then
    local r15_0 = string.gsub(string.sub(p15_0, 1, p15_2 - 1), "%s+", "")
    if string.sub(r15_0, -11) ~= "[io.file]::" and string.sub(r15_0, -18) ~= "[system.io.file]::" then
      return nil
    end
    local r15_1, r15_2, r15_3 = string.match(string.sub(p15_1, p15_3 + 1),
      "^%s*%(%s*(['\"])(.-)%1%s*,()")
    if r15_2 and string.find(r15_2, "[\\/]") then
      r15_3 = p15_3 + r15_3
      local r15_4 = string.sub(p15_0, r15_3)
      local r15_5 = string.match(r15_4, "^%s*%[convert%]%s*::%s*frombase64string%s*%(()")
        or string.match(r15_4, "^%s*%[system%.convert%]%s*::%s*frombase64string%s*%(()")
      if r15_5 then
        local r15_6 = string.sub(r15_4, r15_5)
        local r15_7 = string.match(r15_6, "^%s*%$([%a_][%w_]*)%s*%)%s*%)")
        if r15_7 then
          if p15_4[r15_7] then
            return r15_2, r15_1
          end
        else
          local r15_8, r15_9 = string.match(string.sub(p15_1, r15_3 + r15_5 - 1),
            "^%s*(['\"])([a-z0-9+/]+=?=?)%1%s*%)%s*%)")
          if r0_12(r15_9) then
            return r15_2, r15_1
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

local function r0_19(p16_0)
  if p16_0 and not (#p16_0 > 260) then
    p16_0 = string.gsub(p16_0, "/", "\\")
    local r16_0 = string.match(p16_0, "^[a-z]:\\windows\\temp(.*)$")
    if r16_0
      and (r16_0 == "" or string.match(r16_0, "^\\[a-z0-9_.\\%-]*$"))
      and not string.find(r16_0, "\\\\", 1, true) then
      for r16_1 in string.gmatch(r16_0, "[^\\]+") do
        if string.sub(r16_1, -1) == "." then
          return nil
        end
      end
      return (string.gsub(p16_0, "\\$", ""))
    end
    return nil
  end
  return nil
end

local function r0_20(p17_0, p17_1)
  local r17_0 = string.match(p17_0, "^%s*new%-item%s+(.+)$")
  if r17_0 then
    r17_0 = string.gsub(" " .. r17_0, "%s+%-itemtype%s+directory%f[^%w_%-]", " ", 1)
    r17_0 = string.gsub(r17_0, "%s+%-force%f[^%w_%-]", " ", 1)
    local r17_1 = string.match
    r17_1 = r17_1(r17_0, "^%s*%-path%s+(.-)%s*$") or string.match(r17_0, "^%s*(.-)%s*$")
    return r17_1 == "$" .. p17_1 or r17_1 == '"$' .. p17_1 .. '"'
  end
  return false
end

local function r0_21(p18_0, p18_1, p18_2, p18_3, p18_4)
  local r18_0 = 1
  if string.find(p18_0, "[{}]") then
    p18_4 = nil
    p18_3 = nil
    local r18_1 = #p18_0
    r18_0 = r18_1 - string.find(string.reverse(p18_0), "[{}]") + 2
  end
  local r18_2, r18_3 = string.match(p18_0, "^%s*%$([%a_][%w_]*)%s*=()", r18_0)
  if r18_2 then
    local r18_4, r18_5 = string.match(p18_1, "^%s*(['\"])(.-)%1%s*$", r18_3)
    local r18_6 = r0_19(r18_5)
    if r18_6 then
      return r18_2, r18_6
    end
  end
  if not (p18_3
    and (r18_2 and r18_2 ~= p18_3 and p18_2[r18_2]
      or r0_20(p18_1, p18_3)
      or string.match(p18_1, "^%s*out%-null%s*$"))) then
    return
  end
  return p18_3, p18_4
end

local function r0_22(p19_0, p19_1, p19_2, p19_3)
  if string.sub(p19_0, -3) == ".js" then
    local r19_0
    if p19_1 == '"' and p19_2 and r19_0 == p19_2 then
      local r19_1
      p19_0 = p19_3 .. "\\" .. r19_1
    end
    return r0_19(p19_0) ~= nil
  end
  return false
end

local function r0_23(p20_0, p20_1, p20_2, p20_3)
  local r20_0 = {}
  local r20_1 = {}
  local r20_2 = {}
  local r20_3, r20_4, r20_5 = 0, false, false
  local r20_6, r20_7 = nil, nil
  for r20_8, r20_9 in string.gmatch(p20_0, "()[^;\r\n|]+()") do
    r20_3 = r20_3 + 1
    if r0_16 < r20_3 then
      break
    end
    local r20_10 = string.sub(p20_0, r20_8, r20_9 - 1)
    local r20_11 = string.sub(p20_1, r20_8, r20_9 - 1)
    local r20_12, r20_13 = string.match(r20_10, "^%s*%$([%a_][%w_]*)%s*=()")
    if r20_12 then
      local r20_14 = string.sub(r20_11, r20_13)
      local r20_15, r20_16 = string.match(r20_14, "^%s*(['\"])([a-z0-9+/]+=?=?)%1%s*$")
      r20_0[r20_12] = r0_17(r20_14, p20_2) or nil
      local r20_17 = r0_10
      local r20_18 = string.sub(r20_10, r20_13)
      r20_1[r20_12] = r20_17(r20_18, { "frombase64string" }) or r0_13(r20_14) and true or nil
      local r20_19 = r0_12
      r20_18 = r20_16
      r20_2[r20_12] = r20_19(r20_18) or nil
    end
    local r20_20, r20_21 = r0_10(r20_10, r0_14)
    if r20_21 then
      if p20_3 or not r20_5 then
        local r20_22, r20_23 = r0_18(r20_10, r20_11, r20_20, r20_21, r20_2)
        if r20_22 then
          r20_5 = true
          if p20_3 then
            local r20_24 = string.find(r20_10, "[{}]")
            local r20_25
            if r20_24 and not (r20_20 < r20_24) then
              r20_25 = false
            else
              r20_25 = r20_6
            end
            if r0_22(r20_22, r20_23, r20_25, r20_7) then
              return true, true
            end
          end
        end
      end
      local r20_26 = string.sub(r20_10, r20_21 + 1)
      local r20_27 = string.sub(r20_11, r20_21 + 1)
      local r20_28 = string.match(r20_26, "^%s*%(?%s*%$([%a_][%w_]*)")
        or string.match(r20_26, "%-path%s+%$([%a_][%w_]*)")
        or string.match(r20_26, "%-literalpath%s+%$([%a_][%w_]*)")
        or string.match(r20_26, "%-filepath%s+%$([%a_][%w_]*)")
      if r0_17(r20_27, p20_2) or r20_28 and r20_0[r20_28] then
        r20_4 = true
        local r20_29 = string.match(r20_26, "%-value%s+%$([%a_][%w_]*)")
          or string.match(r20_26, ",%s*%$([%a_][%w_]*)")
          or string.match(r20_26, "^%s*%$[%w_]+%s+%$([%a_][%w_]*)")
        if r0_10(r20_26, { "frombase64string" }) or r0_13(r20_27) or r20_29 and r20_1[r20_29] then
          return true, true
        end
      end
    end
    if p20_3 then
      r20_6, r20_7 = r0_21(r20_10, r20_11, r20_2, r20_6, r20_7)
    end
  end
  return false, r20_5 or r20_4 and p20_2
end

local function r0_24(p21_0, p21_1)
  local r21_0 = { "%-encodedcommand", "%-enc", "%-en", "%-ec", "%-e" }
  if r0_10(p21_0, r21_0) then
    local r21_1 = 0
    for r21_2, r21_3 in string.gmatch(p21_0, "()[^;\r\n|]+()") do
      r21_1 = r21_1 + 1
      if r0_16 < r21_1 then
        return nil
      end
      local r21_4 = string.sub(p21_0, r21_2, r21_3 - 1)
      local r21_5 = r0_10(r21_4, { "powershell%.exe", "pwsh%.exe", "powershell", "pwsh" })
      local r21_6, r21_7 = r0_10(r21_4, r21_0)
      if r21_5 and r21_6 and r21_5 < r21_6 then
        local r21_8 = string.sub(p21_1, r21_2 + r21_7, r21_3 - 1)
        local r21_9 = string.match(r21_8, "^%s+['\"]?([A-Za-z0-9+/]+=?=?)%f[^A-Za-z0-9+/=]")
        if r21_9 and #r21_9 >= 32 and #r21_9 <= 8192 and #r21_9 % 4 == 0 then
          local r21_10, r21_11
          r21_10, r21_11 = pcall(MpCommon.Base64Decode, r21_9)
          if r21_10 and type(r21_11) == "string" and #r21_11 <= 6144 then
            return r0_6(r21_11, true)
          end
        end
      end
    end
    return
  end
  return nil
end

local r0_25 = {
  "%-disablerealtimemonitoring", "%-disablebehaviormonitoring", "%-disablescriptscanning",
  "%-disableioavprotection"
}

local function r0_26(p22_0)
  local r22_0 = "%f[%w_%-]set%-mppreference%f[^%w_%-][^;\r\n|{}]*"
  if r0_10(p22_0, { "set%-mppreference" }) then
    for r22_1, r22_2 in ipairs(r0_25) do
      local r22_3 = r22_0 .. r22_2 .. "%s*:?%s*"
      local r22_4 = string.find
      local r22_5 = p22_0
      local r22_6 = r22_3 .. "%$true%f[^%w_]"
      if r22_4(r22_5, r22_6) or string.find(p22_0, r22_3 .. "1%f[^%w_]") then
        return true
      end
    end
    return false
  end
  return false
end

local function r0_27(p23_0, p23_1)
  local r23_0 = string.gsub(p23_1, "/", "\\")
  local r23_1 = r0_9(r23_0,
    {
      "\\windows\\temp\\", "\\programdata\\", "\\users\\public\\", "\\appdata\\local\\temp\\",
      "$env:temp", "$env:tmp", "$env:programdata", "$env:public"
    })
  local r23_2 = r0_10(p23_0, { "frombase64string" }) ~= nil
  local r23_3 = r0_10(p23_0, r0_14)
  local r23_4 = false
  if r23_3 and (r0_17(r23_0, r23_1) or r23_2 and r0_10(p23_0, { "writeallbytes" })) then
    local r23_5 = nil
    local r23_6 = r23_2
      and string.find(r23_0, "\\windows\\temp", 1, true)
      and string.find(r23_0, ".js", 1, true) ~= nil
    local r23_7, r23_8 = r0_23(p23_0, p23_1, r23_1, r23_6)
    r23_4 = r23_8
    if r23_7 then
      local r23_9 = r23_2
      return "EncodedWrite", nil, r23_9
    end
  end
  local r23_10 = r0_9(r23_0, { "\\wwwroot\\", "\\inetpub\\" })
    or r0_11(r23_0, { "aspx", "ashx", "jsp" })
  if r23_3
    and r23_10
    and r0_9(p23_1, { "<%@", "<%=", 'runat="server"', "runat='server'" })
    and r0_9(p23_1, { "processstartinfo", "system.diagnostics.process", "runtime.getruntime" }) then
    local r23_11 = r23_2
    return "WebPageWrite", nil, r23_11
  end
  local r23_12 = r0_10
  local r23_13 = { "invoke%-expression", "iex", "invokescript", "addscript" }
  r23_12 = r23_12(p23_0, r23_13) or string.find(p23_0, "scriptblock%s*%]%s*::%s*create")
  local r23_14 = string.find
  r23_13 = p23_0
  r23_14 = r23_14(r23_13, "reflection%s*%.%s*assembly%s*%]%s*::%s*load%f[^%w_]")
  local r23_15 = r0_10(p23_0,
    {
      "downloadstring", "downloaddata", "downloadfile", "invoke%-webrequest", "invoke%-restmethod",
      "iwr", "irm", "curl", "wget", "getstringasync", "getbytearrayasync"
    })
  if r23_12 and (r23_2 or r23_15) then
    local r23_16 = r23_2
    return "DynamicExecution", nil, r23_16
  end
  if r23_14 and (r23_2 or r23_15) then
    local r23_17 = r23_2
    return "AssemblyLoad", nil, r23_17
  end
  if r0_26(p23_0) then
    local r23_18 = r23_2
    return "ProtectionChange", nil, r23_18
  end
  if (string.find(p23_0, "%f[%w_]reg%s+save%f[^%w_]")
    or string.find(p23_0, "%f[%w_]reg%.exe%s+save%f[^%w_]"))
    and (string.find(r23_0, "hklm\\sam%f[^%w_\\%.%-]")
      or string.find(r23_0, "hklm\\security%f[^%w_\\%.%-]")
      or string.find(r23_0, "hkey_local_machine\\sam%f[^%w_\\%.%-]")
      or string.find(r23_0, "hkey_local_machine\\security%f[^%w_\\%.%-]")) then
    local r23_19 = r23_2
    return "RegistrySave", nil, r23_19
  end
  local r23_20 = r0_10(p23_0,
    { "get%-content", "get%-itemproperty", "select%-string", "readalltext", "readallbytes" })
  local r23_21 = string.find(r23_0, "\\%.aws\\credentials%f[^%w_%.%-]")
  r23_21 = r23_21
    or string.find(r23_0, "\\%.ssh\\id_[%w_%-]+%f[^%w_%.%-]")
    or string.find(r23_0, "\\ntds%.dit%f[^%w_%.%-]")
  local r23_22 = r23_21 and r0_10(p23_0, { "get%-content", "readalltext", "readallbytes" })
  local r23_23 = r0_10(p23_1, { "msds%-managedpassword" })
  r23_23 = r23_23 and r0_10(p23_0, { "get%-adserviceaccount", "get%-adcomputer", "get%-adobject" })
  local r23_24 = r0_9(r23_0,
    { "web.config", "applicationhost.config", "appsettings.json", "appsettings." })
  local r23_25 = r0_10(p23_1,
    { "connectionstring", "connectionstrings", "password", "apikey", "api_key", "secret" })
  local r23_26 = r0_10(p23_0, { "%-recurse" })
  r23_26 = r23_26 and r0_10(p23_0, { "get%-childitem", "gci" })
  local r23_27 = r23_4 or r0_10(p23_0, { "tobase64string", "export%-csv" })
  if not (r23_22 and (r23_26 or r23_27) or r23_20 and r23_24 and r23_25 and r23_26) then
    local r23_28 = r0_10(p23_0, { "add%-type" })
    r23_28 = r23_28
      and r0_9(p23_1, { "dllimport" })
      and r0_9(p23_1, { "adjusttokenprivileges", "duplicatetokenex", "writeprocessmemory" })
    if r23_28 and r0_9(p23_1, { "openprocesstoken", "openprocess", "createremotethread" }) then
      local r23_29 = r23_2
      return "TokenInterop", nil, r23_29
    end
    local r23_30 = r23_4 and "StageWrite"
      or r23_20 and r23_24 and r23_25 and "ConfigRead"
      or r23_23 and "ManagedPasswordRead"
      or r23_28 and "InteropHint"
      or r23_14 and r23_1 and "AssemblyWithWritablePath"
    local r23_31 = r23_30
    local r23_32 = r23_2
    return nil, r23_31, r23_32
  end
  local r23_33 = r23_2
  return "SecretSearch", nil, r23_33
end

local function r0_28(p24_0, p24_1)
  if p24_0 then
    for r24_0, r24_1 in ipairs({
        "webshell_childproc", "av_tamper_svc_hijack", "WinRMLateralToolingChild", "impair_recovery"
      }) do
      if (p24_1 ~= "ConfigRead" or r24_1 ~= "WinRMLateralToolingChild")
        and IsTacticObservedForPid(p24_0, r24_1, true) then
        return true
      end
    end
    return false
  end
  return false
end

local function r0_29(p25_0, p25_1, p25_2, p25_3, p25_4, p25_5, p25_6)
  local r25_0 = "Lua:ServerAmsiV1:"
  mp.set_mpattribute(r25_0 .. "Root:" .. p25_0)
  mp.set_mpattribute(r25_0 .. "Hops:" .. p25_1)
  mp.set_mpattribute(r25_0 .. "Trigger:" .. p25_3)
  mp.set_mpattribute(r25_0 .. "Evidence:" .. p25_4)
  if p25_2 then
    mp.set_mpattribute(r25_0 .. "Bridge:" .. p25_2)
  end
  if p25_5 then
    mp.set_mpattribute(r25_0 .. "Encoding:Base64DecodeToken")
  end
  if p25_6 then
    mp.set_mpattribute(r25_0 .. "Encoding:ChildDecoded")
  end
end

if versioning.IsServer() and mp.get_contextdata(mp.CONTEXT_DATA_SCANREASON) == mp.SCANREASON_AMSI then
  local r0_30 = mp.get_contextdata(mp.CONTEXT_DATA_AMSI_APPNAME)
  if r0_30 ~= nil and type(r0_30) ~= "string" then
    return mp.CLEAN
  end
  r0_30 = r0_30 and string.lower(r0_30) or ""
  local r0_31 = r0_30 == "powershell"
    or r0_30 == "pwsh"
    or string.find(r0_30, "^powershell_") ~= nil
    or string.find(r0_30, "^pwsh_") ~= nil
  if r0_30 ~= "" and not r0_31 then
    return mp.CLEAN
  end
  local r0_32 = mp.getfilesize()
  if type(r0_32) == "number" and not (r0_32 < 24) and not (r0_32 > 16384) then
    local r0_33 = mp.get_contextdata(mp.CONTEXT_DATA_AMSI_OPERATION_PPID)
    if r0_0(r0_33) then
      local r0_34, r0_35, r0_36, r0_37 = r0_5(r0_33, r0_31)
      if r0_34 then
        local r0_38 = r0_7(r0_32)
        if r0_38 then
          local r0_39, r0_40 = r0_8(r0_38)
          if r0_39 then
            r0_39 = string.lower(r0_39)
            local r0_41, r0_42, r0_43 = r0_27(r0_39, string.lower(r0_40))
            local r0_44 = false
            if not r0_41 then
              local r0_45 = r0_24(r0_39, r0_40)
              if r0_45 then
                local r0_46, r0_47 = r0_8(r0_45)
                if r0_46 then
                  local r0_48, r0_49, r0_50 = r0_27(string.lower(r0_46), string.lower(r0_47))
                  local r0_51 = r0_48
                  r0_41, r0_42, r0_43, r0_44 = r0_51, r0_42 or r0_49, r0_43 or r0_50, true
                end
              end
            end
            local r0_52 = nil
            if r0_41 then
              r0_52 = "Content"
            elseif r0_42 then
              if r0_28(r0_33, r0_42) then
                r0_52 = "BmRequester"
              elseif r0_28(r0_36, r0_42) then
                r0_52 = "BmBridge"
              end
            end
            if r0_52 then
              r0_29(r0_34, r0_35, r0_37, r0_52, r0_41 or r0_42, r0_43, r0_44)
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
end
return mp.CLEAN
