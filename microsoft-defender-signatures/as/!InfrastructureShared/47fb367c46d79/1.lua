-- Threat: !InfrastructureShared
-- Name: 47fb367c46d79
-- Type: 21
-- Includes: WebContainment

for l_0_0, l_0_1 in ipairs({
  this_sigattrlog[1] or false,
  this_sigattrlog[2] or false,
  this_sigattrlog[3] or false,
  this_sigattrlog[4] or false,
  this_sigattrlog[5] or false,
  this_sigattrlog[6] or false
}) do
  if l_0_1 and l_0_1.matched and l_0_1.utf8p1 then
    local l_0_2 = "BM:" .. tostring(l_0_1.utf8p2) .. ":" .. l_0_1.utf8p1
    Infrastructure_RecordWebContainmentSeed({l_0_2})
  end
end
for l_0_3, l_0_4 in ipairs({
  this_sigattrlog[7] or false,
  this_sigattrlog[8] or false,
  this_sigattrlog[9] or false,
  this_sigattrlog[10] or false,
  this_sigattrlog[11] or false,
  this_sigattrlog[12] or false,
  this_sigattrlog[13] or false,
  this_sigattrlog[14] or false,
  this_sigattrlog[15] or false,
  this_sigattrlog[16] or false
}) do
  if l_0_4 and l_0_4.matched and type(l_0_4.utf8p2) == "string" then
    local l_0_6 = l_0_4.utf8p1 == "BM_BLOCKPROCESSCREATE" and "THREAT" or l_0_4.utf8p1 == "CmdLowfi" and "LOWFI"
    if l_0_6 then
      local l_0_7 = l_0_4.utf8p2:match("^name=([^;]+)") or l_0_4.utf8p2:match("^([^;]+)")
      if l_0_7 then
        Infrastructure_RecordWebContainmentSeed({
          "BM:" .. l_0_6 .. ":" .. l_0_7
        }, nil, true)
      end
    end
  end
end
for l_0_8, l_0_9 in ipairs({
  this_sigattrlog[17] or false,
  this_sigattrlog[18] or false,
  this_sigattrlog[19] or false,
  this_sigattrlog[20] or false,
  this_sigattrlog[21] or false,
  this_sigattrlog[22] or false
}) do
  if l_0_9 and l_0_9.matched and type(l_0_9.utf8p1) == "string" then
    local l_0_11 = l_0_9.utf8p2 == "INFECTED" and "THREAT" or l_0_9.utf8p2 == "LOFI" and "LOWFI"
    if l_0_11 then
      Infrastructure_RecordWebContainmentSeed({
        "BM:" .. l_0_11 .. ":" .. l_0_9.utf8p1
      }, nil, true)
    end
  end
end
return mp.CLEAN
