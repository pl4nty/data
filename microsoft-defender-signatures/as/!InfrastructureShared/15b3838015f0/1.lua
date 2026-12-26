-- Threat: !InfrastructureShared
-- Name: 15b3838015f0
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
local l_0_1 = string.match(l_0_0, "([^\\]+)$") or l_0_0
local l_0_2 = {
  ["terminal64.exe"] = true,
  ["terminal.exe"] = true,
  ["metaeditor64.exe"] = true,
  ["mt5access64.exe"] = true,
  ["leishensdk.exe"] = true,
  ["leigod.exe"] = true,
  ["sunbrowser.exe"] = true,
  ["adspower global.exe"] = true,
  ["adspower.exe"] = true,
  ["utweb.exe"] = true,
  ["utorrent.exe"] = true,
  ["qbittorrent.exe"] = true,
  ["uu.exe"] = true,
  ["uuyc.exe"] = true,
  ["xunyou.exe"] = true,
  ["qiyou.exe"] = true,
  ["ninjatrader.exe"] = true,
  ["thinkorswim.exe"] = true,
  ["tradingview.exe"] = true,
  ["chrome.exe"] = true,
  ["msedge.exe"] = true,
  ["firefox.exe"] = true,
  ["browser.exe"] = true,
  ["octo browser.exe"] = true,
  ["ixbrowser.exe"] = true,
  ["wechatappex.exe"] = true,
  ["qykernel.exe"] = true,
  ["qyclient.exe"] = true,
  ["rave.exe"] = true,
  ["proxyovation.exe"] = true,
  ["kktproxy.exe"] = true,
  ["xray.exe"] = true,
  ["sing-box.exe"] = true,
  ["lcagent.exe"] = true
}
if l_0_2[l_0_1] then
  return mp.CLEAN
end
for l_0_3, l_0_4 in ipairs({
  "\\leigod",
  "\\leishen",
  "\\adspower",
  "\\metatrader",
  "\\metaquotes\\",
  "\\mt5 ",
  "\\mt4 ",
  "\\xunyou",
  "\\qiyou",
  "\\netease\\uu",
  "\\utorrent",
  "\\ninjatrader",
  "\\tradingview"
}) do
  if string.find(l_0_0, l_0_4, 1, true) then
    return mp.CLEAN
  end
end
local l_0_5 = versioning.GetOrgID()
local l_0_6 = 0
if type(l_0_5) == "string" then
  l_0_5 = l_0_5:lower()
  if l_0_5 == "26e8b179-9fbe-40fd-8f34-37cdee8c4766" or l_0_5 == "e6e2b814-cd64-4ac3-9e16-91753ff30617" or l_0_5 == "bcfa1838-fccc-4999-9d5b-5ec1ac1a4776" then
    l_0_6 = 100000
  end
end
if l_0_6 <= 0 then
  return mp.CLEAN
end
if versioning.IsSampled(l_0_6, false, false, false) ~= true then
  return mp.CLEAN
end
return mp.INFECTED
