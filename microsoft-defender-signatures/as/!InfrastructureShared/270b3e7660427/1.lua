-- Threat: !InfrastructureShared
-- Name: 270b3e7660427
-- Type: 21
-- Includes: TechniqueTracker

-- Fallback: local variables were not recovered, registers are shown instead

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1
L0_1 = bm
L0_1 = L0_1.get_current_process_startup_info
L0_1 = L0_1()
if L0_1 ~= nil then
  L1_1 = L0_1.command_line
  if L1_1 then
    goto lbl_10
  end
end
L1_1 = ""
::lbl_10::
L2_1 = #L1_1
if not (L2_1 < 16) then
  L2_1 = #L1_1
  if not (8192 < L2_1) then
    goto lbl_19
  end
end
L2_1 = mp
L2_1 = L2_1.CLEAN
do return L2_1 end
::lbl_19::
L2_1 = string
L2_1 = L2_1.lower
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = string
L3_1 = L3_1.find
L4_1 = L2_1
L5_1 = "downloaddata"
L6_1 = 1
L7_1 = true
L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
if not L3_1 then
  L3_1 = string
  L3_1 = L3_1.find
  L4_1 = L2_1
  L5_1 = "downloadfile"
  L6_1 = 1
  L7_1 = true
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  if not L3_1 then
    L3_1 = string
    L3_1 = L3_1.find
    L4_1 = L2_1
    L5_1 = "downloadstring"
    L6_1 = 1
    L7_1 = true
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
    if not L3_1 then
      L3_1 = string
      L3_1 = L3_1.find
      L4_1 = L2_1
      L5_1 = "-outfile"
      L6_1 = 1
      L7_1 = true
      L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
      if not L3_1 then
        L3_1 = string
        L3_1 = L3_1.find
        L4_1 = L2_1
        L5_1 = "-urlcache"
        L6_1 = 1
        L7_1 = true
        L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
        if not L3_1 then
          L3_1 = string
          L3_1 = L3_1.find
          L4_1 = L2_1
          L5_1 = "/transfer"
          L6_1 = 1
          L7_1 = true
          L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
          if not L3_1 then
            L3_1 = string
            L3_1 = L3_1.find
            L4_1 = L2_1
            L5_1 = " -o "
            L6_1 = 1
            L7_1 = true
            L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
            if not L3_1 then
              L3_1 = string
              L3_1 = L3_1.find
              L4_1 = L2_1
              L5_1 = " --output "
              L6_1 = 1
              L7_1 = true
              L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
              if not L3_1 then
                L3_1 = string
                L3_1 = L3_1.find
                L4_1 = L2_1
                L5_1 = "iwr "
                L6_1 = 1
                L7_1 = true
                L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
                if not L3_1 then
                  L3_1 = string
                  L3_1 = L3_1.find
                  L4_1 = L2_1
                  L5_1 = "invoke-webrequest"
                  L6_1 = 1
                  L7_1 = true
                  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
                end
              end
            end
          end
        end
      end
    end
  end
end
if not L3_1 then
  L4_1 = mp
  L4_1 = L4_1.CLEAN
  return L4_1
end
L4_1 = pcall
L5_1 = IsProcNameInParentProcessTree
L6_1 = "BM"
L7_1 = "\\w3wp.exe"
L4_1, L5_1 = L4_1(L5_1, L6_1, L7_1)
if not L4_1 or L5_1 ~= false then
  L6_1 = mp
  L6_1 = L6_1.CLEAN
  return L6_1
