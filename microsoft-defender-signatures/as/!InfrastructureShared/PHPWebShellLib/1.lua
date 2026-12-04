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
    if p11_1 and r9_0(p11_0, "$", 1, true) then
      local r11_7 = 0
      for r11_8 in string.gmatch(p11_0, "%$([%a_][%w_]*)") do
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
          r9_23(WsPhpUnescapeDq(r9_19), true, r9_22)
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
            r9_10(r9_32, r9_28 ~= "'")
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
    r15_5 = r15_0
    r15_5 = r15_5(r15_3, "\\[xX]%x%x")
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
    if r15_5(r15_3, "\\[0-7][0-7][0-7]") then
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
  local r15_6 = r15_2
  r15_6 = r15_6(r15_3, "'([^'\n\001\002]*)'", "\001%1\002")
  r15_6 = r15_2(r15_6, "\001[^\002]*[^%w_:/%.%*%-%+=\003\002][^\002]*\002", "\001\007\002")
  r15_3 = r15_6
  r15_6 = r15_0
  r15_6 = r15_6(r15_3, "?>", 1, true)
  if r15_6 then
    local r15_7 = r15_2(r15_3, "%?>.-<%?", "\006")
    r15_7 = r15_2(r15_7, "\006[pP][hH][pP]", ";")
    r15_3 = r15_7
    r15_7 = r15_2
    r15_7 = r15_7(r15_3, "\006=", ";echo ")
    r15_3 = r15_7
    r15_7 = r15_2
    local r15_8 = r15_3
    r15_7 = r15_7(r15_8, "\006", ";")
    r15_3 = r15_7
    r15_7 = r15_0
    r15_8 = r15_3
    r15_7 = r15_7(r15_8, "?>", 1, true)
    if r15_7 then
      local r15_9 = r15_1
      r15_9 = r15_9(r15_3, 1, r15_7 - 1)
      r15_3 = r15_9 .. ";"
    end
  end
  local r15_10 = r15_2(r15_3, "<%?[pP][hH][pP]", " ")
  r15_10 = r15_2(r15_10, "<%?=", " echo ")
  r15_3 = r15_10
  r15_10 = r15_2
  r15_10 = r15_10(r15_3, "<%?", " ")
  r15_3 = r15_10
  r15_10 = r15_0
  local r15_11 = r15_3
  r15_10 = r15_10(r15_11, "/*", 1, true)
  if r15_10 then
    r15_3 = r15_2(r15_2(r15_3, "([%s;{}%(%),])/%*.-%*/", "%1 "), "(%w)/%*[^/\n\001\002]-%*/", "%1 ")
  end
  r15_10 = r15_0
  r15_11 = r15_3
  r15_10 = r15_10(r15_11, "//", 1, true)
  if r15_10 then
    r15_3 = r15_2(r15_3, [[([;{}%s%)])//[^
]*]], "%1")
  end
  r15_10 = r15_0
  r15_10 = r15_10(r15_3, "#", 1, true)
  if r15_10 then
    r15_3 = r15_2(r15_3, [[([;{}%s%)])#[^%[
][^
]*]], "%1")
  end
  local r15_12 = false
  r15_11 = r15_0
  if r15_11(r15_3, "64_", 1, true) then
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
            r15_12 = true
            return "\001!" .. r18_1 .. "\002"
          end
          return nil
        end
        return nil
      end,
      32)
  end
  r15_11 = r15_0
  r15_11 = r15_11(r15_3, "\001", 1, true)
  if r15_11 then
    local r15_13, r15_14 = string.lower, r15_1
    r15_13 = r15_13(r15_14(r15_3, 1, r15_11 - 1))
    r15_14 = r15_1
    r15_14 = r15_14(r15_3, r15_11)
    r15_3 = r15_13 .. r15_14
    r15_13 = r15_2(r15_3, "\002[^\001]*\001", string.lower)
    r15_3 = r15_13
    r15_13 = r15_2(r15_3, "\002[^\001]*$", string.lower)
    r15_3 = r15_13
  else
    r15_3 = string.lower(r15_3)
  end
  local r15_15 = r15_2(r15_2(r15_3, "%s+", " "), " ?([^%w_ ]) ?", "%1")
  return r15_15, r15_12
end

