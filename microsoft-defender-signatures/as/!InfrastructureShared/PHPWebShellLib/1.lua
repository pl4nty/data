-- Threat: !InfrastructureShared
-- Name: PHPWebShellLib
-- Type: 1

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

function WsPhpUnhex(p1_0)
  if type(p1_0) == "string" then
    local r1_0 = #p1_0
    if r1_0 ~= 0 and not (r1_0 > 4096) and r1_0 % 2 == 0 then
      if string.find(p1_0, "[^%x]") then
        return nil
      end
      return (string.gsub(p1_0, "%x%x",
        function(p2_0)
          return string.char(tonumber(p2_0, 16))
        end))
    end
    return nil
  end
  return nil
end

local function r0_0(p3_0, p3_1)
  if p3_0 ~= "H" and p3_0 ~= "h" then
    return nil
  end
  if type(p3_1) == "string" and not (#p3_1 > 4096) and not string.find(p3_1, "[^%x]") then
    if p3_1 == "" then
      return ""
    end
    if #p3_1 % 2 ~= 0 then
      p3_1 = p3_1 .. "0"
    end
    if p3_0 == "h" then
      p3_1 = string.gsub(p3_1, "(%x)(%x)", "%2%1")
    end
    return WsPhpUnhex(p3_1)
  end
  return nil
end

function WsPhpRot13(p4_0)
  if type(p4_0) == "string" then
    return (string.gsub(p4_0, "%a",
      function(p5_0)
        local r5_0 = string.byte(p5_0)
        local r5_1 = r5_0 >= 97 and 97 or 65
        return string.char((r5_0 - r5_1 + 13) % 26 + r5_1)
      end))
  end
  return nil
end

function WsPhpUnescapeDq(p6_0)
  if type(p6_0) == "string" then
    if string.find(p6_0, "\\", 1, true) then
      local r6_0 = string.find
      local r6_1 = string.sub
      local r6_2 = string.match
      local r6_3 = {}
      local r6_4, r6_5 = 0, 1
      local r6_6 = #p6_0
      while r6_5 <= r6_6 do
        local r6_7 = r6_0
        r6_7 = r6_7(p6_0, "\\", r6_5, true)
        if not r6_7 or r6_7 == r6_6 then
          r6_4 = r6_4 + 1
          r6_3[r6_4] = r6_1(p6_0, r6_5)
          break
        end
        if r6_5 < r6_7 then
          r6_4 = r6_4 + 1
          r6_3[r6_4] = r6_1(p6_0, r6_5, r6_7 - 1)
        end
        local r6_8 = r6_1(p6_0, r6_7 + 1, r6_7 + 1)
        local r6_9 = 2
        local r6_10 = "\\" .. r6_8
        if r6_8 == "x" or r6_8 == "X" then
          local r6_11 = r6_2(p6_0, "^%x%x?", r6_7 + 2)
          if r6_11 then
            r6_10 = string.char(tonumber(r6_11, 16))
            r6_9 = 2 + #r6_11
          end
        elseif r6_0(r6_8, "[0-7]") then
          local r6_12 = r6_2(p6_0, "^[0-7][0-7]?[0-7]?", r6_7 + 1)
          r6_10 = string.char(tonumber(r6_12, 8) % 256)
          r6_9 = 1 + #r6_12
        elseif r6_8 == "n" then
          r6_10 = "\n"
        elseif r6_8 == "t" then
          r6_10 = "\t"
        elseif r6_8 == "r" then
          r6_10 = "\r"
        elseif r6_8 == "\\" or r6_8 == '"' or r6_8 == "$" then
          r6_10 = r6_8
        end
        r6_4 = r6_4 + 1
        r6_3[r6_4] = r6_10
        r6_5 = r6_7 + r6_9
      end
      return table.concat(r6_3)
    end
    return p6_0
  end
  return ""
end

function WsPhpFamilyMarker(p7_0)
  local r7_0 = {
    "c99shell", "c99_buff_prepare", "r57shell", "r57_get_info", "wso_version", "b374k", "weevely",
    "p0wny", "antsword", "behinder", "godzilla", "china chopper", "phpspy", "phpremoteview",
    "php-reverse-shell", "pentestmonkey"
  }
  for r7_1 = 1, #r7_0 do
    if string.find(p7_0, r7_0[r7_1], 1, true) then
      return true
    end
  end
  return false
end

function WsPhpPrefilter(p8_0)
  local r8_0 = {
    "$_post", "$_get", "$_request", "$_cookie", "$_files", "$_server", "php://input",
    "getallheaders", "eval", "assert", "system", "exec", "passthru", "popen", "create_function",
    "call_user_func", "hex2bin", "base64_decode", "str_rot13", "strrev", "gzinflate", "pack("
  }
  for r8_1 = 1, #r8_0 do
    if string.find(p8_0, r8_0[r8_1], 1, true) then
      return true
    end
  end
  if string.find(p8_0, "unlink", 1, true)
    and (string.find(p8_0, "include", 1, true) or string.find(p8_0, "require", 1, true)) then
    return true
  end
  if string.find(p8_0, "%$[%a_][%w_]*[%s/%*]*%(") then
    return true
  end
  if string.find(p8_0, "%][%s/%*]*%(") then
    return true
  end
  return false
end

function WsPhpSkeleton(p9_0, p9_1)
  local r9_0 = string.find
  local r9_1 = string.sub
  local r9_2 = string.lower
  local r9_3 = string.gsub
  local r9_4 = {}
  local r9_5 = 0
  local r9_6 = #p9_0
  local r9_7, r9_8 = 1, 0

  local function r9_9(p10_0)
    if r9_0(p10_0, "[\001-\007]") then
      p10_0 = r9_3(p10_0, "[\001-\007]", " ")
    end
    r9_5 = r9_5 + 1
    r9_4[r9_5] = r9_2(p10_0)
  end

  local function r9_10(p11_0, p11_1, p11_2)
    r9_5 = r9_5 + 1
    if #p11_0 <= 64 and not r9_0(p11_0, "[^%w_:/%.%*%-%+=]") then
      local r11_0 = r9_2(p11_0)
      p11_0 = r11_0 == "php://input" and "php://input" or p11_0
      if p11_2 then
        r11_0 = r9_4
        local r11_1 = r9_5
        local r11_2 = "\001!"
        local r11_3 = p11_0
        r11_0[r11_1] = r11_2 .. r11_3 .. "\002"
      else
        r11_0 = r9_4
        local r11_4 = r9_5
        local r11_5 = "\001"
        local r11_6 = p11_0
        r11_0[r11_4] = r11_5 .. r11_6 .. "\002"
      end
      return
    end
    r9_4[r9_5] = "\001\007\002"
    p11_1 = p11_1 and r9_3(r9_3(p11_1, "\\\\", ""), "\\%$", "")
    if p11_1 and r9_0(p11_1, "$", 1, true) then
      local r11_7 = 0
      for r11_8 in string.gmatch(p11_1, "%$([%a_][%w_]*)") do
        r11_7 = r11_7 + 1
        if r11_7 > 4 then
          break
        end
        r9_5 = r9_5 + 1
        r9_4[r9_5] = ".$" .. r9_2(r11_8)
      end
    end
  end

  local function r9_11(p12_0, p12_1)
    local r12_0
    local r12_1 = p12_0 + 1
    while true do
      r12_0 = r9_0(p9_0, p12_1, r12_1)
      if not r12_0 or r9_1(p9_0, r12_0, r12_0) ~= "\\" then
        break
      end
      r12_1 = r12_0 + 2
    end
    if r12_0 then
      return r9_1(p9_0, p12_0 + 1, r12_0 - 1), r12_0 + 1
    end
    return r9_1(p9_0, p12_0 + 1), r9_6 + 1
  end

  local function r9_12(p13_0)
    local r13_0 = r9_0(p9_0, "\n", p13_0, true)
    local r13_1 = r9_1(p9_0, p13_0, r13_0 or r9_6)
    local r13_2 = r9_0(r13_1, "?>", 1, true)
    if r13_2 then
      return p13_0 + r13_2 - 1
    end
    if r13_0 then
      return r13_0 + 1
    end
    return r9_6 + 1
  end

  local function r9_13(p14_0, p14_1)
    local r14_0 = p14_0
    local r14_1 = #p14_1
    while true do
      local r14_2 = r9_0(p9_0, "\n", r14_0, true)
      if not r14_2 then
        break
      end
      local r14_3, r14_4
      r14_3, r14_4 = r9_0(p9_0, "^[ \t]*", r14_2 + 1)
      local r14_5 = r14_4 + 1
      if r9_1(p9_0, r14_5, r14_5 + r14_1 - 1) == p14_1 then
        local r14_6 = r9_1(p9_0, r14_5 + r14_1, r14_5 + r14_1)
        if r14_6 == "" or not r9_0(r14_6, "[%w_]") then
          return r14_2, r14_5 + r14_1
        end
      end
      r14_0 = r14_2 + 1
    end
    return nil
  end

  while r9_7 <= r9_6 do
    r9_8 = r9_8 + 1
    if r9_8 > 4000 then
      break
    end
    if p9_1 then
      local r9_14, r9_15, r9_16 = r9_0(p9_0, "([\"'/#?<])", r9_7)
      if r9_14 then
        if r9_7 < r9_14 then
          r9_9(r9_1(p9_0, r9_7, r9_14 - 1))
        end
        if r9_16 == "'" then
          local r9_17, r9_18 = r9_11(r9_14, "['\\]")
          if r9_0(r9_17, "\\", 1, true) then
            r9_17 = r9_3(r9_17, "\\([\\'])", "%1")
          end
          r9_10(r9_17, false)
          r9_7 = r9_18
        elseif r9_16 == '"' then
          local r9_19, r9_20 = r9_11(r9_14, '["\\]')
          local r9_21 = r9_0
          r9_21 = r9_21(r9_19, "\\[xX0-7]")
          local r9_22 = r9_21 ~= nil
          local r9_23 = r9_10
          r9_23(WsPhpUnescapeDq(r9_19), r9_19, r9_22)
          r9_7 = r9_20
        elseif r9_16 == "/" then
          local r9_24 = r9_1(p9_0, r9_14 + 1, r9_14 + 1)
          if r9_24 == "/" then
            r9_7 = r9_12(r9_14)
            r9_9(" ")
          elseif r9_24 == "*" then
            local r9_25 = r9_0(p9_0, "*/", r9_14 + 2, true)
            if r9_25 then
              r9_7 = r9_25 + 2
            else
              r9_7 = r9_6 + 1
            end
            r9_9(" ")
          else
            r9_9("/")
            r9_7 = r9_14 + 1
          end
        elseif r9_16 == "#" then
          if r9_1(p9_0, r9_14 + 1, r9_14 + 1) == "[" then
            r9_9("#")
            r9_7 = r9_14 + 1
          else
            r9_7 = r9_12(r9_14)
            r9_9(" ")
          end
        elseif r9_16 == "?" then
          if r9_1(p9_0, r9_14 + 1, r9_14 + 1) == ">" then
            r9_9(";")
            p9_1 = false
            r9_7 = r9_14 + 2
          else
            r9_9("?")
            r9_7 = r9_14 + 1
          end
        else
          local r9_26, r9_27, r9_28, r9_29 = nil, nil, nil, nil
          if r9_1(p9_0, r9_14, r9_14 + 2) == "<<<" then
            r9_26, r9_27, r9_28, r9_29 = r9_0(p9_0, "^<<<[ \t]*([\"']?)([%a_][%w_]*)%1[ \t]*\r?\n",
              r9_14)
          end
          if r9_26 then
            local r9_30, r9_31 = r9_13(r9_27, r9_29)
            local r9_32 = nil
            if r9_30 then
              local r9_33 = r9_1
              r9_33 = r9_33(p9_0, r9_27 + 1, r9_30 - 1)
              r9_7, r9_32 = r9_31, r9_33
            else
              r9_32 = r9_1(p9_0, r9_27 + 1)
              r9_7 = r9_6 + 1
            end
            r9_10(r9_32, r9_28 ~= "'" and (r9_32 or false))
          else
            r9_9("<")
            r9_7 = r9_14 + 1
          end
        end
      else
        r9_9(r9_1(p9_0, r9_7))
        r9_7 = r9_6 + 1
      end
    else
      local r9_34 = r9_0(p9_0, "<?", r9_7, true)
      if not r9_34 then
        break
      end
      r9_7 = r9_34 + 2
      local r9_35 = r9_2(r9_1(p9_0, r9_7, r9_7 + 2))
      if r9_35 == "xml" then
        local r9_36 = r9_0
        r9_36 = r9_36(p9_0, "?>", r9_7, true)
        if not r9_36 then
          break
        end
        r9_7 = r9_36 + 2
      else
        if r9_35 == "php" then
          r9_7 = r9_7 + 3
        elseif r9_1(p9_0, r9_7, r9_7) == "=" then
          r9_7 = r9_7 + 1
          r9_9(" echo ")
        end
        p9_1 = true
        r9_9(" ")
      end
    end
  end
  local r9_37 = table.concat(r9_4)
  local r9_38 = r9_3
  r9_38 = r9_38(r9_37, "%s+", " ")
  r9_38 = r9_3(r9_38, " ?([^%w_ ]) ?", "%1")
  return r9_38
end

function WsPhpSkeletonFast(p15_0, p15_1)
  local r15_0 = string.find
  local r15_1 = string.sub
  local r15_2 = string.gsub
  local r15_3 = p15_0
  if not p15_1 then
    local r15_4 = r15_0(r15_3, "<?", 1, true)
    if not r15_4 then
      return "", false
    end
    r15_3 = r15_1(r15_3, r15_4)
  end
  if r15_0(r15_3, "[\001-\007]") then
    r15_3 = r15_2(r15_3, "[\001-\007]", " ")
  end
  if r15_0(r15_3, "\\", 1, true) then
    local r15_5 = r15_2(r15_3, "\\\\", "\005")
    r15_5 = r15_2(r15_5, "\\[\"']", "\004")
    r15_3 = r15_5
    r15_5 = r15_2
    r15_5 = r15_5(r15_3, "\\%$", "\004")
    r15_3 = r15_5
    r15_5 = r15_0
    local r15_6 = r15_3
    r15_5 = r15_5(r15_6, "\\[xX]%x%x")
    if r15_5 then
      r15_3 = r15_2(r15_3, "\\[xX](%x%x)",
        function(p16_0)
          local r16_0 = string.char(tonumber(p16_0, 16))
          if r15_0(r16_0, "[%w_]") then
            return "\003" .. r16_0
          end
          return nil
        end,
        256)
    end
    r15_5 = r15_0
    r15_6 = r15_3
    if r15_5(r15_6, "\\[0-7][0-7][0-7]") then
      r15_3 = r15_2(r15_3, "\\([0-7][0-7][0-7])",
        function(p17_0)
          local r17_0 = string.char(tonumber(p17_0, 8) % 256)
          if r15_0(r17_0, "[%w_]") then
            return "\003" .. r17_0
          end
          return nil
        end,
        128)
    end
  end
  if r15_0(r15_3, "<<<", 1, true) then
    r15_3 = r15_2(r15_3, "<<<[\"']?([%a_][%w_]*)[\"']?\r?\n.-\n[ \t]*%1", "\001\007\002")
  end
  r15_3 = r15_2(r15_3, [["([^"
]*)"]], "\001%1\002")
  if r15_0(r15_3, "\001[^\002$]*%$[%a_]") then
    r15_3 = r15_2(r15_2(r15_3, "\001([^\002$]*)(%$[%a_][%w_]*)", "%2.\001%1"),
      "\001([^\002$]*)(%$[%a_][%w_]*)", "%2.\001%1")
  end
  local r15_7 = r15_2
  r15_7 = r15_7(r15_3, "'([^'\n\001\002]*)'", "\001%1\002")
  r15_7 = r15_2(r15_7, "\001[^\002]*[^%w_:/%.%*%-%+=\003\002][^\002]*\002", "\001\007\002")
  r15_3 = r15_7
  r15_7 = r15_0
  r15_7 = r15_7(r15_3, "?>", 1, true)
  if r15_7 then
    local r15_8 = r15_2(r15_3, "%?>.-<%?", "\006")
    r15_8 = r15_2(r15_8, "\006[pP][hH][pP]", ";")
    r15_3 = r15_8
    r15_8 = r15_2
    r15_8 = r15_8(r15_3, "\006=", ";echo ")
    r15_3 = r15_8
    r15_8 = r15_2
    local r15_9 = r15_3
    r15_8 = r15_8(r15_9, "\006", ";")
    r15_3 = r15_8
    r15_8 = r15_0
    r15_9 = r15_3
    r15_8 = r15_8(r15_9, "?>", 1, true)
    if r15_8 then
      local r15_10 = r15_1
      r15_10 = r15_10(r15_3, 1, r15_8 - 1)
      r15_3 = r15_10 .. ";"
    end
  end
  local r15_11 = r15_2(r15_3, "<%?[pP][hH][pP]", " ")
  r15_11 = r15_2(r15_11, "<%?=", " echo ")
  r15_3 = r15_11
  r15_11 = r15_2
  r15_11 = r15_11(r15_3, "<%?", " ")
  r15_3 = r15_11
  r15_11 = r15_0
  local r15_12 = r15_3
  r15_11 = r15_11(r15_12, "/*", 1, true)
  if r15_11 then
    r15_3 = r15_2(r15_2(r15_3, "([%s;{}%(%),])/%*.-%*/", "%1 "), "(%w)/%*[^/\n\001\002]-%*/", "%1 ")
  end
  r15_11 = r15_0
  r15_12 = r15_3
  r15_11 = r15_11(r15_12, "//", 1, true)
  if r15_11 then
    r15_3 = r15_2(r15_3, [[([;{}%s%)])//[^
]*]], "%1")
  end
  r15_11 = r15_0
  r15_11 = r15_11(r15_3, "#", 1, true)
  if r15_11 then
    r15_3 = r15_2(r15_3, [[([;{}%s%)])#[^%[
][^
]*]], "%1")
  end
  local r15_13 = false
  r15_12 = r15_0
  if r15_12(r15_3, "64_", 1, true) then
    r15_3 = r15_2(r15_3,
      "[bB][aA][sS][eE]64_[dD][eE][cC][oO][dD][eE]%s*%(%s*\001([^\002]*)\002%s*%)",
      function(p18_0)
        if not (#p18_0 < 4) and not (#p18_0 > 4096) and not r15_0(p18_0, "[\003\007]") then
          local r18_0, r18_1 = pcall(MpCommon.Base64Decode, p18_0)
          if r18_0
            and type(r18_1) == "string"
            and #r18_1 ~= 0
            and not (#r18_1 > 64)
            and not r15_0(r18_1, "[^%w_:/%.%*%-]") then
            r15_13 = true
            return "\001!" .. r18_1 .. "\002"
          end
          return nil
        end
        return nil
      end,
      32)
  end
  r15_12 = r15_0
  r15_12 = r15_12(r15_3, "\001", 1, true)
  if r15_12 then
    local r15_14, r15_15 = string.lower, r15_1
    r15_14 = r15_14(r15_15(r15_3, 1, r15_12 - 1))
    r15_15 = r15_1
    r15_15 = r15_15(r15_3, r15_12)
    r15_3 = r15_14 .. r15_15
    r15_14 = r15_2(r15_3, "\002[^\001]*\001", string.lower)
    r15_3 = r15_14
    r15_14 = r15_2(r15_3, "\002[^\001]*$", string.lower)
    r15_3 = r15_14
  else
    r15_3 = string.lower(r15_3)
  end
  local r15_16 = r15_2(r15_2(r15_3, "%s+", " "), " ?([^%w_ ]) ?", "%1")
  return r15_16, r15_13
end

function WsPhpAnalyze(p19_0, p19_1)
  local r19_0, r19_1, r19_2, r19_3, r19_4, r19_5, r19_6, r19_7, r19_8, r19_9, r19_10, r19_11, r19_12, r19_13, r19_14, r19_15, r19_16
  local r19_17 = {}
  if type(p19_0) == "string" then
    local r19_18 = string.find
    local r19_19 = string.sub
    local r19_20 = string.lower
    local r19_21 = string.gsub
    local r19_22 = string.gmatch
    local r19_23 = string.match
    local r19_24 = {
      system = true, exec = true, shell_exec = true, passthru = true, popen = true, proc_open = true,
      pcntl_exec = true, assert = true, create_function = true, call_user_func = true,
      call_user_func_array = true
    }
    local r19_25 = {
      _get = true, _post = true, _request = true, _cookie = true, _files = true, _server = true,
      _env = true, _session = true, globals = true, this = true
    }
    local r19_26 = { _get = true, _post = true, _request = true, _cookie = true, _files = true }

    local function r19_27(p20_0, p20_1, p20_2, p20_3)
      local r20_0 = p20_3 or p19_0
      local r20_1 = p20_0 .. "("
      local r20_2, r20_3, r20_4 = 1, 0, 0
      while r20_3 < p20_1 and r20_4 < p20_1 * 4 + 12 do
        local r20_5, r20_6 = r19_18(r20_0, r20_1, r20_2, true)
        if not r20_5 then
          return
        end
        r20_2 = r20_6 + 1
        r20_4 = r20_4 + 1
        local r20_7 = true
        if r20_5 > 1 then
          local r20_8 = r19_19(r20_0, r20_5 - 1, r20_5 - 1)
          if r19_18(r20_8, "[%w_%$]") then
            r20_7 = false
          elseif r20_8 == ">" or r20_8 == ":" then
            local r20_9 = r19_19
            local r20_10 = r20_0
            local r20_11 = r20_5 > 2 and r20_5 - 2 or 1
            r20_9 = r20_9(r20_10, r20_11, r20_5 - 1)
            if r20_9 == "->" or r20_9 == "::" then
              r20_7 = false
            end
          elseif r20_8 == "\\" then
            if r20_5 > 2 and r19_18(r19_19(r20_0, r20_5 - 2, r20_5 - 2), "[%w_]") then
              r20_7 = false
            end
          elseif r20_8 == " " or r20_8 == "&" then
            local r20_12 = r19_19
            local r20_13 = r20_0
            local r20_14 = r20_5 > 10 and r20_5 - 10 or 1
            r20_12 = r20_12(r20_13, r20_14, r20_5 - 1)
            r20_13 = r19_18
            if r20_13(r20_12, "function[ &]$") or r19_18(r20_12, "new $") then
              r20_7 = false
            end
          end
        end
        if r20_7 then
          r20_3 = r20_3 + 1
          local r20_15, r20_16 = r19_18(r20_0, "^%b()", r20_6)
          local r20_17 = nil
          if r20_15 then
            r20_17 = r19_19(r20_0, r20_15 + 1, r20_16 - 1)
          else
            r20_17 = r19_19(r20_0, r20_6 + 1, r20_6 + 240)
          end
          if #r20_17 > 1200 then
            r20_17 = r19_19(r20_17, 1, 1200)
          end
          p20_2(r20_17, r20_5)
        end
      end
      if p20_3 and r20_3 < p20_1 then
        r19_17["Analysis.Incomplete"] = true
      end
    end

    local function r19_28(p21_0, p21_1)
      local r21_0 = false
      r19_27(p21_0, 1,
        function()
          r21_0 = true
        end,
        p21_1)
      return r21_0
    end

    local function r19_29(p23_0)
      return r19_18(p23_0, "headers(", 1, true) ~= nil
        and (r19_28("getallheaders", p23_0) or r19_28("apache_request_headers", p23_0))
    end

    local function r19_30(p24_0, p24_1)
      return r19_18(p24_0, "^" .. p24_1) ~= nil
        or r19_18(p24_0, "[^$:]" .. p24_1) ~= nil
        or r19_18(p24_0, "^:" .. p24_1) ~= nil
        or r19_18(p24_0, "[^:]:" .. p24_1) ~= nil
    end

    local function r19_31(p25_0)
      return r19_30(p25_0, "%$_post%f[^%w_]")
        or r19_30(p25_0, "%$_get%f[^%w_]")
        or r19_30(p25_0, "%$_request%f[^%w_]")
        or r19_30(p25_0, "%$_cookie%f[^%w_]")
        or r19_30(p25_0, "%$_files%f[^%w_]")
    end

    local r19_32 = "[pP][hH][pP]://[iI][nN][pP][uU][tT]"

    local function r19_33(p26_0)
      if r19_18(p26_0, "$_", 1, true) then
        if r19_31(p26_0) then
          return true
        end
        if r19_18(p26_0, r19_32) then
          return true
        end
        if r19_29(p26_0) then
          return true
        end
        if r19_30(p26_0, "%$_server%[%$") then
          return true
        end
        if r19_30(p26_0, "%$_server%[\001!?[hH][tT][tT][pP]_") then
          return true
        end
        return false
      end
      if r19_18(p26_0, r19_32) then
        return true
      end
      if r19_29(p26_0) then
        return true
      end
      return false
    end

    local function r19_34(p27_0)
      if r19_18(p27_0, "(", 1, true) then
        if r19_18(p27_0, "escapeshell", 1, true) then
          p27_0 = r19_21(r19_21(p27_0, "escapeshellarg%b()", ""), "escapeshellcmd%b()", "")
        end
        if r19_18(p27_0, "isset(", 1, true) then
          p27_0 = r19_21(p27_0, "isset%b()", "")
        end
        if r19_18(p27_0, "empty(", 1, true) then
          p27_0 = r19_21(p27_0, "empty%b()", "")
        end
        if r19_18(p27_0, "count(", 1, true) then
          p27_0 = r19_21(p27_0, "count%b()", "")
        end
        if r19_18(p27_0, "strlen(", 1, true) then
          p27_0 = r19_21(p27_0, "strlen%b()", "")
        end
        if r19_18(p27_0, "md5(", 1, true) then
          p27_0 = r19_21(p27_0, "md5%b()", "")
        end
        if r19_18(p27_0, "sha1(", 1, true) then
          p27_0 = r19_21(p27_0, "sha1%b()", "")
        end
        return p27_0
      end
      return p27_0
    end

    local function r19_35(p28_0)
      if r19_18(p28_0, "(", 1, true) then
        if r19_18(p28_0, "var_export(", 1, true) then
          p28_0 = r19_21(p28_0, "var_export%b()", "")
        end
        if r19_18(p28_0, "json_encode(", 1, true) then
          p28_0 = r19_21(p28_0, "%f[%w_]json_encode%b()", "")
        end
        if r19_18(p28_0, "serialize(", 1, true) then
          p28_0 = r19_21(p28_0, "%f[%w_]serialize%b()", "")
        end
        if r19_18(p28_0, "addslashes(", 1, true) then
          p28_0 = r19_21(p28_0, "addslashes%b()", "")
        end
        if r19_18(p28_0, "htmlspecialchars(", 1, true) then
          p28_0 = r19_21(p28_0, "htmlspecialchars%b()", "")
        end
        if r19_18(p28_0, "htmlentities(", 1, true) then
          p28_0 = r19_21(p28_0, "htmlentities%b()", "")
        end
        return p28_0
      end
      return p28_0
    end

    local function r19_36(p29_0)
      if r19_18(p29_0, "val(", 1, true) then
        p29_0 = r19_21(r19_21(p29_0, "intval%b()", ""), "floatval%b()", "")
      end
      if r19_18(p29_0, "absint(", 1, true) then
        p29_0 = r19_21(p29_0, "absint%b()", "")
      end
      if r19_18(p29_0, "(int)", 1, true) then
        p29_0 = r19_21(r19_21(p29_0, "%(int%)%$[%w_]+%b[]", ""), "%(int%)%$[%w_]+", "")
      end
      if r19_18(p29_0, "(float)", 1, true) then
        p29_0 = r19_21(r19_21(p29_0, "%(float%)%$[%w_]+%b[]", ""), "%(float%)%$[%w_]+", "")
      end
      return p29_0
    end

    local r19_37 = {
      "base64_decode", "gzinflate", "gzuncompress", "gzdecode", "str_rot13", "hex2bin",
      "convert_uudecode", "strrev"
    }
    for r19_38 = 1, #r19_37 do
      if r19_28(r19_37[r19_38]) then
        r19_17["Xform.Decode"] = true
        break
      end
    end
    if p19_1
      or r19_18(p19_0, "pack(\001H*\002", 1, true)
      or r19_18(p19_0, "pack(\001h*\002", 1, true) then
      r19_17["Xform.Decode"] = true
    end
    if r19_28("chr") and r19_28("ord") and r19_18(p19_0, "^", 1, true) then
      r19_17["Xform.CharLoop"] = true
    end
    local r19_39 = false
    if p19_1 then
      r19_39 = true
    end

    local function r19_40(p30_0)
      if r19_18(p30_0, "\007", 1, true) then
        return nil
      end
      if r19_19(p30_0, 1, 1) == "!" then
        return r19_19(p30_0, 2)
      end
      return p30_0
    end

    local function r19_41(p31_0)
      if #p31_0 <= 64 and not r19_18(p31_0, "[^%w_:/%.%*%-]") then
        return "\001!" .. p31_0 .. "\002"
      end
      return "\001\007\002"
    end

    local function r19_42(p32_0)
      if r19_18(p32_0, "\002.\001", 1, true) then
        p32_0 = r19_21(p32_0, "\002%.\001!?", "\003")
      end
      if r19_18(p32_0, "\003", 1, true) then
        p32_0 = r19_21(r19_21(p32_0, "\001!?([^\002]*\003[^\002]*)\002", "\001!%1\002"), "\003", "")
      end
      return p32_0
    end

    local function r19_43(p33_0)
      local r33_0, r33_1 = 0, 0
      if r19_18(p33_0, "pack(", 1, true) then
        local r33_2, r33_3 = r19_21(p33_0, "pack%(\001!?([hH])%*\002,\001([^\002]*)\002%)",
          function(p34_0, p34_1)
            local r34_0 = r19_40(p34_1)
            local r34_1 = r34_0 and r0_0(p34_0, r34_0)
            if r34_1 then
              r19_39 = true
              return r19_41(r34_1)
            end
            return nil
          end,
          32)
        r33_1 = r33_3
        p33_0 = r33_2
        r33_0 = r33_0 + r33_1
      end
      if r19_18(p33_0, "hex2bin(", 1, true) then
        local r33_4, r33_5 = r19_21(p33_0, "hex2bin%(\001([^\002]*)\002%)",
          function(p35_0)
            local r35_0 = r19_40(p35_0)
            local r35_1 = r35_0 and WsPhpUnhex(r35_0)
            if r35_1 then
              r19_39 = true
              return r19_41(r35_1)
            end
            return nil
          end,
          32)
        r33_1 = r33_5
        p33_0 = r33_4
        r33_0 = r33_0 + r33_1
      end
      if r19_18(p33_0, "base64_decode(", 1, true) then
        local r33_6, r33_7 = r19_21(p33_0, "base64_decode%(\001([^\002]*)\002%)",
          function(p36_0)
            local r36_0 = r19_40(p36_0)
            if r36_0 and not (#r36_0 < 4) and not (#r36_0 > 4096) then
              local r36_1, r36_2 = pcall(MpCommon.Base64Decode, r36_0)
              if r36_1 and type(r36_2) == "string" and #r36_2 ~= 0 then
                r19_39 = true
                return r19_41(r36_2)
              end
              return nil
            end
            return nil
          end,
          32)
        r33_1 = r33_7
        p33_0 = r33_6
        r33_0 = r33_0 + r33_1
      end
      if r19_18(p33_0, "strrev(", 1, true) then
        local r33_8, r33_9 = r19_21(p33_0, "strrev%(\001([^\002]*)\002%)",
          function(p37_0)
            local r37_0 = r19_40(p37_0)
            if r37_0 and #r37_0 ~= 0 and not (#r37_0 > 4096) then
              r19_39 = true
              return r19_41(string.reverse(r37_0))
            end
            return nil
          end,
          32)
        r33_1 = r33_9
        p33_0 = r33_8
        r33_0 = r33_0 + r33_1
      end
      if r19_18(p33_0, "str_rot13(", 1, true) then
        local r33_10, r33_11 = r19_21(p33_0, "str_rot13%(\001([^\002]*)\002%)",
          function(p38_0)
            local r38_0 = r19_40(p38_0)
            if r38_0 and #r38_0 ~= 0 and not (#r38_0 > 4096) then
              r19_39 = true
              return r19_41(WsPhpRot13(r38_0))
            end
            return nil
          end,
          32)
        r33_1 = r33_11
        p33_0 = r33_10
        r33_0 = r33_0 + r33_1
      end
      return p33_0, r33_0
    end

    if r19_18(p19_0, "chr(", 1, true) then
      p19_0 = r19_21(p19_0, "chr%((%d+)%)",
        function(p39_0)
          local r39_0 = tonumber(p39_0)
          if r39_0 and not (r39_0 > 255) then
            return r19_41(string.char(r39_0))
          end
          return nil
        end,
        128)
    end
    p19_0 = r19_42(p19_0)
    for r19_44 = 1, 2 do
      local r19_45 = 0
      local r19_46, r19_47 = r19_43(p19_0)
      r19_45 = r19_47
      p19_0 = r19_46
      if r19_45 == 0 then
        break
      end
      local r19_48 = r19_42(p19_0)
      p19_0 = r19_48
    end
    if r19_39 then
      r19_17["Xform.LitDecode"] = true
    end
    local r19_49 = #p19_0
    local r19_50 = {}
    local r19_51, r19_52, r19_53 = nil, 1, 0
    for r19_54 = 1, 160 do
      local r19_55, r19_56 = r19_18(p19_0, "%f[%w_]function%f[^%w_]", r19_52)
      if not r19_55 then
        r19_52 = r19_49 + 1
        break
      end
      r19_52 = r19_56 + 1
      local r19_57, r19_58 = r19_18(p19_0, "^%s*&?[%w_]*%b()", r19_52)
      if r19_58 then
        local r19_59 = r19_18(p19_0, "{", r19_58 + 1, true)
        if r19_59
          and r19_59 - r19_58 <= 256
          and not r19_18(r19_19(p19_0, r19_58 + 1, r19_59 - 1), ";", 1, true) then
          local r19_60, r19_61 = r19_18(p19_0, "^%b{}", r19_59)
          if not r19_61 then
            r19_51 = r19_59
            r19_17["Analysis.Incomplete"] = true
            break
          end
          while r19_53 > 0 and r19_50[r19_53].last < r19_59 do
            r19_53 = r19_50[r19_53].parent
          end
          r19_50[#r19_50 + 1] = { first = r19_59 + 1, last = r19_61 - 1, parent = r19_53 }
          r19_53 = #r19_50
        end
      end
    end
    if r19_52 <= r19_49 and not r19_51 then
      r19_51 = r19_18(p19_0, "%f[%w_]function%f[^%w_]", r19_52)
      if r19_51 then
        r19_17["Analysis.Incomplete"] = true
      end
    end
    local r19_62 = {}

    local function r19_63(p40_0)
      if r19_51 and r19_51 <= p40_0 then
        return nil
      end
      if r19_62[p40_0] == nil then
        local r40_0 = 1
        local r40_1 = #r19_50
        local r40_2 = 0
        while r40_0 <= r40_1 do
          local r40_3 = r40_0 + (r40_1 - r40_0 - (r40_1 - r40_0) % 2) / 2
          if r19_50[r40_3].first <= p40_0 then
            r40_0 = r40_3 + 1
            r40_2 = r40_3
          else
            r40_1 = r40_3 - 1
          end
        end
        while r40_2 > 0 and r19_50[r40_2].last < p40_0 do
          r40_2 = r19_50[r40_2].parent
        end
        r19_62[p40_0] = r40_2
        return r40_2
      end
      return r19_62[p40_0]
    end

    local r19_64 = false
    local r19_65, r19_66 = nil, nil
    local r19_67, r19_68 = 0, 1
    local r19_69 = r19_49 + 1

    local function r19_70(p41_0)
      r19_64 = false
      r19_67 = r19_63(p41_0)
      r19_68 = r19_67 and r19_67 > 0 and r19_50[r19_67].first or 1
      r19_69 = p41_0
      return r19_67 ~= nil
    end

    local function r19_71(p42_0)
      local r42_0 = r19_19(p19_0, p42_0 > 2 and p42_0 - 2 or 1, p42_0 - 1)
      return r42_0 ~= "::" and r42_0 ~= "->" and r19_19(r42_0, -1) ~= "$"
    end

    local r19_72 = {}
    local r19_73, r19_74 = 0, 0
    for r19_75 in r19_22(p19_0, "\001!([acepsACEPS][%w_]+)\002") do
      r19_74 = r19_74 + 1
      if r19_74 > 60 then
        break
      end
      local r19_76 = r19_20(r19_75)
      if r19_24[r19_76] and not r19_72[r19_76] then
        r19_72[r19_76] = true
        r19_73 = r19_73 + 1
      end
    end
    if r19_73 >= 1 then
      r19_17["Indirect.HiddenSink"] = true
    end
    if r19_73 >= 3 then
      r19_17["Indirect.HiddenSinkMulti"] = true
    end
    local r19_77 = false
    if r19_73 >= 1 then
      local r19_78 = 0
      r19_0, r19_1, r19_2 = r19_22(p19_0, "\001!([acepsACEPS][%w_]+)\002%)?%(")
      for r19_79 in r19_0, r19_1, r19_2 do
        r19_78 = r19_78 + 1
        if r19_78 > 60 then
          break
        end
        local r19_80 = r19_20
        r19_80 = r19_80(r19_79)
        r19_80 = r19_24[r19_80]
        if r19_80 then
          r19_77 = true
        end
      end
    end
    local r19_81 = {}
    local r19_82 = 0
    local r19_83, r19_84, r19_85 = r19_22(p19_0, "%$([%a_][%w_]*)=\001(!?)([acepsACEPS][%w_]+)\002")
    for r19_86, r19_87, r19_88 in r19_83, r19_84, r19_85 do
      r19_82 = r19_82 + 1
      if r19_82 > 200 then
        break
      end
      local r19_89 = r19_20
      r19_89 = r19_89(r19_88)
      r19_89 = r19_24[r19_89]
      if r19_89 then
        if r19_87 == "!" then
          r19_81[r19_86] = "hidden"
        else
          r19_81[r19_86] = "plain"
        end
      end
    end
    local r19_90 = false
    r19_84 = r19_18(p19_0, "=$_server;", 1, true)
    if r19_84 then
      r19_90 = true
    end

    function r19_84(p43_0)
      local r43_0 = p43_0
      for r43_1 = 1, 32 do
        local r43_2, r43_3, r43_4 = r19_18(p19_0, "([%(%[%){},;%]])", r43_0)
        if not r43_2 then
          if r19_49 - p43_0 < 1500 then
            return r19_19(p19_0, p43_0)
          end
          break
        end
        if r43_2 - p43_0 > 1500 then
          break
        end
        if r43_4 ~= "(" and r43_4 ~= "[" then
          return r19_19(p19_0, p43_0, r43_2 - 1)
        end
        local r43_5 = nil
        if r43_4 == "(" then
          r43_3, r43_5 = r19_18(p19_0, "^%b()", r43_2)
        else
          r43_3, r43_5 = r19_18(p19_0, "^%b[]", r43_2)
        end
        if not r43_5 or r43_5 - p43_0 > 1500 then
          break
        end
        r43_0 = r43_5 + 1
      end
      r19_17["Analysis.Incomplete"] = true
      return ""
    end

    r19_85 = {}
    local r19_91 = r19_18
    r19_91 = r19_91(p19_0, "foreach(", 1, true)
    if r19_91 then
      local r19_92 = 0
      r19_3, r19_4, r19_5 = r19_22(p19_0, "()foreach%(([^;{]-) ?as ?&?(%$[^%)]*)%)")
      local r19_93, r19_94 = nil, nil
      for r19_95, r19_96, r19_97 in r19_3, r19_4, r19_5 do
        r19_92 = r19_92 + 1
        if r19_92 > 40 then
          break
        end
        r19_6, r19_7, r19_8 = r19_22(r19_97, "%$([%a_][%w_]*)")
        r19_9, r19_10 = r19_93, r19_94
        for r19_98 in r19_6, r19_7, r19_8 do
          if not r19_85[r19_98] then
            r19_85[r19_98] = {}
          end
          local r19_99 = r19_85[r19_98]
          local r19_100 = #r19_99 + 1
          local r19_101 = {}
          r19_101.expr = r19_96
          r19_101.pos = r19_95
          local r19_102 = r19_63
          r19_102 = r19_102(r19_95)
          r19_101.scope = r19_102
          r19_99[r19_100] = r19_101
          r19_9, r19_10 = r19_100, r19_101
        end
        r19_93, r19_94 = r19_9, r19_10
      end
      r19_11, r19_12 = r19_93, r19_94
    else
      r19_11 = nil
      r19_12 = nil
    end
    local r19_103 = {}
    local r19_104, r19_105 = 0, nil

    local function r19_106(p44_0)
      if r19_64 then
        return r19_65(p44_0, r19_69)
      end
      return r19_33(p44_0) or r19_65(p44_0, r19_69)
    end

    local function r19_107(p45_0, p45_1, p45_2)
      local r45_0 = r19_69
      r19_69 = p45_2
      local r45_1 = r19_105(p45_0, p45_1)
      r19_69 = r45_0
      return r45_1
    end

    local function r19_108(p46_0, p46_1, p46_2)
      local r46_0 = r19_23(r19_19(p19_0, p46_2, p46_0 - 1), "([^;{}]*)$")
      return (r46_0 == "" or r46_0 == "@") and not r19_18(r19_19(p19_0, p46_0, p46_1 - 1), "[{}]")
    end

    local function r19_109(p47_0, p47_1)
      local r47_0 = p47_0 .. ":" .. r19_69 .. (r19_64 and ":h" or ":r")
      local r47_1 = r19_103[r47_0]
      if r47_1 == nil then
        if not r19_25[p47_0] and r19_67 ~= nil then
          if not (p47_1 > 5) and not (r19_104 >= 60) then
            r19_104 = r19_104 + 1
            r19_103[r47_0] = 0
            local r47_2 = 0
            local r47_3 = r19_68
            local r47_4 = "$" .. p47_0 .. "="
            local r47_5, r47_6 = r19_68, 0
            while r47_6 < 6 do
              local r47_7, r47_8 = r19_18(p19_0, r47_4, r47_5, true)
              if not r47_7 then
                break
              end
              if r19_69 <= r47_7 then
                break
              end
              r47_5 = r47_8 + 1
              r47_6 = r47_6 + 1
              local r47_9 = r19_19(p19_0, r47_8 + 1, r47_8 + 1)
              if r47_9 ~= "=" and r47_9 ~= ">" and r19_71(r47_7) and r19_63(r47_7) == r19_67 then
                local r47_10 = r19_107(r19_84(r47_8 + 1), p47_1 + 1, r47_7)
                if r19_108(r47_7, r19_69, r19_68) then
                  r47_3 = r47_7
                  r47_2 = r47_10
                elseif r47_2 < r47_10 then
                  r47_2 = r47_10
                end
              end
            end
            r47_4 = "$" .. p47_0 .. ".="
            r47_5, r47_6 = r47_3, 0
            while r47_6 < 4 and r47_2 < 2 do
              local r47_11, r47_12 = r19_18(p19_0, r47_4, r47_5, true)
              if not r47_11 then
                break
              end
              if r19_69 <= r47_11 then
                break
              end
              r47_5 = r47_12 + 1
              r47_6 = r47_6 + 1
              if r19_71(r47_11) and r19_63(r47_11) == r19_67 then
                local r47_13 = r19_107(r19_84(r47_12 + 1), p47_1 + 1, r47_11)
                if r47_2 < r47_13 then
                  r47_2 = r47_13
                end
              end
            end
            r47_4 = "$" .. p47_0 .. "["
            r47_5, r47_6 = r47_3, 0
            while r47_6 < 8 and r47_2 < 2 do
              local r47_14, r47_15 = r19_18(p19_0, r47_4, r47_5, true)
              if not r47_14 then
                break
              end
              if r19_69 <= r47_14 then
                break
              end
              r47_5 = r47_15 + 1
              r47_6 = r47_6 + 1
              local r47_16 = r47_15
              local r47_17 = r19_71(r47_14)
              r47_17 = r47_17 and r19_63(r47_14) == r19_67
              local r47_18 = 0
              while r47_17 and r19_19(p19_0, r47_16, r47_16) == "[" do
                local r47_19, r47_20 = r19_18(p19_0, "^%b[]", r47_16)
                r47_18 = r47_18 + 1
                if not r47_20 or r47_18 > 6 then
                  r19_17["Analysis.Incomplete"] = true
                  r47_17 = false
                  break
                end
                r47_16 = r47_20 + 1
              end
              if r47_17 and r19_19(p19_0, r47_16, r47_16) == "=" then
                local r47_21 = r19_19(p19_0, r47_16 + 1, r47_16 + 1)
                if r47_21 ~= "=" and r47_21 ~= ">" then
                  local r47_22 = r19_107(r19_84(r47_16 + 1), p47_1 + 1, r47_14)
                  if r47_2 < r47_22 then
                    r47_2 = r47_22
                  end
                end
              end
            end
            local r47_23 = r19_85[p47_0]
            if r47_23 and r47_2 < 2 then
              for r47_24, r47_25 in ipairs(r47_23) do
                if r47_25.scope == r19_67 and r47_25.pos >= r47_3 and r47_25.pos < r19_69 then
                  local r47_26 = r19_23(r47_25.expr, "^%$([%a_][%w_]*)$")
                  local r47_27 = nil
                  r47_27 = r47_26 and r19_66(r47_26, r47_25.pos, 0) and 2
                    or r19_107(r47_25.expr, p47_1 + 1, r47_25.pos)
                  if r47_2 < r47_27 then
                    r47_2 = r47_27
                  end
                end
              end
            end
            r19_103[r47_0] = r47_2
            return r47_2
          end
          r19_17["Analysis.Incomplete"] = true
          return 0
        end
        return 0
      end
      return r47_1
    end

    function r19_105(p48_0, p48_1)
      if p48_0 == "$_server" then
        r19_90 = true
      end
      local r48_0 = r19_34(p48_0)
      local r48_1 = r19_36(r48_0)
      if r19_106(r48_1) then
        return 2
      end
      do
        local r48_2, r48_3 = 0, 0
        local r48_4 = r19_18(r48_1, "$", 1, true)
        local r48_5
        if r48_4 then
          local r48_6, r48_7, r48_8 = r19_22(r48_1, "%$([%a_][%w_]*)")
          r48_5 = r48_2
          for r48_9 in r48_6, r48_7, r48_8 do
            r48_3 = r48_3 + 1
            if r48_3 > 8 then
              r48_5 = r48_2
              break
            end
            local r48_10 = r19_109(r48_9, p48_1)
            if r48_10 == 2 then
              return 2
            end
            if r48_2 < r48_10 then
              r48_2 = r48_10
            end
          end
        else
          r48_5 = r48_2
        end
        local r48_11 = r48_5 == 1
        local r48_12
        if r48_11 or r48_1 == r48_0 then
          r48_12 = r48_11
        elseif r19_106(r48_0) then
          r48_12 = true
        else
          local r48_13 = 0
          local r48_14, r48_15, r48_16 = r19_22(r48_0, "%$([%a_][%w_]*)")
          r48_12 = r48_11
          for r48_17 in r48_14, r48_15, r48_16 do
            r48_13 = r48_13 + 1
            if r48_13 > 8 then
              break
            end
            if r19_109(r48_17, p48_1) >= 1 then
              r48_12 = true
              break
            end
          end
        end
        if r48_12 then
          local r48_18 = r19_18(p48_0, "chr(", 1, true)
          if r48_18 then
            return 2
          end
          return 1
        end
        return 0
      end
    end

    local function r19_110(p49_0, p49_1, p49_2)
      if r19_70(p49_1) then
        r19_64 = p49_2 == true
        return r19_105(p49_0, 0) == 2
      end
      return false
    end

    local function r19_111(p50_0)
      local r50_0 = {}
      local r50_1, r50_2, r50_3 = 1, 1, 0
      while r50_3 < 32 do
        local r50_4, r50_5, r50_6 = r19_18(p50_0, "([%(%[{,])", r50_2)
        if not r50_4 then
          r50_0[#r50_0 + 1] = r19_19(p50_0, r50_1)
          return r50_0
        end
        r50_3 = r50_3 + 1
        if r50_6 == "," then
          r50_0[#r50_0 + 1] = r19_19(p50_0, r50_1, r50_4 - 1)
          local r50_7 = r50_4 + 1
          r50_2 = r50_4 + 1
          r50_1 = r50_7
          if #r50_0 == 3 then
            return r50_0
          end
        else
          local r50_8
          if r50_6 == "(" then
            local r50_9
            r50_8 = r50_9
          elseif r50_6 == "[" then
            local r50_10
            r50_8 = r50_10
          else
            local r50_11
            r50_8 = r50_11
          end
          if not r50_8 then
            r19_17["Analysis.Incomplete"] = true
            return {}
          end
          r50_2 = r50_8 + 1
        end
      end
      r19_17["Analysis.Incomplete"] = true
      return {}
    end

    local function r19_112(p51_0, p51_1, p51_2)
      local r51_0 = "$" .. p51_0 .. "="
      local r51_1 = r19_63(p51_1)
      local r51_2, r51_3 = r51_1 and r51_1 > 0 and r19_50[r51_1].first or 1, 0
      while r51_3 < 24 do
        local r51_4, r51_5 = r19_18(p19_0, r51_0, r51_2, true)
        if not r51_4 or p51_1 <= r51_4 then
          return true
        end
        r51_3 = r51_3 + 1
        r51_2 = r51_5 + 1
        local r51_6 = r19_19(p19_0, r51_5 + 1, r51_5 + 1)
        if r51_6 ~= "="
          and r51_6 ~= ">"
          and r19_71(r51_4)
          and r51_1 ~= nil
          and r19_63(r51_4) == r51_1 then
          local r51_7 = p51_2
          r51_7(r19_84(r51_5 + 1), r51_4)
        end
      end
      r19_17["Analysis.Incomplete"] = true
      return false
    end

    local function r19_113(p52_0, p52_1)
      local r52_0, r52_1
      if r19_112(p52_0, p52_1,
        function(p53_0, p53_1)
          r52_0, r52_1 = p53_0, p53_1
        end) then
        return r52_0, r52_1
      end
      return nil
    end

    function r19_66(p54_0, p54_1, p54_2)
      if p54_0 == "_server" then
        local r54_0 = r19_19(p19_0, p54_1 > 2 and p54_1 - 2 or 1, p54_1 - 1)
        return r54_0 ~= "::" and r19_19(r54_0, -1) ~= "$"
      end
      local r54_1 = p54_0 .. ":" .. p54_1 .. ":s"
      local r54_2 = r19_103[r54_1]
      if r54_2 == nil then
        local r54_3 = r19_63(p54_1)
        if r54_3 == nil then
          return false
        end
        if not (p54_2 >= 4) and not (r19_104 >= 60) then
          r19_104 = r19_104 + 1
          r19_103[r54_1] = -1
          local r54_4 = r54_3 > 0 and r19_50[r54_3].first or 1
          local r54_5 = false
          local r54_6 = r19_112(p54_0, p54_1,
            function(p55_0, p55_1)
              local r55_0, r55_1 = r19_23(p55_0, "^(&?)%$([%a_][%w_]*)$")
              local r55_2 = r55_0 == "&" and p54_1 or p55_1
              local r55_3 = r55_1 ~= nil and r19_66(r55_1, r55_2, p54_2 + 1)
              if r55_3 or r19_108(p55_1, p54_1, r54_4) then
                r54_5 = r55_3
              end
            end)
          r19_103[r54_1] = r54_6 and r54_5 and 2 or 0
          return r19_103[r54_1] == 2
        end
        r19_17["Analysis.Incomplete"] = true
        return false
      end
      if r54_2 == -1 then
        r19_17["Analysis.Incomplete"] = true
      end
      return r54_2 == 2
    end

    function r19_65(p56_0, p56_1)
      if r19_29(p56_0) then
        return true
      end
      if r19_18(p56_0, "[", 1, true) then
        local r56_0 = 0
        for r56_1, r56_2, r56_3 in r19_22(p56_0, "()%$([%a_][%w_]*)(%b[])") do
          r56_0 = r56_0 + 1
          if r56_0 > 12 then
            r19_17["Analysis.Incomplete"] = true
            return false
          end
          local r56_4 = r19_19
          local r56_5 = r56_1 > 2 and r56_1 - 2 or 1
          r56_4 = r56_4(p56_0, r56_5, r56_1 - 1)
          if r56_4 ~= "::" and r19_19(r56_4, -1) ~= "$" and r19_66(r56_2, p56_1, 0) then
            local r56_6 = r19_23(r56_3, "^%[\001!?([^\002]*)\002%]$")
            local r56_7 = r19_23(r56_3, "^%[%$([%a_][%w_]*)%]$")
            if r56_7 then
              local r56_8 = r19_113(r56_7, p56_1)
              r56_6 = r56_8 and r19_23(r56_8, "^\001!?([^\002]*)\002$")
              if not r56_6 then
                return true
              end
            end
            if r56_6 and r19_19(r19_20(r56_6), 1, 5) == "http_" then
              return true
            end
          end
        end
        return false
      end
      return false
    end

    local function r19_114(p57_0, p57_1, p57_2)
      if p57_2 >= 4 then
        r19_17["Analysis.Incomplete"] = true
        return nil
      end
      local r57_0 = r19_23(p57_0, "^(%b())$")
      if r57_0 then
        p57_0 = r19_19(r57_0, 2, -2)
      end
      local r57_1 = r19_23(p57_0, "^\001!?([^\002]*)\002$")
      if r57_1 then
        if r19_18(r57_1, "\007", 1, true) then
          return nil
        end
        return "l:" .. r19_20(r57_1)
      end
      local r57_2 = r19_23(p57_0, "^%$([%a_][%w_]*)$")
      if r57_2 then
        local r57_3, r57_4 = r19_113(r57_2, p57_1)
        local r57_5 = r57_4 or 1
        local r57_6 = nil
        local r57_7 = r19_63(p57_1)
        for r57_8 = 1, 8 do
          local r57_9, r57_10 = r19_18(p19_0, "$" .. r57_2 .. ".=", r57_5, true)
          if not r57_9 or p57_1 <= r57_9 then
            break
          end
          r57_5 = r57_10 + 1
          if r19_71(r57_9) and r19_63(r57_9) == r57_7 then
            r57_6 = r57_9
          end
        end
        local r57_11 = r19_18
        local r57_12 = p19_0
        local r57_13, r57_14 = "$", r57_2
        local r57_15 = r57_13 .. r57_14 .. ".="
        r57_14 = r57_5
        r57_11 = r57_11(r57_12, r57_15, r57_14, true)
        if r57_11 and r57_11 < p57_1 then
          r19_17["Analysis.Incomplete"] = true
          return nil
        end
        local r57_16 = r19_18
        local r57_17 = p19_0
        r57_14 = "%$"
        local r57_18 = r57_2
        local r57_19 = r57_14 .. r57_18 .. "%b[]="
        r57_18 = r57_4 or 1
        r57_16 = r57_16(r57_17, r57_19, r57_18)
        if r57_16 and r57_16 < p57_1 and r19_63(r57_16) == r57_7 then
          r19_17["Analysis.Incomplete"] = true
          return nil
        end
        if r57_6 then
          local r57_20 = r57_6
          return "m:" .. r57_20
        end
        if r57_3 then
          local r57_21 = r19_114(r57_3, r57_4, p57_2 + 1)
          if r57_21 then
            return r57_21
          end
        end
        local r57_22 = r57_2
        return "v:" .. r57_22 .. ":" .. (r57_4 or 0)
      end
      local r57_23 = {}
      local r57_24 = {}
      local r57_25, r57_26 = true, 1
      for r57_27 = 1, 8 do
        local r57_28, r57_29 = r19_18(p57_0, "^%$[%a_][%w_]*", r57_26)
        if not r57_28 then
          r57_28, r57_29 = r19_18(p57_0, "^\001[^\002]*\002", r57_26)
        end
        if not r57_28 then
          return nil
        end
        local r57_30 = r19_114(r19_19(p57_0, r57_28, r57_29), p57_1, p57_2 + 1)
        if not r57_30 then
          return nil
        end
        r57_23[#r57_23 + 1] = r57_30
        if r19_19(r57_30, 1, 2) == "l:" then
          r57_24[#r57_24 + 1] = r19_19(r57_30, 3)
        else
          r57_25 = false
        end
        if r57_29 == #p57_0 then
          if r57_25 then
            return "l:" .. table.concat(r57_24)
          end
          return "c:" .. table.concat(r57_23, "\004")
        end
        if r19_19(p57_0, r57_29 + 1, r57_29 + 1) ~= "." then
          return nil
        end
        r57_26 = r57_29 + 2
      end
      r19_17["Analysis.Incomplete"] = true
      return nil
    end

    local function r19_115(p58_0, p58_1, p58_2)
      if p58_2 >= 4 then
        r19_17["Analysis.Incomplete"] = true
        return nil
      end
      local r58_0 = r19_23(p58_0, "^%$([%a_][%w_]*)$")
      if r58_0 then
        local r58_1, r58_2 = r19_113(r58_0, p58_1)
        if r58_1 then
          return r19_115(r58_1, r58_2, p58_2 + 1)
        end
        return nil
      end
      local r58_3 = r19_23(p58_0, "^@?fopen(%b())$")
      if r58_3 then
        local r58_4 = r19_111(r19_19(r58_3, 2, -2))
        local r58_5 = r58_4[2] and r19_23(r58_4[2], "^\001!?([^\002]*)\002$")
        if r58_5 and not r19_18(r58_5, "[waxc+]") then
          return nil
        end
        return r58_4[1] and r19_114(r58_4[1], p58_1, 0) or nil
      end
      return nil
    end

    local r19_116 = r19_31
    r19_116 = r19_116(p19_0)
    if r19_116
      or r19_18(p19_0, r19_32)
      or r19_28("getallheaders")
      or r19_28("apache_request_headers") then
      r19_17["Src.Request"] = true
    end
    r19_116 = r19_30
    if r19_116(p19_0, "%$_server%[%$") then
      r19_17["Src.ServerDynKey"] = true
    end
    local r19_117 = r19_18(p19_0, "$_server", 1, true)
    if r19_117 and r19_18(p19_0, "\001!?[hH][tT][tT][pP]_") then
      local r19_118 = {
        http_host = true, http_user_agent = true, http_connection = true, http_cache_control = true,
        http_cookie = true, http_referer = true, http_content_type = true,
        http_content_length = true, http_authorization = true, http_x_requested_with = true,
        http_origin = true, http_pragma = true, http_upgrade_insecure_requests = true,
        http_upgrade = true, http_dnt = true, http_range = true, http_te = true, http_via = true,
        http_expect = true, http_keep_alive = true, http_proxy = true, http_client_ip = true,
        http_x_real_ip = true, http_x_cluster_client_ip = true, http_forwarded = true,
        http_forwarded_for = true, http_true_client_ip = true, http_x_http_method_override = true,
        http_x_original_url = true, http_x_rewrite_url = true, http_front_end_https = true,
        http_x_wap_profile = true, http_profile = true, http_x_csrf_token = true,
        http_x_xsrf_token = true
      }
      local r19_119 = {
        "http_x_forwarded", "http_sec_", "http_cf_", "http_if_", "http_accept", "http_x_wp_",
        "http_x_wc_", "http_x_hub_", "http_x_github_", "http_stripe_"
      }

      local function r19_120(p59_0)
        local r59_0 = r19_20(p59_0)
        local r59_1 = r19_118[r59_0]
        if not r59_1 then
          for r59_2 = 1, #r19_119 do
            local r59_3 = r19_119[r59_2]
            if r19_19(r59_0, 1, #r59_3) == r59_3 then
              r59_1 = true
              break
            end
          end
        end
        if not r59_1 then
          r19_17["Gate.CustomHeader"] = true
        end
      end

      local r19_121 = 0
      for r19_122, r19_123, r19_124 in r19_22(p19_0,
        "()%$([%a_][%w_]*)%[\001!?([hH][tT][tT][pP]_[%w_]+)\002%]") do
        r19_121 = r19_121 + 1
        if r19_121 > 60 then
          r19_17["Analysis.Incomplete"] = true
          break
        end
        if r19_66(r19_123, r19_122, 0) then
          r19_120(r19_124)
        end
      end
      if not r19_17["Gate.CustomHeader"] then
        local r19_125 = 0
        for r19_126, r19_127, r19_128 in r19_22(p19_0, "()%$([%a_][%w_]*)%[%$([%a_][%w_]*)%]") do
          r19_125 = r19_125 + 1
          if r19_125 > 60 then
            r19_17["Analysis.Incomplete"] = true
            break
          end
          if r19_66(r19_127, r19_126, 0) then
            local r19_129 = r19_113(r19_128, r19_126)
            local r19_130
            if r19_129 then
              local r19_131 = r19_23
              r19_131 = r19_131(r19_129, "^\001!?([hH][tT][tT][pP]_[%w_]+)\002$")
              r19_130 = r19_131
            else
              r19_130 = r19_129
            end
            if r19_130 then
              local r19_132 = r19_120
              r19_132(r19_130)
            end
          end
        end
      end
    end
    local r19_133, r19_134 = r19_18(p19_0, "function_exists($", 1, true)
    if r19_134 and r19_18(p19_0, "function_exists($", r19_134 + 1, true) then
      r19_17["Indirect.FuncProbe"] = true
    end
    local r19_135, r19_136, r19_137 = false, false, false

    local function r19_138(p60_0, p60_1)
      r19_135 = true
      if not r19_136 and r19_110(p60_0, p60_1) then
        r19_136 = true
      end
      if r19_136 and not r19_137 and r19_110(p60_0, p60_1, true) then
        r19_137 = true
      end
    end

    local function r19_139(p61_0, p61_1)
      r19_135 = true
      local r61_0 = r19_23(p61_0, "^\001[^\002]*\002,\001[^\002]*\002$")
        or r19_23(p61_0, "^\001[^\002]*\002,%s*'[^']*'%s*$")
      if not r61_0 then
        r19_138(p61_0, p61_1)
      end
    end

    local r19_140 = r19_27
    r19_140("eval", 40, r19_138)
    r19_140 = r19_27
    r19_140("create_function", 10, r19_139)
    r19_140 = r19_27
    r19_140("assert", 20,
      function(p62_0, p62_1)
        local r62_0 = r19_23(p62_0, "^%$([%a_][%w_]*)$")
        if r19_70(p62_1) and (r62_0 and r19_109(r62_0, 0) == 2 or r19_18(p62_0, "^%$_%a+%b[]$")) then
          r19_135 = true
          r19_136 = true
          if not r19_137 and r19_110(p62_0, p62_1, true) then
            r19_137 = true
          end
        end
      end)
    local r19_141, r19_142 = false, false

    local function r19_143(p63_0, p63_1)
      r19_141 = true
      if not r19_142 and r19_110(p63_0, p63_1) then
        r19_142 = true
      end
    end

    local r19_144 = {
      "system", "exec", "shell_exec", "passthru", "popen", "proc_open", "pcntl_exec"
    }
    for r19_145 = 1, #r19_144 do
      local r19_146 = r19_27
      r19_146(r19_144[r19_145], 20, r19_143)
    end
    local r19_147 = {}
    local r19_148, r19_149 = false, false

    local function r19_150(p64_0)
      local r64_0 = 0
      for r64_1, r64_2 in r19_22(p19_0, p64_0) do
        r64_0 = r64_0 + 1
        if r64_0 > 30 then
          break
        end
        local r64_3 = not (r64_1 > 1) and "" or r19_19(p19_0, r64_1 - 1, r64_1 - 1)
        if not r19_18(r64_3, "[%w_%$>:\\]") then
          r19_148 = true
          local r64_4, r64_5 = r19_18(p19_0, "^[%a_]+", r64_1)
          local r64_6 = r19_147
          local r64_7 = #r19_147 + 1
          local r64_8 = {}
          local r64_9 = r19_84(r64_5 + 1)
          r64_8.expr = r64_9
          r64_8.pos = r64_1
          r64_9 = r19_63
          r64_9 = r64_9(r64_1)
          r64_8.scope = r64_9
          r64_6[r64_7] = r64_8
          if not r19_149 and r19_70(r64_1) and (r19_26[r64_2] or r19_109(r64_2, 0) == 2) then
            r19_149 = true
          end
        end
      end
    end

    local r19_151 = r19_18
    r19_151 = r19_151(p19_0, "include", 1, true)
    if r19_151 then
      r19_150("()include[_once]*%(?%$([%a_][%w_]*)")
      local r19_152 = r19_150
      r19_152("()include[_once]*%(?\001[^\002]*\002%.%$([%a_][%w_]*)")
    end
    r19_151 = r19_18
    r19_151 = r19_151(p19_0, "require", 1, true)
    if r19_151 then
      r19_150("()require[_once]*%(?%$([%a_][%w_]*)")
      local r19_153 = r19_150
      r19_153("()require[_once]*%(?\001[^\002]*\002%.%$([%a_][%w_]*)")
    end
    local r19_154 = {}
    local r19_155 = false

    local function r19_156(p65_0, p65_1, p65_2)
      local r65_0 = r19_111(p65_0)
      if not (r65_0[1] and r65_0[2]) then
        return
      end
      local r65_1 = r19_110(r65_0[2], p65_1)
      if r65_1 then
        r19_155 = true
      end
      local r65_2 = r65_1
      if r65_1 then
        local r65_3 = r19_35(r65_0[2])
        if r65_3 ~= r65_0[2] then
          r65_2 = r19_110(r65_3, p65_1)
        end
      end
      local r65_4 = r19_154
      local r65_5 = #r19_154 + 1
      local r65_6 = {}
      r65_6.expr = r65_0[1]
      r65_6.pos = p65_1
      local r65_7 = r19_63(p65_1)
      r65_6.scope = r65_7
      r65_6.hot = r65_1
      r65_6.code = r65_2
      r65_6.handle = p65_2
      r65_7 = not (p65_2 or r65_0[3] and r65_0[3] ~= "0" and r65_0[3] ~= "lock_ex")
      r65_6.replaces = r65_7
      r65_4[r65_5] = r65_6
    end

    local function r19_157(p66_0, p66_1)
      r19_156(p66_0, p66_1, true)
    end

    local function r19_158(p67_0, p67_1)
      r19_156(p67_0, p67_1, false)
    end

    local r19_159 = r19_27
    r19_159("fwrite", 20, r19_157)
    r19_159 = r19_27
    r19_159("fputs", 10, r19_157)
    r19_159 = r19_27
    r19_159("file_put_contents", 20, r19_158)
    local r19_160 = {}

    local function r19_161()
      local r68_0 = 0
      for r68_1, r68_2 in ipairs(r19_154) do
        if r68_2.handle then
          r68_2.key = r19_115(r68_2.expr, r68_2.pos, 0)
        else
          r68_2.key = r19_114(r68_2.expr, r68_2.pos, 0)
        end
      end
      for r68_3, r68_4 in ipairs(r19_147) do
        local r68_5 = r19_114(r68_4.expr, r68_4.pos, 0)
        if r68_5 and r68_4.scope ~= nil then
          for r68_6, r68_7 in ipairs(r19_154) do
            r68_0 = r68_0 + 1
            if r68_0 > 256 then
              r19_17["Analysis.Incomplete"] = true
              return
            end
            if r68_7.hot
              and r68_7.key == r68_5
              and r68_7.scope == r68_4.scope
              and r68_7.pos < r68_4.pos then
              local r68_8 = false
              r19_70(r68_4.pos)
              local r68_9, r68_10, r68_11 = ipairs(r19_154)
              local r68_12 = r68_8
              for r68_13, r68_14 in r68_9, r68_10, r68_11 do
                r68_0 = r68_0 + 1
                if r68_0 > 256 then
                  r19_17["Analysis.Incomplete"] = true
                  return
                end
                if r68_14.replaces
                  and not r68_14.hot
                  and r68_14.key == r68_5
                  and r68_14.scope == r68_4.scope
                  and r68_7.pos < r68_14.pos
                  and r68_14.pos < r68_4.pos
                  and r19_108(r68_14.pos, r68_4.pos, r19_68) then
                  r68_12 = true
                end
              end
              if not r68_12 then
                local r68_15 = r19_160
                local r68_16 = #r19_160 + 1
                local r68_17 = { key = r68_5, include = r68_4, code = r68_7.code }
                r68_15[r68_16] = r68_17
              end
            end
          end
        end
      end
    end

    if r19_155 and r19_148 then
      local r19_162 = r19_161
      r19_162()
    end
    local r19_163, r19_164 = false, false
    if next(r19_160) then
      r19_27("unlink", 20,
        function(p69_0, p69_1)
          local r69_0 = r19_111(p69_0)[1]
          local r69_1 = r69_0 and r19_114(r69_0, p69_1, 0)
          local r69_2 = r19_63(p69_1)
          for r69_3, r69_4 in ipairs(r19_160) do
            if r69_1
              and r69_1 == r69_4.key
              and r69_2 == r69_4.include.scope
              and r69_4.include.pos < p69_1 then
              r19_163 = true
              if r69_4.code then
                local r69_5 = r19_19(p19_0, r69_4.include.pos, p69_1)
                local r69_6, r69_7 = r19_21(r69_5, "{", "")
                local r69_8, r69_9 = r19_21(r69_5, "}", "")
                if r69_7 <= r69_9 then
                  r19_164 = true
                end
              end
            end
          end
        end)
    end
    local r19_165, r19_166, r19_167 = false, false, false
    r19_13, r19_14, r19_15, r19_16 = false, false, 1, 0
    while r19_16 < 60 do
      r19_16 = r19_16 + 1
      local r19_168, r19_169, r19_170 = r19_18(p19_0, "%$([%a_][%w_]*)%(", r19_15)
      if not r19_168 then
        break
      end
      r19_15 = r19_169 + 1
      local r19_171
      if r19_168 > 2 then
        r19_171 = r19_19(p19_0, r19_168 - 2, r19_168 - 1)
      elseif r19_168 > 1 then
        r19_171 = r19_19(p19_0, r19_168 - 1, r19_168 - 1)
      else
        r19_171 = ""
      end
      local r19_172 = r19_19
      r19_172 = r19_172(r19_171, -1)
      if r19_170 ~= "this"
        and r19_171 ~= "->"
        and r19_171 ~= "::"
        and r19_172 ~= "$"
        and r19_172 ~= "\\" then
        r19_13 = true
        if r19_81[r19_170] == "hidden" then
          r19_77 = true
        end
        local r19_173, r19_174 = r19_18(p19_0, "^%b()", r19_169)
        local r19_175 = nil
        if r19_173 then
          local r19_176 = r19_19
          r19_176 = r19_176(p19_0, r19_173 + 1, r19_174 - 1)
          r19_175 = r19_176
        else
          local r19_177 = r19_19
          r19_177 = r19_177(p19_0, r19_169 + 1, r19_169 + 240)
          r19_175 = r19_177
        end
        if #r19_175 > 1200 then
          r19_175 = r19_19(r19_175, 1, 1200)
        end
        if #r19_175 > 0 and r19_110(r19_175, r19_168) then
          r19_14 = true
          local r19_178 = r19_81[r19_170]
          if r19_178 then
            r19_165 = true
            if r19_178 == "hidden" then
              r19_166 = true
            end
          end
          local r19_179 = r19_109
          r19_179 = r19_179(r19_170, 0)
          if r19_179 == 2 then
            r19_167 = true
          end
        end
      end
    end
    local r19_180, r19_181 = 1, 0
    while r19_181 < 20 do
      r19_181 = r19_181 + 1
      local r19_182, r19_183 = r19_18(p19_0, "%$_%a+%b[]%(", r19_180)
      if not r19_182 then
        break
      end
      r19_180 = r19_183 + 1
      local r19_184 = r19_23
      r19_184 = r19_184(p19_0, "^%$(_%a+)", r19_182)
      if r19_26[r19_184] then
        r19_167 = true
      end
    end

    local function r19_185(p70_0, p70_1)
      local r70_0, r70_1 = r19_23(p70_0, "^([^,]*),(.*)$")
      if not r70_0 then
        return
      end
      local r70_2, r70_3 = r19_23(r70_0, "^\001(!?)([%w_]+)\002$")
      local r70_4 = r19_23(r70_0, "^%$([%a_][%w_]*)$")
      if r70_2 == "!" and r70_3 and r19_24[r19_20(r70_3)] or r70_4 and r19_81[r70_4] == "hidden" then
        r19_77 = true
      end
      if not r19_110(r70_1, p70_1) then
        return
      end
      if r70_3 and r19_24[r19_20(r70_3)] then
        r19_165 = true
        if r70_2 == "!" then
          r19_166 = true
        end
        return
      end
      if r70_4 then
        local r70_5 = r19_81[r70_4]
        if r70_5 then
          r19_165 = true
          if r70_5 == "hidden" then
            r19_166 = true
          end
        end
        if r19_109(r70_4, 0) == 2 then
          r19_167 = true
        end
      elseif r19_33(r70_0) then
        r19_167 = true
      end
    end

    local r19_186 = r19_27
    r19_186("call_user_func", 20, r19_185)
    r19_186 = r19_27
    r19_186("call_user_func_array", 20, r19_185)
    r19_186 = r19_27
    r19_186("array_map", 20, r19_185)
    if r19_90 then
      r19_17["Src.ServerAlias"] = true
    end
    if r19_135 then
      r19_17["Sink.Code"] = true
    end
    if r19_141 then
      r19_17["Sink.Cmd"] = true
    end
    if r19_148 then
      r19_17["Sink.DynInclude"] = true
    end
    if r19_136 then
      r19_17["Flow.SrcToCode"] = true
    end
    if r19_137 then
      r19_17["Flow.HeaderToCode"] = true
    end
    if r19_142 then
      r19_17["Flow.SrcToCmd"] = true
    end
    if r19_149 then
      r19_17["Flow.SrcToInclude"] = true
    end
    if r19_155 then
      r19_17["Flow.SrcToFile"] = true
    end
    if r19_163 then
      r19_17["Flow.StageIncludeUnlink"] = true
      r19_17["Flow.SrcStagedInclude"] = true
    end
    if r19_164 then
      r19_17["Flow.SrcStagedCode"] = true
    end
    if r19_77 then
      r19_17["Indirect.HiddenSinkCalled"] = true
    end
    if r19_13 then
      r19_17["Indirect.VarCall"] = true
    end
    if r19_14 then
      r19_17["Flow.SrcToVarCall"] = true
    end
    if r19_165 then
      r19_17["Flow.SrcToVarSink"] = true
    end
    if r19_166 then
      r19_17["Flow.SrcToHiddenSink"] = true
    end
    if r19_167 then
      r19_17["Flow.SrcCallee"] = true
    end
    return r19_17
  end
  return r19_17
end

function WsPhpExtract(p71_0, p71_1)
  if type(p71_0) == "string" then
    local r71_0, r71_1 = nil, nil
    local r71_2, r71_3 = string.gsub(p71_0, "[\"'/#?<]", "")
    if r71_3 <= 400 then
      r71_0, r71_1 = WsPhpSkeleton(p71_0, p71_1), false
    else
      r71_0, r71_1 = WsPhpSkeletonFast(p71_0, p71_1)
    end
    if #r71_0 < 6 then
      return {}
    end
    return WsPhpAnalyze(r71_0, r71_1)
  end
  return {}
end
