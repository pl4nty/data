-- Threat: !InfrastructureShared
-- Name: 3abb30df3f1ed
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = false
if this_sigattrlog[1].matched then
  local l_0_1 = this_sigattrlog[1].utf8p1
  if l_0_1 ~= nil then
    local l_0_2 = string.lower(l_0_1)
    if not string.find(l_0_2, "\\system32\\tasks\\", 1, true) and not string.find(l_0_2, "\\syswow64\\tasks\\", 1, true) and not string.find(l_0_2, "\\windows\\tasks\\", 1, true) and (string.find(l_0_2, "\\data\\tasks\\%d+\\i%d+[\\.]") or string.find(l_0_2, "\\data\\tasks\\%d+\\i%d+$") or string.find(l_0_2, "\\data\\tasks\\%d+\\supervisor\\exploit%-%d+")) then
      l_0_0 = true
    end
  end
end
if not l_0_0 then
  local l_0_3 = {
    this_sigattrlog[2],
    this_sigattrlog[3],
    this_sigattrlog[4],
    this_sigattrlog[5],
    this_sigattrlog[6],
    this_sigattrlog[7],
    this_sigattrlog[8]
  }
  for l_0_4 = 1, 7 do
    local l_0_5 = l_0_3[l_0_4]
    if not l_0_0 and l_0_5 ~= nil and l_0_5.matched and l_0_5.utf8p1 ~= nil then
      local l_0_6 = string.lower(l_0_5.utf8p1)
      local l_0_7 = string.match(l_0_6, "\\([^\\]+)$")
      if l_0_7 ~= nil then
        local l_0_9 = l_0_7:sub(-8) == "_sec.hiv" or l_0_7:sub(-8) == "_sam.hiv" or l_0_7:sub(-8) == "_sys.hiv" or l_0_7:sub(-8) == "_lsa.hiv" or l_0_7:sub(-11) == "_system.hiv" or l_0_7:sub(-13) == "_security.hiv" or l_0_7:sub(-10) == "_cache.hiv"
        if l_0_9 and (string.find(l_0_7, "^%.?i%d+_[a-z]+%.hiv$") or string.find(l_0_7, "^%.?i%d+_[%w%._%-]+_[a-z]+%.hiv$")) then
          l_0_0 = true
        end
      end
    end
  end
end
if not l_0_0 then
  local l_0_10 = {
    this_sigattrlog[9],
    this_sigattrlog[10]
  }
  for l_0_11 = 1, 2 do
    local l_0_12 = l_0_10[l_0_11]
    if not l_0_0 and l_0_12 ~= nil and l_0_12.matched and l_0_12.utf8p1 ~= nil then
      local l_0_13 = string.lower(l_0_12.utf8p1)
      local l_0_14 = string.find(l_0_13, "\\temp\\", 1, true) or string.find(l_0_13, "\\users\\public\\", 1, true) or string.find(l_0_13, "\\programdata\\", 1, true) or string.find(l_0_13, "\\tasks\\", 1, true)
      if l_0_14 and (string.find(l_0_13, "\\i%d+_ldr%.exe$") or string.find(l_0_13, "\\tmp_i%d+_ldr%.exe$") or string.find(l_0_13, "\\i%d+_gp%.exe$") or string.find(l_0_13, "\\tmp_i%d+_gp%.exe$")) then
        l_0_0 = true
      end
    end
  end
end
if not l_0_0 then
  local l_0_15 = {
    this_sigattrlog[11],
    this_sigattrlog[12],
    this_sigattrlog[13],
    this_sigattrlog[14],
    this_sigattrlog[15],
    this_sigattrlog[16],
    this_sigattrlog[17],
    this_sigattrlog[18],
    this_sigattrlog[19],
    this_sigattrlog[20],
    this_sigattrlog[21],
    this_sigattrlog[22]
  }
  for l_0_16 = 1, 12 do
    local l_0_17 = l_0_15[l_0_16]
    if not l_0_0 and l_0_17 ~= nil and l_0_17.matched and l_0_17.utf8p1 ~= nil then
      local l_0_18 = string.lower(l_0_17.utf8p1)
      local l_0_19 = string.match(l_0_18, "\\([^\\]+)$")
      if l_0_19 ~= nil then
        local l_0_20 = string.find(l_0_19, "^arx%d+[%w_%-]*%.") or string.find(l_0_19, "^arxcmd%d+%.") or string.find(l_0_19, "^arxps_[%w_%-]+%.")
        local l_0_22 = l_0_19:sub(-5) == ".aspx" or l_0_19:sub(-4) == ".asp" or l_0_19:sub(-5) == ".ashx" or l_0_19:sub(-5) == ".asmx" or l_0_19:sub(-4) == ".jsp" or l_0_19:sub(-4) == ".php"
        if l_0_20 and l_0_22 then
          l_0_0 = true
        end
      end
    end
  end
end
if not l_0_0 and this_sigattrlog[23].matched then
  local l_0_23 = this_sigattrlog[23].utf8p1
  if l_0_23 ~= nil then
    local l_0_24 = string.lower(l_0_23)
    local l_0_25 = string.find(l_0_24, "\\temp\\", 1, true) or string.find(l_0_24, "\\tmp\\", 1, true) or string.find(l_0_24, "\\users\\public\\", 1, true) or string.find(l_0_24, "\\programdata\\", 1, true)
    local l_0_26 = string.match(l_0_24, "\\([^\\]+)$")
    if l_0_25 and l_0_26 ~= nil and (string.find(l_0_26, "^hsc_send_?%d+[%d_]*%.b64%.part%d+") or string.find(l_0_26, "^brc[%w_%-]*%.b64%.part%d+")) then
      l_0_0 = true
    end
  end
end
if not l_0_0 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1059", "AiArtexForkArtifact")
add_parents()
return mp.INFECTED
