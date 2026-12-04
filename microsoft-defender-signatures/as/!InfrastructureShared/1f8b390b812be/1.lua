-- Threat: !InfrastructureShared
-- Name: 1f8b390b812be
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = bm.get_imagepath()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = bm.get_current_process_startup_info()
if l_0_1 == nil or l_0_1.command_line == nil or #l_0_1.command_line < 24 then
  return mp.CLEAN
end
local l_0_3 = l_0_0:sub(-3) == "/sh" or l_0_0:sub(-5) == "/dash" or l_0_0:sub(-5) == "/bash" or l_0_0:sub(-4) == "/ash" or l_0_0:sub(-4) == "/zsh" or l_0_0:sub(-4) == "/ksh"
if not l_0_3 then
  return mp.CLEAN
end
local l_0_4 = l_0_1.command_line
if not string.find(l_0_4, "base64", 1, true) then
  return mp.CLEAN
end

local function l_0_5(l_1_0)
  if l_1_0 == nil or #l_1_0 < 8 then
    return false
  end
  local l_1_2 = string.sub(l_1_0, 1, 5) == "/tmp/" or string.sub(l_1_0, 1, 9) == "/var/tmp/" or string.sub(l_1_0, 1, 9) == "/dev/shm/"
  if not l_1_2 then
    return false
  end
  return l_1_0:sub(-3) == ".sh" or l_1_0:sub(-3) == ".py" or l_1_0:sub(-3) == ".pl" or l_1_0:sub(-4) == ".php"
end

local l_0_6 = string.gsub(l_0_4, "[0-9]?>&[0-9]", " ")
local l_0_7 = false
for l_0_8 in string.gmatch(l_0_6, "[^;&\r\n]+") do
  if not l_0_7 and string.find(l_0_8, "base64", 1, true) ~= nil then
    local l_0_10 = string.find(l_0_8, "base64%s+%-[a-zA-Z]*[dD]") ~= nil or string.find(l_0_8, "base64%s+%-%-decode") ~= nil
    local l_0_11 = false
    if not l_0_10 then
      for l_0_12 in string.gmatch(l_0_8, "[A-Za-z0-9%+/]+%=?%=?") do
        if 64 <= #l_0_12 then
          l_0_11 = true
        end
      end
    end
    if l_0_10 or l_0_11 then
      local l_0_13 = false
      for l_0_14 in string.gmatch(l_0_8, ">%s*[\"']?(/[^%s\"';|&<>]+)") do
        if l_0_5(l_0_14) then
          l_0_13 = true
        end
      end
      if not l_0_13 then
        local l_0_15 = " " .. l_0_8
        for l_0_16 in string.gmatch(l_0_15, "[%s|;/]tee%s+%-[a-zA-Z]+%s+[\"']?(/[^%s\"';|&<>]+)") do
          if l_0_5(l_0_16) then
            l_0_13 = true
          end
        end
        for l_0_17 in string.gmatch(l_0_15, "[%s|;/]tee%s+[\"']?(/[^%s\"';|&<>]+)") do
          if l_0_5(l_0_17) then
            l_0_13 = true
          end
        end
      end
      if l_0_13 then
        l_0_7 = true
      end
    end
  end
end
if not l_0_7 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1027", "AiWebWorkerB64Stage")
add_parents()
return mp.INFECTED