function WsPhpAnalyze(p19_0, p19_1)
  local r19_0, r19_1, r19_2, r19_3, r19_4, r19_5, r19_6, r19_7, r19_8, r19_9, r19_10, r19_11, r19_12
  local r19_13 = {}
  if type(p19_0) == "string" then
    local r19_14 = string.find
    local r19_15 = string.sub
    local r19_16 = string.lower
    local r19_17 = string.gsub
    local r19_18 = string.gmatch
    local r19_19 = string.match
    local r19_20 = {
      system = true, exec = true, shell_exec = true, passthru = true, popen = true, proc_open = true,
      pcntl_exec = true, assert = true, create_function = true, call_user_func = true,
      call_user_func_array = true
    }
    local r19_21 = {
      _get = true, _post = true, _request = true, _cookie = true, _files = true, _server = true,
      _env = true, _session = true, globals = true, this = true
    }
    local r19_22 = { _get = true, _post = true, _request = true, _cookie = true, _files = true }

    local function r19_23(p20_0, p20_1, p20_2)
      local r20_0 = p20_0 .. "("
      local r20_1, r20_2, r20_3 = 1, 0, 0
      while r20_2 < p20_1 and r20_3 < p20_1 * 4 + 12 do
        local r20_4, r20_5 = r19_14(p19_0, r20_0, r20_1, true)
        if not r20_4 then
          return
        end
        r20_1 = r20_5 + 1
        r20_3 = r20_3 + 1
        local r20_6 = true
        if r20_4 > 1 then
          local r20_7 = r19_15(p19_0, r20_4 - 1, r20_4 - 1)
          if r19_14(r20_7, "[%w_%$]") then
            r20_6 = false
          elseif r20_7 == ">" or r20_7 == ":" then
            local r20_8 = r19_15
            local r20_9 = p19_0
            local r20_10 = r20_4 > 2 and r20_4 - 2 or 1
            r20_8 = r20_8(r20_9, r20_10, r20_4 - 1)
            if r20_8 == "->" or r20_8 == "::" then
              r20_6 = false
            end
          elseif r20_7 == "\\" then
            if r20_4 > 2 and r19_14(r19_15(p19_0, r20_4 - 2, r20_4 - 2), "[%w_]") then
              r20_6 = false
            end
          elseif r20_7 == " " or r20_7 == "&" then
            local r20_11 = r19_15
            local r20_12 = p19_0
            local r20_13 = r20_4 > 10 and r20_4 - 10 or 1
            r20_11 = r20_11(r20_12, r20_13, r20_4 - 1)
            if r19_14(r20_11, "function[ &]$") or r19_14(r20_11, "new $") then
              r20_6 = false
            end
          end
        end
        if r20_6 then
          r20_2 = r20_2 + 1
          local r20_14, r20_15 = r19_14(p19_0, "^%b()", r20_5)
          local r20_16 = nil
          if r20_14 then
            r20_16 = r19_15(p19_0, r20_14 + 1, r20_15 - 1)
          else
            r20_16 = r19_15(p19_0, r20_5 + 1, r20_5 + 240)
          end
          if #r20_16 > 1200 then
            r20_16 = r19_15(r20_16, 1, 1200)
          end
          p20_2(r20_16)
        end
      end
    end

    local function r19_24(p21_0)
      local r21_0 = false
      r19_23(p21_0, 1,
        function()
          r21_0 = true
        end)
      return r21_0
    end

    local function r19_25(p23_0, p23_1)
      return r19_14(p23_0, "^" .. p23_1) ~= nil
        or r19_14(p23_0, "[^$:]" .. p23_1) ~= nil
        or r19_14(p23_0, "^:" .. p23_1) ~= nil
        or r19_14(p23_0, "[^:]:" .. p23_1) ~= nil
    end

    local function r19_26(p24_0)
      return r19_25(p24_0, "%$_post%f[^%w_]")
        or r19_25(p24_0, "%$_get%f[^%w_]")
        or r19_25(p24_0, "%$_request%f[^%w_]")
        or r19_25(p24_0, "%$_cookie%f[^%w_]")
        or r19_25(p24_0, "%$_files%f[^%w_]")
    end

    local r19_27 = "[pP][hH][pP]://[iI][nN][pP][uU][tT]"

    local function r19_28(p25_0)
      if r19_14(p25_0, "$_", 1, true) then
        if r19_26(p25_0) then
          return true
        end
        if r19_14(p25_0, r19_27) then
          return true
        end
        if not r19_14(p25_0, "getallheaders(", 1, true)
          and not r19_14(p25_0, "apache_request_headers(", 1, true) then
          if r19_25(p25_0, "%$_server%[%$") then
            return true
          end
          if r19_25(p25_0, "%$_server%[\001!?[hH][tT][tT][pP]_") then
            return true
          end
          if r19_25(p25_0, "%$_server%f[^%w_][^%[]") or r19_25(p25_0, "%$_server$") then
            return true
          end
          return false
        end
        return true
      end
      if r19_14(p25_0, r19_27) then
        return true
      end
      if r19_14(p25_0, "headers(", 1, true)
        and (r19_14(p25_0, "getallheaders(", 1, true)
          or r19_14(p25_0, "apache_request_headers(", 1, true)) then
        return true
      end
      return false
    end

    local function r19_29(p26_0)
      if r19_14(p26_0, "(", 1, true) then
        if r19_14(p26_0, "escapeshell", 1, true) then
          p26_0 = r19_17(r19_17(p26_0, "escapeshellarg%b()", ""), "escapeshellcmd%b()", "")
        end
        if r19_14(p26_0, "isset(", 1, true) then
          p26_0 = r19_17(p26_0, "isset%b()", "")
        end
        if r19_14(p26_0, "empty(", 1, true) then
          p26_0 = r19_17(p26_0, "empty%b()", "")
        end
        if r19_14(p26_0, "count(", 1, true) then
          p26_0 = r19_17(p26_0, "count%b()", "")
        end
        if r19_14(p26_0, "strlen(", 1, true) then
          p26_0 = r19_17(p26_0, "strlen%b()", "")
        end
        if r19_14(p26_0, "md5(", 1, true) then
          p26_0 = r19_17(p26_0, "md5%b()", "")
        end
        if r19_14(p26_0, "sha1(", 1, true) then
          p26_0 = r19_17(p26_0, "sha1%b()", "")
        end
        return p26_0
      end
      return p26_0
    end

    local function r19_30(p27_0)
      if r19_14(p27_0, "val(", 1, true) then
        p27_0 = r19_17(r19_17(p27_0, "intval%b()", ""), "floatval%b()", "")
      end
      if r19_14(p27_0, "absint(", 1, true) then
        p27_0 = r19_17(p27_0, "absint%b()", "")
      end
      if r19_14(p27_0, "(int)", 1, true) then
        p27_0 = r19_17(r19_17(p27_0, "%(int%)%$[%w_]+%b[]", ""), "%(int%)%$[%w_]+", "")
      end
      if r19_14(p27_0, "(float)", 1, true) then
        p27_0 = r19_17(r19_17(p27_0, "%(float%)%$[%w_]+%b[]", ""), "%(float%)%$[%w_]+", "")
      end
      return p27_0
    end

    local r19_31 = {
      "base64_decode", "gzinflate", "gzuncompress", "gzdecode", "str_rot13", "hex2bin",
      "convert_uudecode", "strrev"
    }
    for r19_32 = 1, #r19_31 do
      if r19_24(r19_31[r19_32]) then
        r19_13["Xform.Decode"] = true
        break
      end
    end
    if p19_1
      or r19_14(p19_0, "pack(\001H*\002", 1, true)
      or r19_14(p19_0, "pack(\001h*\002", 1, true) then
      r19_13["Xform.Decode"] = true
    end
    if r19_24("chr") and r19_24("ord") and r19_14(p19_0, "^", 1, true) then
      r19_13["Xform.CharLoop"] = true
    end
    local r19_33 = false
    if p19_1 then
      r19_33 = true
    end

    local function r19_34(p28_0)
      if r19_14(p28_0, "\007", 1, true) then
        return nil
      end
      if r19_15(p28_0, 1, 1) == "!" then
        return r19_15(p28_0, 2)
      end
      return p28_0
    end

    local function r19_35(p29_0)
      if #p29_0 <= 64 and not r19_14(p29_0, "[^%w_:/%.%*%-]") then
        return "\001!" .. p29_0 .. "\002"
      end
      return "\001\007\002"
    end

    local function r19_36(p30_0)
      if r19_14(p30_0, "\002.\001", 1, true) then
        p30_0 = r19_17(p30_0, "\002%.\001!?", "\003")
      end
      if r19_14(p30_0, "\003", 1, true) then
        p30_0 = r19_17(r19_17(p30_0, "\001!?([^\002]*\003[^\002]*)\002", "\001!%1\002"), "\003", "")
      end
      return p30_0
    end

    local function r19_37(p31_0)
      local r31_0, r31_1 = 0, 0
      if r19_14(p31_0, "pack(", 1, true) then
        local r31_2, r31_3 = r19_17(p31_0, "pack%(\001!?([hH])%*\002,\001([^\002]*)\002%)",
          function(p32_0, p32_1)
            local r32_0 = r19_34(p32_1)
            local r32_1 = r32_0 and r0_0(p32_0, r32_0)
            if r32_1 then
              r19_33 = true
              return r19_35(r32_1)
            end
            return nil
          end,
          32)
        r31_1 = r31_3
        p31_0 = r31_2
        r31_0 = r31_0 + r31_1
      end
      if r19_14(p31_0, "hex2bin(", 1, true) then
        local r31_4, r31_5 = r19_17(p31_0, "hex2bin%(\001([^\002]*)\002%)",
          function(p33_0)
            local r33_0 = r19_34(p33_0)
            local r33_1 = r33_0 and WsPhpUnhex(r33_0)
            if r33_1 then
              r19_33 = true
              return r19_35(r33_1)
            end
            return nil
          end,
          32)
        r31_1 = r31_5
        p31_0 = r31_4
        r31_0 = r31_0 + r31_1
      end
      if r19_14(p31_0, "base64_decode(", 1, true) then
        local r31_6, r31_7 = r19_17(p31_0, "base64_decode%(\001([^\002]*)\002%)",
          function(p34_0)
            local r34_0 = r19_34(p34_0)
            if r34_0 and not (#r34_0 < 4) and not (#r34_0 > 4096) then
              local r34_1, r34_2 = pcall(MpCommon.Base64Decode, r34_0)
              if r34_1 and type(r34_2) == "string" and #r34_2 ~= 0 then
                r19_33 = true
                return r19_35(r34_2)
              end
              return nil
            end
            return nil
          end,
          32)
        r31_1 = r31_7
        p31_0 = r31_6
        r31_0 = r31_0 + r31_1
      end
      if r19_14(p31_0, "strrev(", 1, true) then
        local r31_8, r31_9 = r19_17(p31_0, "strrev%(\001([^\002]*)\002%)",
          function(p35_0)
            local r35_0 = r19_34(p35_0)
            if r35_0 and #r35_0 ~= 0 and not (#r35_0 > 4096) then
              r19_33 = true
              return r19_35(string.reverse(r35_0))
            end
            return nil
          end,
          32)
        r31_1 = r31_9
        p31_0 = r31_8
        r31_0 = r31_0 + r31_1
      end
      if r19_14(p31_0, "str_rot13(", 1, true) then
        local r31_10, r31_11 = r19_17(p31_0, "str_rot13%(\001([^\002]*)\002%)",
          function(p36_0)
            local r36_0 = r19_34(p36_0)
            if r36_0 and #r36_0 ~= 0 and not (#r36_0 > 4096) then
              r19_33 = true
              return r19_35(WsPhpRot13(r36_0))
            end
            return nil
          end,
          32)
        r31_1 = r31_11
        p31_0 = r31_10
        r31_0 = r31_0 + r31_1
      end
      return p31_0, r31_0
    end

    local r19_38 = r19_14
    r19_38 = r19_38(p19_0, "chr(", 1, true)
    if r19_38 then
      local r19_39 = r19_17(p19_0, "chr%((%d+)%)",
        function(p37_0)
          local r37_0 = tonumber(p37_0)
          if r37_0 and not (r37_0 > 255) then
            return r19_35(string.char(r37_0))
          end
          return nil
        end,
        128)
      p19_0 = r19_39
    end
    local r19_40 = r19_36(p19_0)
    p19_0 = r19_40
    r19_40 = 1
    for r19_41 = r19_40, 2 do
      local r19_42 = 0
      local r19_43, r19_44 = r19_37(p19_0)
      p19_0 = r19_43
      if r19_44 == 0 then
        break
      end
      local r19_45 = r19_36(p19_0)
      p19_0 = r19_45
    end
    if r19_33 then
      r19_13["Xform.LitDecode"] = true
    end
    local r19_46 = #p19_0
    local r19_47 = {}
    local r19_48, r19_49 = 0, 0
    local r19_50, r19_51, r19_52 = r19_18(p19_0, "\001!([acepsACEPS][%w_]+)\002")
    for r19_53 in r19_50, r19_51, r19_52 do
      r19_49 = r19_49 + 1
      if r19_49 > 60 then
        break
      end
      local r19_54 = r19_16
      r19_54 = r19_54(r19_53)
      if r19_20[r19_54] and not r19_47[r19_54] then
        r19_47[r19_54] = true
        r19_48 = r19_48 + 1
      end
    end
    if r19_48 >= 1 then
      r19_13["Indirect.HiddenSink"] = true
    end
    if r19_48 >= 3 then
      r19_13["Indirect.HiddenSinkMulti"] = true
    end
    r19_50 = {}
    local r19_55 = 0
    local r19_56
    r19_51, r19_52, r19_56 = r19_18(p19_0, "%$([%a_][%w_]*)=\001(!?)([acepsACEPS][%w_]+)\002")
    for r19_57, r19_58, r19_59 in r19_51, r19_52, r19_56 do
      r19_55 = r19_55 + 1
      if r19_55 > 200 then
        break
      end
      local r19_60 = r19_16
      r19_60 = r19_60(r19_59)
      r19_60 = r19_20[r19_60]
      if r19_60 then
        if r19_58 == "!" then
          r19_50[r19_57] = "hidden"
        else
          r19_50[r19_57] = "plain"
        end
      end
    end
    local r19_61 = false
    r19_52 = r19_14(p19_0, "=$_server;", 1, true)
    if r19_52 then
      r19_61 = true
    end

    function r19_52(p38_0)
      local r38_0 = r19_14(p19_0, ";", p38_0, true) or r19_46 + 1
      if r38_0 - p38_0 > 1500 then
        r38_0 = p38_0 + 1500
      end
      return r19_15(p19_0, p38_0, r38_0 - 1)
    end

    r19_56 = {}
    local r19_62 = r19_14
    r19_62 = r19_62(p19_0, "foreach(", 1, true)
    if r19_62 then
      local r19_63 = 0
      r19_0, r19_1, r19_2 = r19_18(p19_0, "foreach%(([^;{]-) ?as ?&?(%$[^%)]*)%)")
      for r19_64, r19_65 in r19_0, r19_1, r19_2 do
        r19_63 = r19_63 + 1
        if r19_63 > 40 then
          break
        end
        r19_3, r19_4, r19_5 = r19_18(r19_65, "%$([%a_][%w_]*)")
        for r19_66 in r19_3, r19_4, r19_5 do
          if not r19_56[r19_66] then
            r19_56[r19_66] = r19_64
          end
        end
      end
    end
    local r19_67 = {}
    local r19_68 = 0
    local r19_69 = nil

    local function r19_70(p39_0, p39_1)
      local r39_0 = r19_67[p39_0]
      if r39_0 == nil then
        if not r19_21[p39_0] and not (p39_1 > 5) and not (r19_68 >= 60) then
          r19_68 = r19_68 + 1
          r19_67[p39_0] = 0
          local r39_1 = 0
          local r39_2 = "$" .. p39_0 .. "="
          local r39_3, r39_4 = 1, 0
          while r39_4 < 6 and r39_1 < 2 do
            local r39_5, r39_6 = r19_14(p19_0, r39_2, r39_3, true)
            if not r39_5 then
              break
            end
            r39_3 = r39_6 + 1
            r39_4 = r39_4 + 1
            local r39_7 = r19_15(p19_0, r39_6 + 1, r39_6 + 1)
            if r39_7 ~= "=" and r39_7 ~= ">" then
              local r39_8 = r19_69(r19_52(r39_6 + 1), p39_1 + 1)
              if r39_1 < r39_8 then
                r39_1 = r39_8
              end
            end
          end
          r39_2 = "$" .. p39_0 .. ".="
          r39_3, r39_4 = 1, 0
          while r39_4 < 4 and r39_1 < 2 do
            local r39_9, r39_10 = r19_14(p19_0, r39_2, r39_3, true)
            if not r39_9 then
              break
            end
            r39_3 = r39_10 + 1
            r39_4 = r39_4 + 1
            local r39_11 = r19_69(r19_52(r39_10 + 1), p39_1 + 1)
            if r39_1 < r39_11 then
              r39_1 = r39_11
            end
          end
          r39_2 = "$" .. p39_0 .. "["
          r39_3, r39_4 = 1, 0
          while r39_4 < 8 and r39_1 < 2 do
            local r39_12, r39_13 = r19_14(p19_0, r39_2, r39_3, true)
            if not r39_12 then
              break
            end
            r39_3 = r39_13 + 1
            r39_4 = r39_4 + 1
            local r39_14 = r39_13
            local r39_15, r39_16 = true, 0
            while r19_15(p19_0, r39_14, r39_14) == "[" do
              local r39_17, r39_18 = r19_14(p19_0, "^%b[]", r39_14)
              r39_16 = r39_16 + 1
              if not r39_18 or r39_16 > 6 then
                r39_15 = false
                break
              end
              r39_14 = r39_18 + 1
            end
            if r39_15 and r19_15(p19_0, r39_14, r39_14) == "=" then
              local r39_19 = r19_15(p19_0, r39_14 + 1, r39_14 + 1)
              if r39_19 ~= "=" and r39_19 ~= ">" then
                local r39_20 = r19_69(r19_52(r39_14 + 1), p39_1 + 1)
                if r39_1 < r39_20 then
                  r39_1 = r39_20
                end
              end
            end
          end
          local r39_21 = r19_56[p39_0]
          if r39_21 and r39_1 < 2 and r39_1 < r19_69(r39_21, p39_1 + 1) then
            r39_1 = r19_69(r39_21, p39_1 + 1)
          end
          r19_67[p39_0] = r39_1
          return r39_1
        end
        return 0
      end
      return r39_0
    end

    function r19_69(p40_0, p40_1)
      if p40_0 == "$_server" then
        r19_61 = true
      end
      local r40_0 = r19_29(p40_0)
      local r40_1 = r19_30(r40_0)
      if r19_28(r40_1) then
        return 2
      end
      do
        local r40_2, r40_3 = 0, 0
        local r40_4 = r19_14(r40_1, "$", 1, true)
        local r40_5
        if r40_4 then
          local r40_6, r40_7, r40_8 = r19_18(r40_1, "%$([%a_][%w_]*)")
          r40_5 = r40_2
          for r40_9 in r40_6, r40_7, r40_8 do
            r40_3 = r40_3 + 1
            if r40_3 > 8 then
              r40_5 = r40_2
              break
            end
            local r40_10 = r19_70(r40_9, p40_1)
            if r40_10 == 2 then
              return 2
            end
            if r40_2 < r40_10 then
              r40_2 = r40_10
            end
          end
        else
          r40_5 = r40_2
        end
        local r40_11 = r40_5 == 1
        local r40_12
        if r40_11 or r40_1 == r40_0 then
          r40_12 = r40_11
        elseif r19_28(r40_0) then
          r40_12 = true
        else
          local r40_13 = 0
          local r40_14, r40_15, r40_16 = r19_18(r40_0, "%$([%a_][%w_]*)")
          r40_12 = r40_11
          for r40_17 in r40_14, r40_15, r40_16 do
            r40_13 = r40_13 + 1
            if r40_13 > 8 then
              break
            end
            if r19_70(r40_17, p40_1) >= 1 then
              r40_12 = true
              break
            end
          end
        end
        if r40_12 then
          local r40_18 = r19_14(p40_0, "chr(", 1, true)
          if r40_18 then
            return 2
          end
          return 1
        end
        return 0
      end
    end

    local function r19_71(p41_0)
      return r19_69(p41_0, 0) == 2
    end

    local r19_72 = r19_26
    r19_72 = r19_72(p19_0)
    if r19_72
      or r19_14(p19_0, r19_27)
      or r19_24("getallheaders")
      or r19_24("apache_request_headers") then
      r19_13["Src.Request"] = true
    end
    r19_72 = r19_25
    if r19_72(p19_0, "%$_server%[%$") then
      r19_13["Src.ServerDynKey"] = true
    end
    if r19_14(p19_0, "\001!?[hH][tT][tT][pP]_") then
      local r19_73 = {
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
      local r19_74 = {
        "http_x_forwarded", "http_sec_", "http_cf_", "http_if_", "http_accept", "http_x_wp_",
        "http_x_wc_", "http_x_hub_", "http_x_github_", "http_stripe_"
      }
      local r19_75 = 0
      r19_6, r19_7, r19_8 = r19_18(p19_0, "\001!?([hH][tT][tT][pP]_[%w_]+)\002")
      for r19_76 in r19_6, r19_7, r19_8 do
        r19_75 = r19_75 + 1
        if r19_75 > 60 then
          break
        end
        local r19_77 = r19_16
        r19_77 = r19_77(r19_76)
        local r19_78 = r19_73[r19_77]
        local r19_79
        if r19_78 then
          r19_79 = r19_78
        else
          local r19_80 = #r19_74
          r19_79 = r19_78
          for r19_81 = 1, r19_80 do
            local r19_82, r19_83 = r19_74[r19_81], r19_15
            r19_83 = r19_83(r19_77, 1, #r19_82)
            if r19_83 == r19_82 then
              r19_79 = true
              break
            end
          end
        end
        if not r19_79 then
          r19_13["Gate.CustomHeader"] = true
          break
        end
      end
    end
    local r19_84, r19_85 = r19_14(p19_0, "function_exists($", 1, true)
    if r19_85 and r19_14(p19_0, "function_exists($", r19_85 + 1, true) then
      r19_13["Indirect.FuncProbe"] = true
    end
    local r19_86, r19_87 = false, false

    local function r19_88(p42_0)
      r19_86 = true
      if not r19_87 and r19_71(p42_0) then
        r19_87 = true
      end
    end

    local function r19_89(p43_0)
      r19_86 = true
      if r19_87 then
        return
      end
      local r43_0 = r19_19(p43_0, "^\001[^\002]*\002,\001[^\002]*\002$")
        or r19_19(p43_0, "^\001[^\002]*\002,%s*'[^']*'%s*$")
      if not r43_0 and r19_71(p43_0) then
        r19_87 = true
      end
    end

    local r19_90 = r19_23
    r19_90("eval", 40, r19_88)
    r19_90 = r19_23
    r19_90("create_function", 10, r19_89)
    r19_90 = r19_23
    r19_90("assert", 20,
      function(p44_0)
        local r44_0 = r19_19(p44_0, "^%$([%a_][%w_]*)$")
        if r44_0 and r19_70(r44_0, 0) == 2 or r19_14(p44_0, "^%$_%a+%b[]$") then
          r19_86 = true
          r19_87 = true
        end
      end)
    local r19_91, r19_92 = false, false

    local function r19_93(p45_0)
      r19_91 = true
      if not r19_92 and r19_71(p45_0) then
        r19_92 = true
      end
    end

    local r19_94 = {
      "system", "exec", "shell_exec", "passthru", "popen", "proc_open", "pcntl_exec"
    }
    for r19_95 = 1, #r19_94 do
      local r19_96 = r19_23
      r19_96(r19_94[r19_95], 20, r19_93)
    end
    local r19_97 = {}
    local r19_98, r19_99 = false, false

    local function r19_100(p46_0)
      local r46_0 = 0
      for r46_1, r46_2 in r19_18(p19_0, p46_0) do
        r46_0 = r46_0 + 1
        if r46_0 > 30 then
          break
        end
        local r46_3 = not (r46_1 > 1) and "" or r19_15(p19_0, r46_1 - 1, r46_1 - 1)
        if not r19_14(r46_3, "[%w_%$>:\\]") then
          r19_98 = true
          r19_97[r46_2] = true
          if not r19_99 and (r19_22[r46_2] or r19_70(r46_2, 0) == 2) then
            r19_99 = true
          end
        end
      end
    end

    local r19_101 = r19_14
    r19_101 = r19_101(p19_0, "include", 1, true)
    if r19_101 then
      r19_100("()include[_once]*%(?%$([%a_][%w_]*)")
      local r19_102 = r19_100
      r19_102("()include[_once]*%(?\001[^\002]*\002%.%$([%a_][%w_]*)")
    end
    r19_101 = r19_14
    r19_101 = r19_101(p19_0, "require", 1, true)
    if r19_101 then
      r19_100("()require[_once]*%(?%$([%a_][%w_]*)")
      local r19_103 = r19_100
      r19_103("()require[_once]*%(?\001[^\002]*\002%.%$([%a_][%w_]*)")
    end
    local r19_104, r19_105 = false, false

    local function r19_106(p47_0)
      r19_104 = true
      if not r19_105 and r19_71(p47_0) then
        r19_105 = true
      end
    end

    local r19_107 = r19_23
    r19_107("fwrite", 20, r19_106)
    r19_107 = r19_23
    r19_107("fputs", 10, r19_106)
    r19_107 = r19_23
    r19_107("file_put_contents", 20, r19_106)
    local r19_108 = false
    if r19_98 then
      local r19_109 = r19_23
      r19_109("unlink", 20,
        function(p48_0)
          for r48_0 in r19_18(p48_0, "%$([%a_][%w_]*)") do
            if r19_97[r48_0] then
              r19_108 = true
            end
          end
        end)
    end
    local r19_110, r19_111, r19_112 = false, false, false
    r19_9, r19_10, r19_11, r19_12 = false, false, 1, 0
    while r19_12 < 60 do
      r19_12 = r19_12 + 1
      local r19_113, r19_114, r19_115 = r19_14(p19_0, "%$([%a_][%w_]*)%(", r19_11)
      if not r19_113 then
        break
      end
      r19_11 = r19_114 + 1
      local r19_116
      if r19_113 > 2 then
        r19_116 = r19_15(p19_0, r19_113 - 2, r19_113 - 1)
      elseif r19_113 > 1 then
        r19_116 = r19_15(p19_0, r19_113 - 1, r19_113 - 1)
      else
        r19_116 = ""
      end
      local r19_117 = r19_15
      r19_117 = r19_117(r19_116, -1)
      if r19_115 ~= "this"
        and r19_116 ~= "->"
        and r19_116 ~= "::"
        and r19_117 ~= "$"
        and r19_117 ~= "\\" then
        r19_9 = true
        local r19_118, r19_119 = r19_14(p19_0, "^%b()", r19_114)
        local r19_120 = nil
        if r19_118 then
          local r19_121 = r19_15
          r19_121 = r19_121(p19_0, r19_118 + 1, r19_119 - 1)
          r19_120 = r19_121
        else
          local r19_122 = r19_15
          r19_122 = r19_122(p19_0, r19_114 + 1, r19_114 + 240)
          r19_120 = r19_122
        end
        if #r19_120 > 1200 then
          r19_120 = r19_15(r19_120, 1, 1200)
        end
        if #r19_120 > 0 and r19_71(r19_120) then
          r19_10 = true
          local r19_123 = r19_50[r19_115]
          if r19_123 then
            r19_110 = true
            if r19_123 == "hidden" then
              r19_111 = true
            end
          end
          local r19_124 = r19_70
          r19_124 = r19_124(r19_115, 0)
          if r19_124 == 2 then
            r19_112 = true
          end
        end
      end
    end
    local r19_125, r19_126 = 1, 0
    while r19_126 < 20 do
      r19_126 = r19_126 + 1
      local r19_127, r19_128 = r19_14(p19_0, "%$_%a+%b[]%(", r19_125)
      if not r19_127 then
        break
      end
      r19_125 = r19_128 + 1
      local r19_129 = r19_19
      r19_129 = r19_129(p19_0, "^%$(_%a+)", r19_127)
      if r19_22[r19_129] then
        r19_112 = true
      end
    end

    local function r19_130(p49_0)
      local r49_0, r49_1 = r19_19(p49_0, "^([^,]*),(.*)$")
      if not (r49_0 and r19_71(r49_1)) then
        return
      end
      local r49_2, r49_3 = r19_19(r49_0, "^\001(!?)([%w_]+)\002$")
      if r49_3 and r19_20[r19_16(r49_3)] then
        r19_110 = true
        if r49_2 == "!" then
          r19_111 = true
        end
        return
      end
      local r49_4 = r19_19(r49_0, "^%$([%a_][%w_]*)$")
      if r49_4 then
        local r49_5 = r19_50[r49_4]
        if r49_5 then
          r19_110 = true
          if r49_5 == "hidden" then
            r19_111 = true
          end
        end
        if r19_70(r49_4, 0) == 2 then
          r19_112 = true
        end
      elseif r19_28(r49_0) then
        r19_112 = true
      end
    end

    local r19_131 = r19_23
    r19_131("call_user_func", 20, r19_130)
    r19_131 = r19_23
    r19_131("call_user_func_array", 20, r19_130)
    r19_131 = r19_23
    r19_131("array_map", 20, r19_130)
    if r19_61 then
      r19_13["Src.ServerAlias"] = true
    end
    if r19_86 then
      r19_13["Sink.Code"] = true
    end
    if r19_91 then
      r19_13["Sink.Cmd"] = true
    end
    if r19_98 then
      r19_13["Sink.DynInclude"] = true
    end
    if r19_87 then
      r19_13["Flow.SrcToCode"] = true
    end
    if r19_92 then
      r19_13["Flow.SrcToCmd"] = true
    end
    if r19_99 then
      r19_13["Flow.SrcToInclude"] = true
    end
    if r19_105 then
      r19_13["Flow.SrcToFile"] = true
    end
    if r19_104 and r19_108 then
      r19_13["Flow.StageIncludeUnlink"] = true
      if r19_105 then
        r19_13["Flow.SrcStagedInclude"] = true
      end
    end
    if r19_9 then
      r19_13["Indirect.VarCall"] = true
    end
    if r19_10 then
      r19_13["Flow.SrcToVarCall"] = true
    end
    if r19_110 then
      r19_13["Flow.SrcToVarSink"] = true
    end
    if r19_111 then
      r19_13["Flow.SrcToHiddenSink"] = true
    end
    if r19_112 then
      r19_13["Flow.SrcCallee"] = true
    end
    return r19_13
  end
  return r19_13
end

function WsPhpExtract(p50_0, p50_1)
  if type(p50_0) == "string" then
    local r50_0, r50_1 = nil, nil
    local r50_2, r50_3 = string.gsub(p50_0, "[\"'/#?<]", "")
    if r50_3 <= 400 then
      r50_0, r50_1 = WsPhpSkeleton(p50_0, p50_1), false
    else
      r50_0, r50_1 = WsPhpSkeletonFast(p50_0, p50_1)
    end
    if #r50_0 < 6 then
      return {}
    end
    return WsPhpAnalyze(r50_0, r50_1)
  end
  return {}
end
