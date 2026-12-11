-- Threat: !InfrastructureShared
-- Name: e7b3bce1a91f
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

-- Fallback: decompiled by unluac-rs, not verified against the original bytecode

local r0_0 = bm.get_imagepath()
if r0_0 ~= nil and r0_0 ~= "" then
  local r0_1 = bm.get_current_process_startup_info()
  if r0_1 ~= nil and r0_1.command_line ~= nil and not (#r0_1.command_line < 12) then
    local r0_2 = r0_0:sub(-3)
    r0_2 = r0_2 == "/sh"
      or r0_0:sub(-5) == "/dash"
      or r0_0:sub(-5) == "/bash"
      or r0_0:sub(-4) == "/ash"
      or r0_0:sub(-4) == "/zsh"
      or r0_0:sub(-4) == "/ksh"
    local r0_3 = r0_0:sub(-4)
    r0_3 = r0_3 == "/cat"
      or r0_0:sub(-5) == "/head"
      or r0_0:sub(-5) == "/tail"
      or r0_0:sub(-5) == "/less"
      or r0_0:sub(-5) == "/grep"
      or r0_0:sub(-3) == "/dd"
      or r0_0:sub(-3) == "/cp"
      or r0_0:sub(-7) == "/base64"
    if not r0_2 and not r0_3 then
      return mp.CLEAN
    end
    local r0_4 = false
    for r0_5 in string.gmatch(r0_1.command_line, "[^;|&\r\n]+") do
      if not r0_4 then
        local r0_6 = " " .. string.gsub(r0_5, "[%(%)]", " ") .. " "
        local r0_7 = string.gsub(r0_6, '>+[ \t]*"[^"]+"', " ")
        r0_7 = string.gsub(r0_7, ">+[ \t]*'[^']+'", " ")
        r0_7 = string.gsub(r0_7, ">+[ \t]*[^%s\"'<>]+", " ")
        local r0_8 = string.find
        local r0_9 = r0_7
        r0_8 = r0_8(r0_9, "[%s\"'=<]/etc/shadow[%s\"'<>]")
        r0_8 = r0_8 ~= nil
          or string.find(r0_7, "[%s\"'=<]/etc/gshadow[%s\"'<>]") ~= nil
          or string.find(r0_7, "[%s\"'=<]/[^%s\"'<>]*%.pgpass[%s\"'<>]") ~= nil
        if r0_8 then
          local r0_10 = r0_3
            or string.find(r0_7, "[%s\"'/]cat[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]head[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]tail[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]less[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]grep[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]dd[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]cp[%s<]") ~= nil
            or string.find(r0_7, "[%s\"'/]base64[%s<]") ~= nil
          if r0_10 then
            r0_4 = true
          end
        end
      end
    end
    if r0_4 then
      TrackPidAndTechniqueBM("BM", "T1003.008", "AiPostgresCredRead")
      add_parents()
      return mp.INFECTED
    end
    return mp.CLEAN
  end
  return mp.CLEAN
end
return mp.CLEAN