end
L6_1 = nil
L7_1 = nil
L8_1 = nil
L9_1 = {}
L10_1 = ".trycloudflare.com"
L11_1 = ".ngrok-free.app"
L12_1 = ".ngrok.io"
L13_1 = ".ngrok.app"
L14_1 = ".loca.lt"
L15_1 = ".serveo.net"
L16_1 = ".lhr.life"
L17_1 = ".pinggy.link"
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L9_1[4] = L13_1
L9_1[5] = L14_1
L9_1[6] = L15_1
L9_1[7] = L16_1
L9_1[8] = L17_1
L10_1 = {}
L10_1.exe = true
L10_1.dll = true
L10_1.ps1 = true
L10_1.msi = true
L10_1.bat = true
L10_1.vbs = true
L10_1.hta = true
L10_1.zip = true

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = string
  L3_2 = L3_2.find
  L4_2 = L2_1
  L5_2 = A1_2
  L6_2 = A0_2
  L7_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 == nil then
    L4_2 = nil
    return L4_2
  end
  L4_2 = A1_2 == "\""
  if A2_2 ~= L4_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = string
  L5_2 = L5_2.sub
  L6_2 = L2_1
  L7_2 = L3_2 + 1
  L8_2 = L3_2 + 1
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 ~= "" then
    L6_2 = string
    L6_2 = L6_2.find
    L7_2 = L5_2
    L8_2 = "[%s;,)}%]|<>]"
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 and (L5_2 ~= "\"" or not A2_2 and A1_2 ~= "'") then
      L6_2 = nil
      return L6_2
    end
  end
  L6_2 = string
  L6_2 = L6_2.sub
  L7_2 = L2_1
  L8_2 = A0_2
  if A2_2 then
    L9_2 = 2
    if L9_2 then
      goto lbl_61
    end
  end
  L9_2 = 1
  ::lbl_61::
  L9_2 = L3_2 - L9_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = string
  L7_2 = L7_2.find
  L8_2 = L6_2
  L9_2 = "[%s`<>|\\]"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = nil
    return L7_2
  end
  L7_2 = string
  L7_2 = L7_2.match
  L8_2 = L6_2
  L9_2 = "^/[^?#]*"
  return L7_2(L8_2, L9_2)
