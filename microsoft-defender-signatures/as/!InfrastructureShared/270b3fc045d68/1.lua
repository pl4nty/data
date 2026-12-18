-- Threat: !InfrastructureShared
-- Name: 270b3fc045d68
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
local l_0_1 = l_0_0 ~= nil and l_0_0.command_line or ""
if #l_0_1 < 16 or 8192 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
local l_0_3 = string.find(l_0_2, "downloaddata", 1, true) or string.find(l_0_2, "downloadfile", 1, true) or string.find(l_0_2, "downloadstring", 1, true) or string.find(l_0_2, "-outfile", 1, true) or string.find(l_0_2, "-urlcache", 1, true) or string.find(l_0_2, "/transfer", 1, true) or string.find(l_0_2, " -o ", 1, true) or string.find(l_0_2, " --output ", 1, true) or string.find(l_0_2, "iwr ", 1, true) or string.find(l_0_2, "invoke-webrequest", 1, true)
if not l_0_3 then
  return mp.CLEAN
end
local l_0_4, l_0_5 = pcall(IsProcNameInParentProcessTree, "BM", "\\w3wp.exe")
if not l_0_4 or l_0_5 ~= false then
  return mp.CLEAN
end
local l_0_6, l_0_7, l_0_8
local l_0_9 = {
  ".trycloudflare.com",
  ".ngrok-free.app",
  ".ngrok.io",
  ".ngrok.app",
  ".loca.lt",
  ".serveo.net",
  ".lhr.life",
  ".pinggy.link"
}
local l_0_10 = {
  exe = true,
  dll = true,
  ps1 = true,
  msi = true,
  bat = true,
  vbs = true,
  hta = true,
  zip = true
}

