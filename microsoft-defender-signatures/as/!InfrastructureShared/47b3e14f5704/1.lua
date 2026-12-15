-- Threat: !InfrastructureShared
-- Name: 47b3e14f5704
-- Type: 21

-- Fallback: local variables were not recovered, registers are shown instead

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
L0_1 = this_sigattrlog
L0_1 = L0_1[1]
L1_1 = type
L2_1 = L0_1
L1_1 = L1_1(L2_1)
if L1_1 == "table" then
  L1_1 = L0_1.matched
  if L1_1 then
    L1_1 = type
    L2_1 = L0_1.utf8p1
    L1_1 = L1_1(L2_1)
    if L1_1 == "string" then
      L1_1 = L0_1.utf8p1
      L1_1 = #L1_1
      if not (1024 < L1_1) then
        L1_1 = type
        L2_1 = L0_1.utf8p2
        L1_1 = L1_1(L2_1)
        if L1_1 == "string" then
          L1_1 = L0_1.utf8p2
          L1_1 = #L1_1
          if not (4096 < L1_1) then
            L1_1 = L0_1.utf8p2
            L2_1 = L1_1
            L1_1 = L1_1.find
            L3_1 = "[%z\r\n]"
            L1_1 = L1_1(L2_1, L3_1)
            if not L1_1 then
              goto lbl_38
            end
          end
        end
      end
    end
  end
end
L1_1 = mp
L1_1 = L1_1.CLEAN
do return L1_1 end
::lbl_38::

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "([^\\/]+)$"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = A0_2
  end
  L3_2 = L1_2
  L2_2 = L1_2.gsub
  L4_2 = "%.exe$"
  L5_2 = ""
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  return L2_2
end

L2_1 = L1_1
L3_1 = L0_1.utf8p1
L4_1 = L3_1
L3_1 = L3_1.lower
L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
if L2_1 ~= "cmd" and L2_1 ~= "powershell" and L2_1 ~= "pwsh" and L2_1 ~= "curl" and L2_1 ~= "wget" then
  L3_1 = mp
  L3_1 = L3_1.CLEAN
  return L3_1
end
L3_1 = bm
L3_1 = L3_1.get_imagepath
L3_1 = L3_1()
L4_1 = type
L5_1 = L3_1
L4_1 = L4_1(L5_1)
if L4_1 == "string" then
  L4_1 = #L3_1
  if not (1024 < L4_1) then
    goto lbl_71
  end
end
L4_1 = mp
L4_1 = L4_1.CLEAN
do return L4_1 end
::lbl_71::
L4_1 = pcall
L5_1 = MpCommon
L5_1 = L5_1.PathToWin32Path
L6_1 = L3_1
L4_1, L5_1 = L4_1(L5_1, L6_1)
L6_1 = pcall
L7_1 = MpCommon
L7_1 = L7_1.ExpandEnvironmentVariables
L8_1 = "%windir%"
L6_1, L7_1 = L6_1(L7_1, L8_1)
if L4_1 and L6_1 then
  L8_1 = type
  L9_1 = L5_1
  L8_1 = L8_1(L9_1)
  if L8_1 == "string" then
    L8_1 = type
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 == "string" then
      L9_1 = L7_1
      L8_1 = L7_1.match
      L10_1 = "^%a:\\"
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        goto lbl_103
      end
    end
  end
end
L8_1 = mp
L8_1 = L8_1.CLEAN
do return L8_1 end
::lbl_103::
L9_1 = L5_1
L8_1 = L5_1.lower
L8_1 = L8_1(L9_1)
L10_1 = L7_1
L9_1 = L7_1.lower
L9_1 = L9_1(L10_1)
L7_1 = L9_1
L5_1 = L8_1
L9_1 = L5_1
L8_1 = L5_1.sub
L10_1 = 1
L11_1 = 4
L8_1 = L8_1(L9_1, L10_1, L11_1)
if L8_1 ~= "\\\\?\\" then
  L9_1 = L5_1
  L8_1 = L5_1.sub
  L10_1 = 1
  L11_1 = 4
  L8_1 = L8_1(L9_1, L10_1, L11_1)
  if L8_1 ~= "\\??\\" then
    goto lbl_125
  end