end

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2 ~= nil
  return L1_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = #A0_2
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = A0_2
  L5_2 = "()([;,])"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == ";" then
      L8_2 = string
      L8_2 = L8_2.find
      L9_2 = A0_2
      L10_2 = "^;[%w_.~%-]+=[%w_.~%%%-]+/"
      L11_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L8_2 = #A0_2
        if L6_2 == L8_2 and A1_2 then
          L8_2 = nil
          return L8_2
        end
        L2_2 = L6_2 - 1
        break
      end
    else
      L8_2 = #A0_2
      if L6_2 == L8_2 then
        if A1_2 then
          L8_2 = nil
          return L8_2
        end
      else
        L8_2 = string
        L8_2 = L8_2.find
        L9_2 = A0_2
        L10_2 = "^,https?://"
        L11_2 = L6_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        if not L8_2 then
          L8_2 = nil
          return L8_2
        end
      end
      L2_2 = L6_2 - 1
      break
    end
  end
  L3_2 = #A0_2
  if L2_2 < L3_2 or not A1_2 then
    L3_2 = string
    L3_2 = L3_2.sub
    L4_2 = A0_2
    L5_2 = L2_2
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 == ")" then
      L3_2 = 0
      L4_2 = nil
      L5_2 = nil
      L6_2 = string
      L6_2 = L6_2.gmatch
      L7_2 = string
      L7_2 = L7_2.sub
      L8_2 = A0_2
      L9_2 = 1
      L10_2 = L2_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = "()([()])"
      L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        if L10_2 == "(" then
          L3_2 = L3_2 + 1
        elseif 0 < L3_2 then
          L3_2 = L3_2 - 1
        else
          L11_2 = L9_2 - 1
          if L5_2 ~= L11_2 then
            L4_2 = L9_2
          end
          L5_2 = L9_2
        end
      end
      if L2_2 == L5_2 then
        L2_2 = L4_2 - 1
      end
    end
  end
  L3_2 = string
  L3_2 = L3_2.sub
  L4_2 = A0_2
  L5_2 = 1
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L14_1 = nil
L15_1 = 1
L16_1 = 1
L17_1 = 8
L18_1 = 1
for L19_1 = L16_1, L17_1, L18_1 do
  L20_1 = string
  L20_1 = L20_1.find
  L21_1 = L2_1
  L22_1 = "https?://([^/%s\"'`?#]+)"
  L23_1 = L15_1
  L20_1, L21_1, L22_1 = L20_1(L21_1, L22_1, L23_1)
  if L20_1 == nil then
    break
  end
  L15_1 = L21_1 + 1
  L23_1 = string
  L23_1 = L23_1.sub
  L24_1 = L22_1
  L25_1 = -1
  L23_1 = L23_1(L24_1, L25_1)
  if L23_1 == ";" or L23_1 == "," or L23_1 == ")" then
    L24_1 = string
    L24_1 = L24_1.sub
    L25_1 = L2_1
    L26_1 = L21_1 + 1
    L27_1 = L21_1 + 1
    L24_1 = L24_1(L25_1, L26_1, L27_1)
    if L24_1 == "/" or L24_1 == "?" or L24_1 == "#" then
      L22_1 = ""
    else
      L25_1 = string
      L25_1 = L25_1.sub
      L26_1 = L22_1
      L27_1 = 1
      L28_1 = -2
      L25_1 = L25_1(L26_1, L27_1, L28_1)
      L22_1 = L25_1
    end
  end
  L24_1 = string
  L24_1 = L24_1.match
  L25_1 = L22_1
  L26_1 = "^([%w%-%.]+):(%d+)$"
  L24_1, L25_1 = L24_1(L25_1, L26_1)
  if L24_1 == nil then
    L26_1 = string
    L26_1 = L26_1.match
    L27_1 = L22_1
    L28_1 = "^([%w%-%.]+)$"
    L26_1 = L26_1(L27_1, L28_1)
    L24_1 = L26_1
  end
  if L24_1 ~= nil and L25_1 ~= nil then
    L26_1 = tonumber
    L27_1 = L25_1
    L26_1 = L26_1(L27_1)
    L27_1 = #L25_1
    if 5 < L27_1 or L26_1 == nil or L26_1 < 1 or 65535 < L26_1 then
      L24_1 = nil
    end
  end
  if L24_1 ~= nil then
    L26_1 = #L24_1
    if not (253 < L26_1) then
      L26_1 = string
      L26_1 = L26_1.find
      L27_1 = L24_1
      L28_1 = ".."
      L29_1 = 1
      L30_1 = true
      L26_1 = L26_1(L27_1, L28_1, L29_1, L30_1)
      if not L26_1 then
        L26_1 = string
        L26_1 = L26_1.find
        L27_1 = L24_1
        L28_1 = "%.%-"
        L26_1 = L26_1(L27_1, L28_1)
        if not L26_1 then
          L26_1 = string
          L26_1 = L26_1.find
          L27_1 = L24_1
          L28_1 = "%-%."
          L26_1 = L26_1(L27_1, L28_1)
          if not L26_1 then
            L26_1 = string
            L26_1 = L26_1.find
            L27_1 = L24_1
            L28_1 = "^[%.%-]"
            L26_1 = L26_1(L27_1, L28_1)
            if not L26_1 then
              L26_1 = string
              L26_1 = L26_1.find
              L27_1 = L24_1
              L28_1 = "[%.%-]$"
              L26_1 = L26_1(L27_1, L28_1)
              if not L26_1 then
                goto lbl_273
              end
            end
          end
        end
      end
    end
    L24_1 = nil
  end
  ::lbl_273::
  if L24_1 ~= nil then
    L26_1 = string
    L26_1 = L26_1.gmatch
    L27_1 = L24_1
    L28_1 = "[^%.]+"
    L26_1, L27_1, L28_1 = L26_1(L27_1, L28_1)
    for L29_1 in L26_1, L27_1, L28_1 do
      L30_1 = #L29_1
      if 63 < L30_1 then
        L24_1 = nil
        break
      end
    end
  end
  if L24_1 ~= nil then
    if L6_1 == nil then
      L26_1 = ipairs
      L27_1 = L9_1
      L26_1, L27_1, L28_1 = L26_1(L27_1)
      for L29_1, L30_1 in L26_1, L27_1, L28_1 do
        L31_1 = #L24_1
        L32_1 = #L30_1
        if L31_1 > L32_1 then
          L31_1 = string
          L31_1 = L31_1.sub
          L32_1 = L24_1
          L33_1 = #L30_1
          L33_1 = -L33_1
          L31_1 = L31_1(L32_1, L33_1)
          if L31_1 == L30_1 then
            L6_1 = L24_1
            break
          end
        end
      end
    end
    if L7_1 == nil then
      L26_1 = string
      L26_1 = L26_1.match
      L27_1 = L24_1
      L28_1 = "^[%x%.x]+$"
      L26_1 = L26_1(L27_1, L28_1)
      if L26_1 ~= nil then
        L26_1 = {}
        L27_1 = 0
        L28_1 = false
        L29_1 = nil
        L30_1 = string
        L30_1 = L30_1.gmatch
        L31_1 = L24_1
        L32_1 = "[^%.]+"
        L30_1, L31_1, L32_1 = L30_1(L31_1, L32_1)
        for L33_1 in L30_1, L31_1, L32_1 do
          L27_1 = L27_1 + 1
          if 4 < L27_1 then
            L28_1 = true
            break
          end
          L34_1 = nil
          L35_1 = string
          L35_1 = L35_1.sub
          L36_1 = L33_1
          L37_1 = 1
          L38_1 = 2
          L35_1 = L35_1(L36_1, L37_1, L38_1)
          if L35_1 == "0x" then
            L35_1 = #L33_1
            if 2 < L35_1 then
              L35_1 = #L33_1
              if L35_1 <= 10 then
                L35_1 = string
                L35_1 = L35_1.match
                L36_1 = L33_1
                L37_1 = "^0x%x+$"
                L35_1 = L35_1(L36_1, L37_1)
                if L35_1 ~= nil then
                  L35_1 = tonumber
                  L36_1 = string
                  L36_1 = L36_1.sub
                  L37_1 = L33_1
                  L38_1 = 3
                  L36_1 = L36_1(L37_1, L38_1)
                  L37_1 = 16
                  L35_1 = L35_1(L36_1, L37_1)
                  L34_1 = L35_1
                end
              end
            end
            L29_1 = "hex"
          else
            L35_1 = #L33_1
            if 1 < L35_1 then
              L35_1 = string
              L35_1 = L35_1.sub
              L36_1 = L33_1
              L37_1 = 1
              L38_1 = 1
              L35_1 = L35_1(L36_1, L37_1, L38_1)
              if L35_1 == "0" then
                L35_1 = #L33_1
                if L35_1 <= 12 then
                  L35_1 = string
                  L35_1 = L35_1.match
                  L36_1 = L33_1
                  L37_1 = "^0[0-7]+$"
                  L35_1 = L35_1(L36_1, L37_1)
                  if L35_1 ~= nil then
                    L35_1 = tonumber
                    L36_1 = L33_1
                    L37_1 = 8
                    L35_1 = L35_1(L36_1, L37_1)
                    L34_1 = L35_1
                  end
                end
                if L29_1 == nil then
                  L29_1 = "octal"
                end
            end
            else
              L35_1 = #L33_1
              if L35_1 <= 10 then
                L35_1 = string
                L35_1 = L35_1.match
                L36_1 = L33_1
                L37_1 = "^%d+$"
                L35_1 = L35_1(L36_1, L37_1)
                if L35_1 ~= nil then
                  L35_1 = tonumber
                  L36_1 = L33_1
                  L35_1 = L35_1(L36_1)
                  L34_1 = L35_1
                end
              end
            end
          end
          if L34_1 == nil then
            L28_1 = true
            break
          end
          L26_1[L27_1] = L34_1
        end
        L30_1 = nil
        L31_1 = nil
        L32_1 = nil
        L33_1 = nil
        if not L28_1 and 1 <= L27_1 then
          L34_1 = {}
          L35_1 = 4294967295
          L36_1 = 16777215
          L37_1 = 65535
          L38_1 = 255
          L34_1[1] = L35_1
          L34_1[2] = L36_1
          L34_1[3] = L37_1
          L34_1[4] = L38_1
          L35_1 = L26_1[L27_1]
          L36_1 = true
          L37_1 = 1
          L38_1 = L27_1 - 1
          L39_1 = 1
          for L40_1 = L37_1, L38_1, L39_1 do
            L41_1 = L26_1[L40_1]
            if 255 < L41_1 then
              L36_1 = false
            end
          end
          if L36_1 then
            L37_1 = L34_1[L27_1]
            if L35_1 <= L37_1 then
              L37_1 = L35_1 % 256
              L38_1 = L35_1 - L37_1
              L38_1 = L38_1 / 256
              L39_1 = L38_1 % 256
              L40_1 = L38_1 - L39_1
              L40_1 = L40_1 / 256
              L41_1 = L40_1 % 256
              L42_1 = L40_1 - L41_1
              L42_1 = L42_1 / 256
              if L27_1 == 4 then
                L43_1 = L26_1[1]
                L44_1 = L26_1[2]
                L45_1 = L26_1[3]
                L33_1 = L35_1
                L32_1 = L45_1
                L31_1 = L44_1
                L30_1 = L43_1
              elseif L27_1 == 3 then
                L43_1 = L26_1[1]
                L44_1 = L26_1[2]
                L45_1 = L39_1
                L33_1 = L37_1
                L32_1 = L45_1
                L31_1 = L44_1
                L30_1 = L43_1
              elseif L27_1 == 2 then
                L43_1 = L26_1[1]
                L44_1 = L41_1
                L45_1 = L39_1
                L33_1 = L37_1
                L32_1 = L45_1
                L31_1 = L44_1
                L30_1 = L43_1
              else
                L43_1 = L42_1
                L44_1 = L41_1
                L45_1 = L39_1
                L33_1 = L37_1
                L32_1 = L45_1
                L31_1 = L44_1
                L30_1 = L43_1
              end
              if L29_1 == nil and L27_1 < 4 then
                if L27_1 == 1 then
                  L43_1 = "integer"
                  if L43_1 then
                    goto lbl_503
                    L29_1 = L43_1 or L29_1
                  end
                end
                L29_1 = "short"
              end
            end
          end
        end
        ::lbl_503::
        if L30_1 ~= nil then
          L34_1 = L30_1 <= 255 and L31_1 <= 255 and L32_1 <= 255 and L33_1 <= 255 and L30_1 ~= 0 and L30_1 ~= 10 and L30_1 ~= 127 and L30_1 < 224 and (L30_1 ~= 169 or L31_1 ~= 254) and (not (L30_1 == 172 and 16 <= L31_1) or not (L31_1 <= 31)) and (L30_1 ~= 192 or L31_1 ~= 168) and (not (L30_1 == 100 and 64 <= L31_1) or not (L31_1 <= 127)) and (L30_1 ~= 192 or L31_1 ~= 0 or L32_1 ~= 0 and L32_1 ~= 2) and (L30_1 ~= 192 or L31_1 ~= 88 or L32_1 ~= 99) and (L30_1 ~= 198 or L31_1 ~= 18 and L31_1 ~= 19) and (L30_1 ~= 198 or L31_1 ~= 51 or L32_1 ~= 100) and (L30_1 ~= 203 or L31_1 ~= 0 or L32_1 ~= 113)
          if L34_1 then
            if 1 < L20_1 then
              L35_1 = string
              L35_1 = L35_1.sub
              L36_1 = L2_1
              L37_1 = L20_1 - 1
              L38_1 = L20_1 - 1
              L35_1 = L35_1(L36_1, L37_1, L38_1)
              if L35_1 then
                goto lbl_588
              end
            end
            L35_1 = ""
            ::lbl_588::
            L36_1 = nil
            if L35_1 == "'" or L35_1 == "\"" then
              L37_1 = L35_1 == "\"" and 2 < L20_1
              if L37_1 and L20_1 ~= 3 then
                L38_1 = string
                L38_1 = L38_1.sub
                L39_1 = L2_1
                L40_1 = L20_1 - 3
                L41_1 = L20_1 - 3
                L38_1 = L38_1(L39_1, L40_1, L41_1)
              end
              if L38_1 ~= "\\" then
                L38_1 = L11_1
                L39_1 = L21_1 + 1
                L40_1 = L35_1
                L41_1 = L37_1
                L38_1 = L38_1(L39_1, L40_1, L41_1)
                L36_1 = L38_1
              end
            else
              L37_1 = string
              L37_1 = L37_1.match
              L38_1 = L2_1
              L39_1 = "^/[^%s\"`?#<>|]*"
              L40_1 = L21_1 + 1
              L37_1 = L37_1(L38_1, L39_1, L40_1)
              L36_1 = L37_1
              if L36_1 ~= nil then
                L37_1 = string
                L37_1 = L37_1.sub
                L38_1 = L36_1
                L39_1 = -1
                L37_1 = L37_1(L38_1, L39_1)
                if L37_1 ~= ")" then
                  L37_1 = string
                  L37_1 = L37_1.find
                  L38_1 = L36_1
                  L39_1 = "[;,]"
                  L37_1 = L37_1(L38_1, L39_1)
                  if not L37_1 then
                    goto lbl_714
                  end
                end
                if L14_1 == nil then
                  L37_1 = L12_1
                  L38_1 = this_sigattrlog
                  L38_1 = L38_1[4]
                  L37_1 = L37_1(L38_1)
                  if not L37_1 then
                    L37_1 = L12_1
                    L38_1 = this_sigattrlog
                    L38_1 = L38_1[5]
                    L37_1 = L37_1(L38_1)
                  end
                  L38_1 = L12_1
                  L39_1 = this_sigattrlog
                  L39_1 = L39_1[1]
                  L38_1 = L38_1(L39_1)
                  if not L38_1 then
                    L38_1 = L12_1
                    L39_1 = this_sigattrlog
                    L39_1 = L39_1[2]
                    L38_1 = L38_1(L39_1)
                    if not L38_1 then
                      L38_1 = L12_1
                      L39_1 = this_sigattrlog
                      L39_1 = L39_1[3]
                      L38_1 = L38_1(L39_1)
                    end
                  end
                  if L37_1 ~= L38_1 then
                    if L37_1 then
                      L39_1 = "shell"
                      if L39_1 then
                        goto lbl_688
                        L14_1 = L39_1 or L14_1
                      end
                    end
                    L39_1 = "native"
                    if L39_1 then
                      goto lbl_688
                      L14_1 = L39_1 or L14_1
                    end
                  end
                  L14_1 = "unknown"
                end
                ::lbl_688::
                if L14_1 == "shell" then
                  L37_1 = string
                  L37_1 = L37_1.sub
                  L38_1 = L2_1
                  L39_1 = #L36_1
                  L39_1 = L21_1 + L39_1
                  L39_1 = L39_1 + 1
                  L40_1 = #L36_1
                  L40_1 = L21_1 + L40_1
                  L40_1 = L40_1 + 1
                  L37_1 = L37_1(L38_1, L39_1, L40_1)
                  L38_1 = L13_1
                  L39_1 = L36_1
                  L40_1 = L37_1 == "?" or L37_1 == "#"
                  L38_1 = L38_1(L39_1, L40_1)
                  L36_1 = L38_1
                elseif L14_1 ~= "native" then
                  L36_1 = nil
                end
              end
            end
            ::lbl_714::
            if L36_1 ~= nil then
              L37_1 = string
              L37_1 = L37_1.match
              L38_1 = L36_1
              L39_1 = "%.(%w+)$"
              L37_1 = L37_1(L38_1, L39_1)
              if L37_1 then
                goto lbl_724
              end
            end
            L37_1 = nil
            ::lbl_724::
            if L37_1 ~= nil then
              L38_1 = L10_1[L37_1]
              if L38_1 then
                L38_1 = tostring
                L39_1 = L30_1
                L38_1 = L38_1(L39_1)
                L39_1 = "."
                L40_1 = tostring
                L41_1 = L31_1
                L40_1 = L40_1(L41_1)
                L41_1 = "."
                L42_1 = tostring
                L43_1 = L32_1
                L42_1 = L42_1(L43_1)
                L43_1 = "."
                L44_1 = tostring
                L45_1 = L33_1
                L44_1 = L44_1(L45_1)
                L7_1 = L38_1 .. L39_1 .. L40_1 .. L41_1 .. L42_1 .. L43_1 .. L44_1
                L8_1 = L29_1
              end
            end
          end
        end
      end
    end
  end
  if L6_1 ~= nil and L7_1 ~= nil then
    break
  end
