-- Threat: !InfrastructureShared
-- Name: 2d418feaca07
-- Type: 21

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

if this_sigattrlog == nil then
  return mp.CLEAN
end
local r0_0 = this_sigattrlog[1]
local r0_1 = this_sigattrlog[2]
if r0_0 ~= nil and r0_1 ~= nil then
  if r0_0.matched and r0_1.matched then
    local r0_2, r0_3, r0_4, r0_5, r0_6 = 22, 20, 2, 44, 19000

    local function r0_7(p1_0, p1_1)
      local r1_0, r1_1 = string.byte(p1_0, p1_1, p1_1 + 1)
      if r1_1 == nil then
        return nil
      end
      return r1_0 * 256 + r1_1
    end

    local function r0_8(p2_0, p2_1)
      local r2_0, r2_1, r2_2 = string.byte(p2_0, p2_1, p2_1 + 2)
      if r2_2 == nil then
        return nil
      end
      return r2_0 * 65536 + r2_1 * 256 + r2_2
    end

    local function r0_9(p3_0)
      local r3_0 = #p3_0
      r3_0 = r3_0 > 65536 and 65536 or r3_0
      local r3_1 = {}
      local r3_2 = 1
      while r3_2 + 4 <= r3_0 do
        local r3_3, r3_4, r3_5 = string.byte(p3_0, r3_2, r3_2 + 2)
        local r3_6 = r0_7(p3_0, r3_2 + 3)
        if r3_4 ~= 3 or r3_5 > 3 or r3_6 == 0 or r3_6 > 16384 then
          return nil
        end
        local r3_7 = r3_2 + 5
        local r3_8 = r3_7 + r3_6 - 1
        if r3_3 == r0_2 then
          local r3_9 = r3_8
          if r3_0 < r3_9 then
            r3_9 = r3_0
          end
          r3_1[#r3_1 + 1] = string.sub(p3_0, r3_7, r3_9)
        else
          local r3_10 = r3_3 == r0_3 and r3_6 == 1 and string.byte(p3_0, r3_7) == 1
          if not r3_10 then
            break
          end
        end
        if r3_0 <= r3_8 then
          break
        end
        r3_2 = r3_8 + 1
      end
      return table.concat(r3_1)
    end

    local r0_10 = nri.GetRawResponseBlob()
    if r0_10 == nil then
      return mp.CLEAN
    end
    local r0_11 = r0_9(r0_10)
    if r0_11 ~= nil and not (#r0_11 < 39) then
      local r0_12 = string.byte(r0_11, 1)
      local r0_13 = r0_7(r0_11, 5)
      if r0_12 == r0_4 and r0_13 == 771 then
        local r0_14 = string.char(207, 33, 173, 116, 229, 154, 97, 17, 190, 29, 140, 2, 30, 101, 184,
          145, 194, 162, 17, 22, 122, 187, 140, 94, 7, 158, 9, 226, 200, 168, 51, 156)
        if string.sub(r0_11, 7, 38) == r0_14 then
          local r0_15 = r0_8(r0_11, 2)
          local r0_16 = string.byte(r0_11, 39)
          if r0_16 > 32 then
            return mp.CLEAN
          end
          local r0_17 = 40 + r0_16
          local r0_18 = r0_17 + 2
          local r0_19 = r0_18 + 1
          local r0_20 = r0_19 + 2
          local r0_21 = r0_20 - 1
          if #r0_11 < r0_21 then
            return mp.CLEAN
          end
          if string.byte(r0_11, r0_18) == 0 then
            local r0_22 = r0_7(r0_11, r0_19)
            local r0_23 = r0_20 + r0_22 - 1
            local r0_24 = 4 + r0_15
            if not (r0_22 < 6) and r0_23 == r0_24 then
              local r0_25 = nil
              while r0_20 + 3 <= r0_23 do
                local r0_26 = r0_20 + 3
                if #r0_11 < r0_26 then
                  return mp.CLEAN
                end
                local r0_27 = r0_7(r0_11, r0_20)
                local r0_28 = r0_7
                r0_28 = r0_28(r0_11, r0_20 + 2)
                local r0_29 = r0_20 + 4
                local r0_30 = r0_29 + r0_28 - 1
                if r0_23 < r0_30 then
                  return mp.CLEAN
                end
                if r0_27 == r0_5 then
                  local r0_31 = r0_7
                  r0_31 = r0_31(r0_11, r0_29)
                  if r0_31 == nil or r0_31 <= r0_6 then
                    return mp.CLEAN
                  end
                  if r0_28 == r0_31 + 2 then
                    local r0_32 = {}
                    r0_32.hrr_cookie_length = r0_31
                    r0_32.hrr_cookie_extension_length = r0_28
                    r0_32.hrr_handshake_length = r0_15
                    r0_32.hrr_captured_response_bytes = #r0_10
                    local r0_33 = tostring
                    local r0_34 = #r0_11 >= r0_30
                    r0_33 = r0_33(r0_34)
                    r0_32.hrr_cookie_payload_complete = r0_33
                    r0_25 = r0_32
                    break
                  end
                  return mp.CLEAN
                end
                r0_20 = r0_30 + 1
              end
              if r0_25 == nil then
                return mp.CLEAN
              end
              nri.AddTelemetry(0, r0_25)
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