end
L9_1 = L5_1
L8_1 = L5_1.sub
L10_1 = 5
L8_1 = L8_1(L9_1, L10_1)
L5_1 = L8_1
::lbl_125::
L8_1 = L7_1
L9_1 = "\\system32\\inetsrv\\w3wp.exe"
L8_1 = L8_1 .. L9_1
if L5_1 ~= L8_1 then
  L8_1 = L7_1
  L9_1 = "\\syswow64\\inetsrv\\w3wp.exe"
  L8_1 = L8_1 .. L9_1
  if L5_1 ~= L8_1 then
    L8_1 = mp
    L8_1 = L8_1.CLEAN
    return L8_1
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.lower
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.match
  L3_2 = "^http://([^/]+)(/[^#%s\"'<>]*)$"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.find
    L5_2 = "[$`\\]"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      goto lbl_15
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_15::
  if L1_2 == "metadata.google.internal" or L1_2 == "metadata.google.internal:80" or L1_2 == "169.254.169.254" or L1_2 == "169.254.169.254:80" then
    L4_2 = L2_2
    L3_2 = L2_2.match
    L5_2 = "^([^?]+)"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.match
      L6_2 = "^/computemetadata/v1/instance/service%-accounts/[%w_.+@%-]+/token$"
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L4_2 = "credential"
        return L4_2
      end
    end
    if L3_2 == "/computemetadata/v1/instance/service-accounts/" then
      L4_2 = "inventory"
      return L4_2
    end
  end
  if L1_2 ~= "169.254.169.254" and L1_2 ~= "169.254.169.254:80" then
    L3_2 = nil
    return L3_2
  end
  if L2_2 ~= "/latest/meta-data/iam/security-credentials" and L2_2 ~= "/latest/meta-data/iam/security-credentials/" then
    L4_2 = L2_2
    L3_2 = L2_2.match
    L5_2 = "^/latest/meta%-data/iam/security%-credentials/[%w_+=,.@%-]+$"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 and L2_2 ~= "/metadata/identity/oauth2/token" then
      L4_2 = L2_2
      L3_2 = L2_2.match
      L5_2 = "^/metadata/identity/oauth2/token%?[^%s]+$"
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        goto lbl_63
      end
    end
  end
  L3_2 = "credential"
  do return L3_2 end
  ::lbl_63::
  L3_2 = nil
  return L3_2
end

L9_1 = L0_1.utf8p2
L10_1 = 1
L11_1 = #L9_1

function L12_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L9_1
  L1_2 = L0_2
  L0_2 = L0_2.find
  L2_2 = "[^ \t]"
  L3_2 = L10_1
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  if L0_2 then
    L1_2 = L11_1
    if L0_2 <= L1_2 and L0_2 then
      goto lbl_15
      L1_2 = L0_2 or L1_2
    end
  end
  L1_2 = L11_1
  L1_2 = L1_2 + 1
  ::lbl_15::
  L10_1 = L1_2
end