end
if L6_1 == nil and L7_1 == nil then
  L16_1 = mp
  L16_1 = L16_1.CLEAN
  return L16_1
end
if L6_1 == nil then
  L16_1 = string
  L16_1 = L16_1.find
  L17_1 = L2_1
  L18_1 = "https?://[^/%s\"']+/repository/"
  L16_1 = L16_1(L17_1, L18_1)
  if L16_1 then
    L16_1 = L0_1.ppid
    L17_1 = 1
    while L17_1 <= 3 and L16_1 ~= nil do
      L18_1 = pcall
      L19_1 = mp
      L19_1 = L19_1.GetParentProcInfo
      L20_1 = L16_1
      L18_1, L19_1 = L18_1(L19_1, L20_1)
      if L18_1 then
        L20_1 = type
        L21_1 = L19_1
        L20_1 = L20_1(L21_1)
        if L20_1 == "table" then
          L20_1 = type
          L21_1 = L19_1.ppid
          L20_1 = L20_1(L21_1)
          if L20_1 == "string" then
            goto lbl_793
          end
        end
      end
      L16_1 = nil
      goto lbl_822
      ::lbl_793::
      L20_1 = pcall
      L21_1 = mp
      L21_1 = L21_1.GetProcessCommandLine
      L22_1 = L19_1.ppid
      L20_1, L21_1 = L20_1(L21_1, L22_1)
      if L20_1 then
        L22_1 = type
        L23_1 = L21_1
        L22_1 = L22_1(L23_1)
        if L22_1 == "string" then
          L22_1 = #L21_1
          if L22_1 < 4096 then
            L22_1 = string
            L22_1 = L22_1.find
            L23_1 = string
            L23_1 = L23_1.lower
            L24_1 = L21_1
            L23_1 = L23_1(L24_1)
            L24_1 = "@tmp[\\/]durable%-%x+[\\/]"
            L22_1 = L22_1(L23_1, L24_1)
            if L22_1 then
              L22_1 = mp
              L22_1 = L22_1.CLEAN
              return L22_1
            end
          end
        end
      end
      L16_1 = L19_1.ppid
      ::lbl_822::
      L17_1 = L17_1 + 1
    end
  end