local function l_0_11(l_1_0, l_1_1)
  local l_1_2 = #l_1_0
  for l_1_3, l_1_4 in string.gmatch(l_1_0, "()([;,])") do
    if l_1_4 == ";" then
      if not string.find(l_1_0, "^;[%w_.~%-]+=[%w_.~%%%-]+/", l_1_3) then
        if l_1_3 == #l_1_0 and l_1_1 then
          return nil
        end
        l_1_2 = l_1_3 - 1
        break
      end
    else
      if l_1_3 == #l_1_0 then
        if l_1_1 then
          return nil
        end
      elseif not string.find(l_1_0, "^,https?://", l_1_3) then
        return nil
      end
      l_1_2 = l_1_3 - 1
      break
    end
  end
  if (l_1_2 < #l_1_0 or not l_1_1) and string.sub(l_1_0, l_1_2, l_1_2) == ")" then
    local l_1_5 = 0
    local l_1_6, l_1_7
    for l_1_8, l_1_9 in string.gmatch(string.sub(l_1_0, 1, l_1_2), "()([()])") do
      if l_1_9 == "(" then
        l_1_5 = l_1_5 + 1
      elseif 0 < l_1_5 then
        l_1_5 = l_1_5 - 1
      else
        if l_1_7 ~= l_1_8 - 1 then
          l_1_6 = l_1_8
        end
        l_1_7 = l_1_8
      end
    end
    if l_1_2 == l_1_7 then
      l_1_2 = l_1_6 - 1
    end
  end
  return string.sub(l_1_0, 1, l_1_2)
end

local l_0_12 = 1
for l_0_13 = 1, 8 do
  local l_0_14, l_0_15, l_0_16 = string.find(l_0_2, "https?://([^/%s\"'`?#]+)", l_0_12)
  if l_0_14 == nil then
    break
  end
  l_0_12 = l_0_15 + 1
  local l_0_17 = string.sub(l_0_16, -1)
  if l_0_17 == ";" or l_0_17 == "," or l_0_17 == ")" then
    local l_0_18 = string.sub(l_0_2, l_0_15 + 1, l_0_15 + 1)
    if l_0_18 == "/" or l_0_18 == "?" or l_0_18 == "#" then
      l_0_16 = ""
    else
      l_0_16 = string.sub(l_0_16, 1, -2)
    end
  end
  local l_0_19, l_0_20 = string.match(l_0_16, "^([%w%-%.]+):(%d+)$")
  if l_0_19 == nil then
    l_0_19 = string.match(l_0_16, "^([%w%-%.]+)$")
  end
  if l_0_19 ~= nil and l_0_20 ~= nil then
    local l_0_21 = tonumber(l_0_20)
    if 5 < #l_0_20 or l_0_21 == nil or l_0_21 < 1 or 65535 < l_0_21 then
      l_0_19 = nil
    end
  end
  if l_0_19 ~= nil and (253 < #l_0_19 or string.find(l_0_19, "..", 1, true) or string.find(l_0_19, "%.%-") or string.find(l_0_19, "%-%.") or string.find(l_0_19, "^[%.%-]") or string.find(l_0_19, "[%.%-]$")) then
    l_0_19 = nil
  end
  if l_0_19 ~= nil then
    for l_0_22 in string.gmatch(l_0_19, "[^%.]+") do
      if 63 < #l_0_22 then
        l_0_19 = nil
        break
      end
    end
  end
  if l_0_19 ~= nil then
    if l_0_6 == nil then
      for l_0_23, l_0_24 in ipairs(l_0_9) do
        if #l_0_19 > #l_0_24 and string.sub(l_0_19, -#l_0_24) == l_0_24 then
          l_0_6 = l_0_19
          break
        end
      end
    end
    if l_0_7 == nil and string.match(l_0_19, "^[%x%.x]+$") ~= nil then
      local l_0_25 = {}
      local l_0_26 = 0
      local l_0_27 = false
      local l_0_28
      for l_0_29 in string.gmatch(l_0_19, "[^%.]+") do
        l_0_26 = l_0_26 + 1
        if 4 < l_0_26 then
          l_0_27 = true
          break
        end
        local l_0_30
        if string.sub(l_0_29, 1, 2) == "0x" then
          if 2 < #l_0_29 and #l_0_29 <= 10 and string.match(l_0_29, "^0x%x+$") ~= nil then
            l_0_30 = tonumber(string.sub(l_0_29, 3), 16)
          end
          l_0_28 = "hex"
        elseif 1 < #l_0_29 and string.sub(l_0_29, 1, 1) == "0" then
          if #l_0_29 <= 12 and string.match(l_0_29, "^0[0-7]+$") ~= nil then
            l_0_30 = tonumber(l_0_29, 8)
          end
          if l_0_28 == nil then
            l_0_28 = "octal"
          end
        elseif #l_0_29 <= 10 and string.match(l_0_29, "^%d+$") ~= nil then
          l_0_30 = tonumber(l_0_29)
        end
        if l_0_30 == nil then
          l_0_27 = true
          break
        end
        l_0_25[l_0_26] = l_0_30
      end
      local l_0_31, l_0_32, l_0_33, l_0_34
      if not l_0_27 and 1 <= l_0_26 then
        local l_0_35 = {
          4294967295,
          16777215,
          65535,
          255
        }
        local l_0_36 = l_0_25[l_0_26]
        local l_0_37 = true
        for l_0_38 = 1, l_0_26 - 1 do
          if 255 < l_0_25[l_0_38] then
            l_0_37 = false
          end
        end
        if l_0_37 and l_0_36 <= l_0_35[l_0_26] then
          local l_0_39 = l_0_36 % 256
          local l_0_40 = (l_0_36 - l_0_39) / 256
          local l_0_41 = l_0_40 % 256
          local l_0_42 = (l_0_40 - l_0_41) / 256
          local l_0_43 = l_0_42 % 256
          local l_0_44 = (l_0_42 - l_0_43) / 256
          if l_0_26 == 4 then
            l_0_31, l_0_32, l_0_33, l_0_34 = l_0_25[1], l_0_25[2], l_0_25[3], l_0_36
          elseif l_0_26 == 3 then
            l_0_31, l_0_32, l_0_33, l_0_34 = l_0_25[1], l_0_25[2], l_0_41, l_0_39
          elseif l_0_26 == 2 then
            l_0_31, l_0_32, l_0_33, l_0_34 = l_0_25[1], l_0_43, l_0_41, l_0_39
          else
            l_0_31, l_0_32, l_0_33, l_0_34 = l_0_44, l_0_43, l_0_41, l_0_39
          end
          if l_0_28 == nil and l_0_26 < 4 then
            l_0_28 = l_0_26 == 1 and "integer" or "short"
          end
        end
      end
      if l_0_31 ~= nil then
        local l_0_46 = l_0_31 <= 255 and l_0_32 <= 255 and l_0_33 <= 255 and l_0_34 <= 255 and l_0_31 ~= 0 and l_0_31 ~= 10 and l_0_31 ~= 127 and l_0_31 < 224 and (l_0_31 ~= 169 or l_0_32 ~= 254) and (not (l_0_31 == 172 and 16 <= l_0_32) or not (l_0_32 <= 31)) and (l_0_31 ~= 192 or l_0_32 ~= 168) and (not (l_0_31 == 100 and 64 <= l_0_32) or not (l_0_32 <= 127)) and (l_0_31 ~= 192 or l_0_32 ~= 0 or l_0_33 ~= 0 and l_0_33 ~= 2) and (l_0_31 ~= 192 or l_0_32 ~= 88 or l_0_33 ~= 99) and (l_0_31 ~= 198 or l_0_32 ~= 18 and l_0_32 ~= 19) and (l_0_31 ~= 198 or l_0_32 ~= 51 or l_0_33 ~= 100) and (l_0_31 ~= 203 or l_0_32 ~= 0 or l_0_33 ~= 113)
        if l_0_46 then
          local l_0_47 = 1 < l_0_14 and string.sub(l_0_2, l_0_14 - 1, l_0_14 - 1) or ""
          local l_0_48
          if l_0_47 == "'" then
            l_0_48 = string.match(l_0_2, "^/[^%s\"'`?#<>|]*", l_0_15 + 1)
          else
            l_0_48 = string.match(l_0_2, "^/[^%s\"`?#<>|]*", l_0_15 + 1)
          end
          if l_0_48 ~= nil then
            local l_0_49 = string.sub(l_0_2, l_0_15 + #l_0_48 + 1, l_0_15 + #l_0_48 + 1)
            if l_0_47 == "\"" and 2 < l_0_14 and string.sub(l_0_2, l_0_14 - 2, l_0_14 - 2) == "\\" and l_0_49 == "\"" and string.sub(l_0_48, -1) == "\\" then
              l_0_48 = string.sub(l_0_48, 1, -2)
            elseif l_0_47 ~= "'" and l_0_47 ~= "\"" and (string.sub(l_0_48, -1) == ")" or string.find(l_0_48, "[;,]")) then
              local l_0_50 = string.match(l_0_2, "^%s*\"([^\"]+)\"") or string.match(l_0_2, "^%s*([^%s\"]+)") or ""
              local l_0_51 = string.match(l_0_50, "([^\\/]+)$") or ""
              if string.sub(l_0_51, -4) == ".exe" then
                l_0_51 = string.sub(l_0_51, 1, -5)
              end
              if l_0_51 == "powershell" or l_0_51 == "pwsh" then
                l_0_48 = l_0_11(l_0_48, l_0_49 == "?" or l_0_49 == "#")
              elseif l_0_51 ~= "curl" and l_0_51 ~= "certutil" and l_0_51 ~= "bitsadmin" then
                l_0_48 = nil
              end
            end
          end
          local l_0_53 = l_0_48 ~= nil and string.match(l_0_48, "%.(%w+)$") or nil
          if l_0_53 ~= nil and l_0_10[l_0_53] then
            l_0_7 = tostring(l_0_31) .. "." .. tostring(l_0_32) .. "." .. tostring(l_0_33) .. "." .. tostring(l_0_34)
            l_0_8 = l_0_28
          end
        end
      end
    end
  end
  if l_0_6 ~= nil and l_0_7 ~= nil then
    break
  end
end
if l_0_6 == nil and l_0_7 == nil then
  return mp.CLEAN
end
if l_0_6 ~= nil then
  bm.add_related_string("ArtexForkFetchHost", l_0_6, bm.RelatedStringBMReport)
end
if l_0_7 ~= nil then
  bm.add_related_string("ArtexForkFetchIp", l_0_7, bm.RelatedStringBMReport)
end
if l_0_8 ~= nil then
  bm.add_related_string("ArtexForkFetchIpForm", l_0_8, bm.RelatedStringBMReport)
end
TrackPidAndTechniqueBM("BM", "T1105", "ArtexForkServerTunnelFetch")
return mp.INFECTED