function L13_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = L12_1
  L0_2()
  L0_2 = L10_1
  L1_2 = L11_1
  if L0_2 > L1_2 then
    L0_2 = nil
    return L0_2
  end
  L0_2 = L9_1
  L1_2 = L0_2
  L0_2 = L0_2.sub
  L2_2 = L10_1
  L3_2 = L10_1
  L0_2 = L0_2(L1_2, L2_2, L3_2)
  L1_2 = L10_1
  if L0_2 == "\"" or L0_2 == "'" then
    L2_2 = L9_1
    L3_2 = L2_2
    L2_2 = L2_2.find
    L4_2 = L0_2
    L5_2 = L10_1
    L5_2 = L5_2 + 1
    L6_2 = true
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L3_2 = L11_1
      if not (L2_2 > L3_2) then
        goto lbl_33
      end
    end
    L3_2 = nil
    do return L3_2 end
    ::lbl_33::
    L3_2 = L2_2 + 1
    L10_1 = L3_2
    L3_2 = L10_1
    L4_2 = L11_1
    if L3_2 <= L4_2 then
      L3_2 = L9_1
      L4_2 = L3_2
      L3_2 = L3_2.sub
      L5_2 = L10_1
      L6_2 = L10_1
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = L3_2
      L3_2 = L3_2.find
      L5_2 = "[ \t;&|<>(){}]"
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        L3_2 = nil
        return L3_2
      end
    end
    L3_2 = L9_1
    L4_2 = L3_2
    L3_2 = L3_2.sub
    L5_2 = L1_2 + 1
    L6_2 = L2_2 - 1
    return L3_2(L4_2, L5_2, L6_2)
  end
  L2_2 = L9_1
  L3_2 = L2_2
  L2_2 = L2_2.find
  L4_2 = "[ \t\"';&|<>(){}]"
  L5_2 = L10_1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = L11_1
    if L2_2 <= L3_2 and L2_2 then
      goto lbl_71
      L3_2 = L2_2 or L3_2
    end
  end
  L3_2 = L11_1
  L3_2 = L3_2 + 1
  ::lbl_71::
  L10_1 = L3_2
  L3_2 = L10_1
  if L3_2 ~= L1_2 then
    L3_2 = L10_1
    L4_2 = L11_1
    if not (L3_2 <= L4_2) then
      goto lbl_91
    end
    L3_2 = L9_1
    L4_2 = L3_2
    L3_2 = L3_2.sub
    L5_2 = L10_1
    L6_2 = L10_1
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L3_2
    L3_2 = L3_2.find
    L5_2 = "[\"']"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      goto lbl_91
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_91::
  L3_2 = L9_1
  L4_2 = L3_2
  L3_2 = L3_2.sub
  L5_2 = L1_2
  L6_2 = L10_1
  L6_2 = L6_2 - 1
  return L3_2(L4_2, L5_2, L6_2)
end

function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L12_1
  L0_2()
  L0_2 = L10_1
  L1_2 = L11_1
  if L0_2 < L1_2 then
    L0_2 = L9_1
    L1_2 = L0_2
    L0_2 = L0_2.sub
    L2_2 = L10_1
    L3_2 = L10_1
    L0_2 = L0_2(L1_2, L2_2, L3_2)
    if L0_2 == "\"" then
      L0_2 = L9_1
      L1_2 = L0_2
      L0_2 = L0_2.sub
      L2_2 = L11_1
      L3_2 = L11_1
      L0_2 = L0_2(L1_2, L2_2, L3_2)
      if L0_2 == "\"" then
        L0_2 = L9_1
        L1_2 = L0_2
        L0_2 = L0_2.sub
        L2_2 = L10_1
        L2_2 = L2_2 + 1
        L3_2 = L10_1
        L3_2 = L3_2 + 1
        L0_2 = L0_2(L1_2, L2_2, L3_2)
        if L0_2 ~= "(" then
          L0_2 = L9_1
          L1_2 = L0_2
          L0_2 = L0_2.find
          L2_2 = "\""
          L3_2 = L10_1
          L3_2 = L3_2 + 1
          L4_2 = true
          L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2)
          L1_2 = L11_1
          if L0_2 ~= L1_2 then
            L0_2 = L9_1
            L1_2 = L0_2
            L0_2 = L0_2.sub
            L2_2 = L10_1
            L2_2 = L2_2 + 1
            L3_2 = L10_1
            L3_2 = L3_2 + 12
            L0_2 = L0_2(L1_2, L2_2, L3_2)
            L1_2 = L0_2
            L0_2 = L0_2.lower
            L0_2 = L0_2(L1_2)
            L1_2 = L0_2
            L0_2 = L0_2.match
            L2_2 = "^try%s*{"
            L0_2 = L0_2(L1_2, L2_2)
            if not L0_2 then
              goto lbl_62
            end
          end
        end
        L0_2 = L10_1
        L0_2 = L0_2 + 1
        L10_1 = L0_2
        L0_2 = L11_1
        L0_2 = L0_2 - 1
        L11_1 = L0_2
        L0_2 = L12_1
        L0_2()
      end
    end
  end
  ::lbl_62::
end