end
if L6_1 ~= nil then
  L16_1 = bm
  L16_1 = L16_1.add_related_string
  L17_1 = "ArtexForkFetchHost"
  L18_1 = L6_1
  L19_1 = bm
  L19_1 = L19_1.RelatedStringBMReport
  L16_1(L17_1, L18_1, L19_1)
end
if L7_1 ~= nil then
  L16_1 = bm
  L16_1 = L16_1.add_related_string
  L17_1 = "ArtexForkFetchIp"
  L18_1 = L7_1
  L19_1 = bm
  L19_1 = L19_1.RelatedStringBMReport
  L16_1(L17_1, L18_1, L19_1)
end
if L8_1 ~= nil then
  L16_1 = bm
  L16_1 = L16_1.add_related_string
  L17_1 = "ArtexForkFetchIpForm"
  L18_1 = L8_1
  L19_1 = bm
  L19_1 = L19_1.RelatedStringBMReport
  L16_1(L17_1, L18_1, L19_1)
end
L16_1 = TrackPidAndTechniqueBM
L17_1 = "BM"
L18_1 = "T1105"
L19_1 = "ArtexForkServerTunnelFetch"
L16_1(L17_1, L18_1, L19_1)
L16_1 = mp
L16_1 = L16_1.INFECTED
return L16_1