L15_1 = L13_1
L15_1 = L15_1()
if not L15_1 then
  L16_1 = mp
  L16_1 = L16_1.CLEAN
  return L16_1
end
L16_1 = L1_1
L18_1 = L15_1
L17_1 = L15_1.lower
L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L17_1(L18_1)
L16_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
if L16_1 ~= L2_1 then
  L10_1 = 1
end
L16_1 = L2_1
L17_1 = false
if L16_1 == "cmd" then
  L18_1 = L13_1
  L18_1 = L18_1()
  if not L18_1 then
    L18_1 = ""
  end
  L19_1 = L18_1
  L18_1 = L18_1.lower
  L18_1 = L18_1(L19_1)
  L19_1 = 1
  L20_1 = 3
  L21_1 = 1
  for L22_1 = L19_1, L20_1, L21_1 do
    if L18_1 ~= "/d" and L18_1 ~= "/s" and L18_1 ~= "/q" then
      break
    end
    L23_1 = L13_1
    L23_1 = L23_1()
    if not L23_1 then
      L23_1 = ""
    end
    L24_1 = L23_1
    L23_1 = L23_1.lower
    L23_1 = L23_1(L24_1)
    L18_1 = L23_1
  end
  if L18_1 ~= "/c" then
    L19_1 = mp
    L19_1 = L19_1.CLEAN
    return L19_1
  end
  L19_1 = L12_1
  L19_1()
  L20_1 = L9_1
  L19_1 = L9_1.sub
  L21_1 = L10_1
  L22_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1, L22_1)
  L20_1 = L9_1
  L19_1 = L9_1.sub
  L21_1 = L11_1 - 1
  L22_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1, L22_1)
  L20_1 = L9_1
  L19_1 = L9_1.sub
  L21_1 = L10_1
  L22_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1, L22_1)
  L20_1 = L19_1
  L19_1 = L19_1.lower
  L19_1 = L19_1 == "\"" and L19_1
  L17_1 = L19_1 or L17_1
  if L19_1 then
    L21_1 = L19_1
    L20_1 = L19_1.match
    L22_1 = "^\"powershell%s+\"%$[%a_][%w_]*%s*="
    L20_1 = L20_1(L21_1, L22_1)
    L17_1 = L20_1
  end
  if not L17_1 then
    if not L19_1 then
      goto lbl_247
    end
    L21_1 = L19_1
    L20_1 = L19_1.match
    L22_1 = "^\"powershell%s+%-command%s+\"%$[%a_][%w_]*%s*="
    L20_1 = L20_1(L21_1, L22_1)
    if not L20_1 then
      goto lbl_247
    end
  end
  L10_1 = L10_1 + 1
  L11_1 = L11_1 - 1
  goto lbl_249
  ::lbl_247::
  L20_1 = L14_1
  L20_1()
  ::lbl_249::
  L21_1 = L9_1
  L20_1 = L9_1.sub
  L22_1 = L10_1
  L23_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1, L23_1)
  if L20_1 == "(" then
    L10_1 = L10_1 + 1
  end
  L20_1 = L1_1
  L21_1 = L13_1
  L21_1 = L21_1()
  if not L21_1 then
    L21_1 = ""
  end
  L22_1 = L21_1
  L21_1 = L21_1.lower
  L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L21_1(L22_1)
  L20_1 = L20_1(L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
  L16_1 = L20_1
  L20_1 = 1
  L21_1 = 4
  L22_1 = 1
  for L23_1 = L20_1, L21_1, L22_1 do
    if L16_1 ~= "echo" and L16_1 ~= "@echo" and L16_1 ~= "echo." then
      break
    end
    L24_1 = false
    L25_1 = false
    while L11_1 >= L10_1 do
      L27_1 = L9_1
      L26_1 = L9_1.find
      L28_1 = "[&|\"^]"
      L29_1 = L10_1
      L26_1 = L26_1(L27_1, L28_1, L29_1)
      if not L26_1 or L11_1 < L26_1 then
        L27_1 = mp
        L27_1 = L27_1.CLEAN
        return L27_1
      end
      L28_1 = L9_1
      L27_1 = L9_1.sub
      L29_1 = L26_1
      L30_1 = L26_1
      L27_1 = L27_1(L28_1, L29_1, L30_1)
      L10_1 = L26_1 + 1
      if L27_1 == "\"" then
        L24_1 = not L24_1
      elseif L27_1 == "^" and not L24_1 then
        L10_1 = L10_1 + 1
      elseif L27_1 == "|" and not L24_1 then
        L28_1 = mp
        L28_1 = L28_1.CLEAN
        return L28_1
      elseif L27_1 == "&" and not L24_1 then
        L29_1 = L9_1
        L28_1 = L9_1.sub
        L30_1 = L26_1 - 1
        L31_1 = L26_1 - 1
        L28_1 = L28_1(L29_1, L30_1, L31_1)
        if L28_1 ~= ">" then
          L29_1 = L9_1
          L28_1 = L9_1.sub
          L30_1 = L10_1
          L31_1 = L10_1
          L28_1 = L28_1(L29_1, L30_1, L31_1)
          if L28_1 == "&" then
            L10_1 = L10_1 + 1
          end
          L25_1 = true
          break
        end
      end
    end
    if not L25_1 then
      L26_1 = mp
      L26_1 = L26_1.CLEAN
      return L26_1
    end
    L26_1 = L12_1
    L26_1()
    L27_1 = L9_1
    L26_1 = L9_1.sub
    L28_1 = L10_1
    L29_1 = L10_1
    L26_1 = L26_1(L27_1, L28_1, L29_1)
    if L26_1 == "(" then
      L10_1 = L10_1 + 1
    end
    L26_1 = L1_1
    L27_1 = L13_1
    L27_1 = L27_1()
    if not L27_1 then
      L27_1 = ""
    end
    L28_1 = L27_1
    L27_1 = L27_1.lower
    L27_1, L28_1, L29_1, L30_1, L31_1 = L27_1(L28_1)
    L26_1 = L26_1(L27_1, L28_1, L29_1, L30_1, L31_1)
    L16_1 = L26_1
  end
end
L18_1 = L16_1 == "powershell" or L16_1 == "pwsh"
if L18_1 and L17_1 then
  L19_1 = L14_1
  L19_1()
elseif L18_1 then
  L19_1 = L13_1
  L19_1 = L19_1()
  if not L19_1 then
    L19_1 = ""
  end
  L20_1 = L19_1
  L19_1 = L19_1.lower
  L19_1 = L19_1(L20_1)
  L20_1 = 1
  L21_1 = 6
  L22_1 = 1
  for L23_1 = L20_1, L21_1, L22_1 do
    if L19_1 ~= "-noprofile" and L19_1 ~= "-nop" and L19_1 ~= "-nologo" and L19_1 ~= "-noninteractive" and L19_1 ~= "-noni" then
      break
    end
    L24_1 = L13_1
    L24_1 = L24_1()
    if not L24_1 then
      L24_1 = ""
    end
    L25_1 = L24_1
    L24_1 = L24_1.lower
    L24_1 = L24_1(L25_1)
    L19_1 = L24_1
  end
  if L19_1 ~= "-c" and L19_1 ~= "-command" then
    L20_1 = mp
    L20_1 = L20_1.CLEAN
    return L20_1
  end
  L20_1 = L14_1
  L20_1()
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 and A0_2 ~= "curl" and A0_2 ~= "wget" then
    L2_2 = nil
    return L2_2
  end
  L2_2 = nil
  L3_2 = 1
  L4_2 = 24
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L12_1
    L7_2()
    L7_2 = L10_1
    L8_2 = L11_1
    if not (L7_2 > L8_2) then
      L7_2 = L9_1
      L8_2 = L7_2
      L7_2 = L7_2.sub
      L9_2 = L10_1
      L10_2 = L10_1
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = L7_2
      L7_2 = L7_2.find
      L9_2 = "[;&|>)}]"
      L7_2 = L7_2(L8_2, L9_2)
      if not L7_2 then
        goto lbl_31
      end
    end
    do return L2_2 end
    ::lbl_31::
    L7_2 = L13_1
    L7_2 = L7_2()
    if not L7_2 then
      L8_2 = nil
      return L8_2
    end
    if A1_2 then
      L9_2 = L7_2
      L8_2 = L7_2.lower
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_44
      end
    end
    L8_2 = L7_2
    ::lbl_44::
    if A1_2 and L8_2 == "-uri" or A0_2 == "curl" and L8_2 == "--url" then
      L9_2 = L13_1
      L9_2 = L9_2()
      if not L9_2 or A1_2 and L2_2 then
        L10_2 = nil
        return L10_2
      end
      L10_2 = L8_1
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        L11_2 = nil
        return L11_2
      end
      if L2_2 ~= "credential" then
        L2_2 = L10_2
      end
    elseif A0_2 == "curl" and (L8_2 == "-m" or L8_2 == "--max-time" or L8_2 == "--connect-timeout") or A1_2 and L8_2 == "-timeoutsec" then
      L9_2 = L13_1
      L9_2 = L9_2()
      if L9_2 then
        L10_2 = #L9_2
        if not (9 < L10_2) then
          L11_2 = L9_2
          L10_2 = L9_2.match
          L12_2 = "^[0-9]+$"
          L10_2 = L10_2(L11_2, L12_2)
        end
      end
      if not L10_2 then
        L10_2 = nil
        return L10_2
      end
    elseif A0_2 == "curl" and (L8_2 == "-H" or L8_2 == "--header") or A0_2 == "wget" and L8_2 == "--header" then
      L9_2 = L13_1
      L9_2 = L9_2()
      if not L9_2 then
        L9_2 = ""
      end
      L10_2 = L9_2
      L9_2 = L9_2.lower
      L9_2 = L9_2(L10_2)
      L11_2 = L9_2
      L10_2 = L9_2.match
      L12_2 = "^metadata:%s*true$"
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.match
        L12_2 = "^metadata%-flavor:%s*google$"
        L10_2 = L10_2(L11_2, L12_2)
        if not L10_2 then
          L10_2 = nil
          return L10_2
        end
      end
    elseif A1_2 and L8_2 == "-headers" then
      L9_2 = L12_1
      L9_2()
      L9_2 = L9_1
      L10_2 = L9_2
      L9_2 = L9_2.sub
      L11_2 = L10_1
      L12_2 = L11_1
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = L9_2
      L9_2 = L9_2.match
      L11_2 = "^(@{[^{}]-})"
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L10_2 = nil
        return L10_2
      end
      L11_2 = L9_2
      L10_2 = L9_2.lower
      L10_2 = L10_2(L11_2)
      L11_2 = L10_2
      L10_2 = L10_2.gsub
      L12_2 = "[%s\"']"
      L13_2 = ""
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 ~= "@{metadata=true}" and L10_2 ~= "@{metadata-flavor=google}" then
        L11_2 = nil
        return L11_2
      end
      L11_2 = L10_1
      L12_2 = #L9_2
      L11_2 = L11_2 + L12_2
      L10_1 = L11_2
    elseif A0_2 == "curl" and L8_2 == "--noproxy" then
      L9_2 = L13_1
      L9_2 = L9_2()
      if L9_2 ~= "*" then
        L9_2 = nil
        return L9_2
      end
    elseif A1_2 and L8_2 == "-method" then
      L9_2 = L13_1
      L9_2 = L9_2()
      if not L9_2 then
        L9_2 = ""
      end
      L10_2 = L9_2
      L9_2 = L9_2.lower
      L9_2 = L9_2(L10_2)
      if L9_2 ~= "get" then
        L9_2 = nil
        return L9_2
      end
    elseif A0_2 == "wget" and L8_2 == "-O" then
      L9_2 = L13_1
      L9_2 = L9_2()
      if L9_2 ~= "-" then
        L9_2 = nil
        return L9_2
      end
    else
      L10_2 = L7_2
      L9_2 = L7_2.sub
      L11_2 = 1
      L12_2 = 1
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 ~= "-" and (not L2_2 or not A1_2) then
        L9_2 = L8_1
        L10_2 = L7_2
        L9_2 = L9_2(L10_2)
        if not L9_2 then
          L10_2 = nil
          return L10_2
        end
        if L2_2 ~= "credential" then
          L2_2 = L9_2
        end
      elseif (not A1_2 or L8_2 ~= "-usebasicparsing" and L8_2 ~= "-useb") and (A0_2 ~= "curl" or L8_2 ~= "-s" and L8_2 ~= "-S" and L8_2 ~= "-sS" and L8_2 ~= "--silent" and L8_2 ~= "--show-error") and (A0_2 ~= "wget" or L8_2 ~= "-q" and L8_2 ~= "--quiet" and L8_2 ~= "-qO-") then
        L9_2 = nil
        return L9_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "^(.-)%.([%a]+)%(%s*([^()]*)%s*%)%s*%.?[%a]*%s*$"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if L1_2 and (L2_2 == "downloadstring" or L2_2 == "getstringasync" or L2_2 == "getasync") then
    L5_2 = L1_2
    L4_2 = L1_2.match
    L6_2 = "^%(new%-object%s+([%a.]+)%)$"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = L1_2
      L4_2 = L1_2.match
      L6_2 = "^%(%[([%a.]+)%]::new%(%)%)$"
      L4_2 = L4_2(L5_2, L6_2)
    end
    if L2_2 == "downloadstring" and (L4_2 == "system.net.webclient" or L4_2 == "net.webclient") or L2_2 ~= "downloadstring" and (L4_2 == "system.net.http.httpclient" or L4_2 == "net.http.httpclient") then
      L6_2 = L3_2
      L5_2 = L3_2.match
      L7_2 = "^'([^']+)'$"
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L6_2 = L3_2
        L5_2 = L3_2.match
        L7_2 = "^\"([^\"]+)\"$"
        L5_2 = L5_2(L6_2, L7_2)
      end
      L6_2 = L5_2 or L6_2
      if L5_2 then
        L6_2 = L8_1
        L7_2 = L5_2
        L6_2 = L6_2(L7_2)
      end
      return L6_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.match
  L6_2 = "^%((%[.-)%)%.getresponse%(%)%s*$"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.match
    L6_2 = "^(%[.-)%.getresponse%(%)%s*$"
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.match
    L7_2 = "^%[system%.net%.webrequest%]::create%((.*)%)$"
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.match
      L7_2 = "^%[net%.webrequest%]::create%((.*)%)$"
      L5_2 = L5_2(L6_2, L7_2)
    end
  end
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.match
    L8_2 = "^%s*'([^']+)'%s*$"
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.match
      L8_2 = "^%s*\"([^\"]+)\"%s*$"
      L6_2 = L6_2(L7_2, L8_2)
    end
  end
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L7_2 = L8_1
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
  end
  return L7_2
end

function L21_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = L18_1
  if not L0_2 then
    L0_2 = 1
    L1_2 = 4
    L2_2 = 1
    for L3_2 = L0_2, L1_2, L2_2 do
      L4_2 = L19_1
      L5_2 = L16_1
      L6_2 = false
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 == "credential" then
        L5_2 = true
        return L5_2
      end
      if L4_2 == "inventory" then
        L5_2 = L2_1
        if L5_2 == "cmd" then
          L5_2 = L9_1
          L6_2 = L5_2
          L5_2 = L5_2.sub
          L7_2 = L10_1
          L8_2 = L10_1
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          if L5_2 == "&" then
            goto lbl_30
          end
        end
      end
      L5_2 = false
      do return L5_2 end
      ::lbl_30::
      L5_2 = L10_1
      L5_2 = L5_2 + 1
      L10_1 = L5_2
      L5_2 = L9_1
      L6_2 = L5_2
      L5_2 = L5_2.sub
      L7_2 = L10_1
      L8_2 = L10_1
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 == "&" then
        L5_2 = L10_1
        L5_2 = L5_2 + 1
        L10_1 = L5_2
      end
      L5_2 = L1_1
      L6_2 = L13_1
      L6_2 = L6_2()
      if not L6_2 then
        L6_2 = ""
      end
      L7_2 = L6_2
      L6_2 = L6_2.lower
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2(L7_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L16_1 = L5_2
    end
    L0_2 = false
    return L0_2
  end
  L0_2 = L9_1
  L1_2 = L0_2
  L0_2 = L0_2.lower
  L0_2 = L0_2(L1_2)
  L1_2 = 1
  L2_2 = 10
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L12_1
    L5_2()
    L6_2 = L0_2
    L5_2 = L0_2.find
    L7_2 = "^try%s*{%s*"
    L8_2 = L10_1
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if L6_2 then
      L7_2 = L6_2 + 1
      L10_1 = L7_2
    end
    L8_2 = L0_2
    L7_2 = L0_2.find
    L9_2 = "^%$[%a_][%w_]*%s*=%s*"
    L10_2 = L10_1
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    if L8_2 then
      L9_2 = L8_2 + 1
      L10_1 = L9_2
    end
    L9_2 = L9_1
    L10_2 = L9_2
    L9_2 = L9_2.sub
    L11_2 = L10_1
    L12_2 = L10_1
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L9_2
    L9_2 = L9_2.find
    L11_2 = "[\"']"
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = false
      return L9_2
    end
    L9_2 = L9_1
    L10_2 = L9_2
    L9_2 = L9_2.sub
    L11_2 = L10_1
    L12_2 = L10_1
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = nil
    if L9_2 == "(" or L9_2 == "[" then
      L11_2 = L9_1
      L12_2 = L11_2
      L11_2 = L11_2.find
      L13_2 = "[;}]"
      L14_2 = L10_1
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if not L11_2 then
        L11_2 = L11_1
        L11_2 = L11_2 + 1
      end
      L12_2 = L20_1
      L14_2 = L0_2
      L13_2 = L0_2.sub
      L15_2 = L10_1
      L16_2 = L11_2 - 1
      L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L10_2 = L12_2
      L10_1 = L11_2
    else
      L11_2 = L13_1
      L11_2 = L11_2()
      if not L11_2 then
        L11_2 = ""
      end
      L12_2 = L11_2
      L11_2 = L11_2.lower
      L11_2 = L11_2(L12_2)
      L12_2 = L1_1
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      L13_2 = L12_2 == "irm" or L12_2 == "iwr" or L12_2 == "invoke-webrequest" or L12_2 == "invoke-restmethod" or L11_2 == "curl" or L11_2 == "wget"
      L14_2 = L19_1
      if L13_2 then
        L15_2 = "ps"
        if L15_2 then
          goto lbl_152
        end
      end
      L15_2 = L12_2
      ::lbl_152::
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      L10_2 = L14_2
    end
    if L10_2 == "credential" then
      L11_2 = true
      return L11_2
    end
    if L10_2 ~= "inventory" then
      L11_2 = false
      return L11_2
    end
    L11_2 = L12_1
    L11_2()
    L11_2 = L9_1
    L12_2 = L11_2
    L11_2 = L11_2.sub
    L13_2 = L10_1
    L14_2 = L10_1
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 == ";" then
      L11_2 = L10_1
      L11_2 = L11_2 + 1
      L10_1 = L11_2
      L11_2 = L12_1
      L11_2()
    end
    if L6_2 then
      L11_2 = L9_1
      L12_2 = L11_2
      L11_2 = L11_2.sub
      L13_2 = L10_1
      L14_2 = L10_1
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 == "}" then
        L12_2 = L0_2
        L11_2 = L0_2.find
        L13_2 = "^}%s*catch%s*{%s*}%s*;?%s*"
        L14_2 = L10_1
        L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
        if not L12_2 then
          L13_2 = false
          return L13_2
        end
        L13_2 = L12_2 + 1
        L10_1 = L13_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

L22_1 = L21_1
L22_1 = L22_1()
if not L22_1 then
  L22_1 = mp
  L22_1 = L22_1.CLEAN
  return L22_1
end
L22_1 = bm
L22_1 = L22_1.add_related_string
L23_1 = "ImdsTokenRequest"
L24_1 = "iis-client-url"
L25_1 = bm
L25_1 = L25_1.RelatedStringBMReport
L22_1(L23_1, L24_1, L25_1)
L22_1 = mp
L22_1 = L22_1.INFECTED
return L22_1
