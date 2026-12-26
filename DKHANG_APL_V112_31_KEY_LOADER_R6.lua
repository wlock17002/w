-- DKHANG Anime Pixel V112.31 | GITHUB LICENSE + UPDATED SOURCE | 8 keys | R6
-- Manual one-device registration via public GitHub device-code allowlist.
-- Client-side enforcement is best effort, NOT tamper-proof. Never send/store raw HWID.
-- Payload is encrypted on GitHub, but valid customers can extract running client code.
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local lp=Players.LocalPlayer
if not lp then warn("[DKHANG] Run in Roblox client");return end
local pg=lp:WaitForChild("PlayerGui")
local NAME="DKHANG_APL_V16497_GITHUB_KEY"
local prior=pg:FindFirstChild(NAME)
if prior then prior:Destroy() end
local PAYLOAD_URL="https://raw.githubusercontent.com/wlock17002/w/main/DKHANG_APL_V16_4_97_ENCRYPTED_PAYLOAD.txt"
-- The previous encrypted payload is still checked using the original key-derived seeds.
-- The current V112.31 source is a public repo file (not encrypted).
local LATEST_SOURCE_URL="https://raw.githubusercontent.com/wlock17002/w/main/DKHANG_APL_V112_31_SOURCE.lua"
local KEY_FILE="DKHANG_APL_V16_4_97_GITHUB_KEY.txt"
local DEVICE_BINDINGS_URL="https://raw.githubusercontent.com/wlock17002/w/main/DKHANG_APL_V16_4_97_DEVICE_BINDINGS.json"
local bit=bit32
local bx,ls,rs=bit.bxor,bit.lshift,bit.rshift
local function fnv32(s)
    local h=2166136261
    for i=1,#s do
        local v=bx(h,s:byte(i))
        local low=v%65536
        local high=math.floor(v/65536)
        h=(low*403+(((low*256+high*403)%65536)*65536))%4294967296
    end
    return h
end
local keys={
    {check={1955597056,1161872113},wrap={3359669274,1147726581,2317794830,895238143}},
    {check={3248565887,48418274},wrap={2637701153,1665590134,3180775213,511459244}},
    {check={3985201019,968503742},wrap={950011277,405271826,1383839985,818390264}},
    -- Key #4: new V112.24 license; no legacy V97 encrypted-source key.
    {check={3686270397,2456723876},wrap={0,0,0,0}},
    -- New V112.31 keys #5 and #6. Public source only, no legacy decryption keys.
    {check={2124302948,3327782245},wrap={0,0,0,0}},
    {check={2109890405,1687393216},wrap={0,0,0,0}},
    {check={2369097264,608095085},wrap={0,0,0,0}},
    {check={1980813175,3252210522},wrap={0,0,0,0}}
}
local function checkKey(key)
    key=tostring(key or ""):upper():gsub("%s+","")
    local a,b=fnv32("CHECK-0:"..key),fnv32("CHECK-1:"..key)
    for i,r in ipairs(keys) do
        if r.check[1]==a and r.check[2]==b then
            local seeds={}
            for i,salt in ipairs({"ALPHA-1:","BRAVO-2:","CHARLIE-3:","DELTA-4:"}) do
                seeds[i]=bx(r.wrap[i],fnv32(salt..key))
            end
            return true,seeds,key,i
        end
    end
    return false,nil,key
end
-- Potassium's gethwid() is executor-specific; never fall back to Roblox UserId.
-- Only a pseudonymous fingerprint is shown to the buyer. Raw HWID is not transmitted.
local function getDeviceCode()
    local getter=(type(gethwid)=="function" and gethwid) or
        (type(get_hwid)=="function" and get_hwid) or
        (type(get_hwid_v2)=="function" and get_hwid_v2)
    if not getter then
        return nil,"DELTA KHONG CUNG CAP gethwid()/get_hwid(). CAN MA MAY ON DINH DE GIU 1 KEY/1 MAY."
    end
    local ok,hwid=pcall(getter)
    if not ok or type(hwid)~="string" or #hwid<8 then
        return nil,"KHONG LAY DUOC MA MAY ON DINH TU EXECUTOR."
    end
    local one=fnv32("DKHANG-APL97-HWID-A:"..hwid)
    local two=fnv32("DKHANG-APL97-HWID-B:"..hwid)
    return string.format("DEV-%08X-%08X",one,two)
end
-- Delta-compatible HTTP transport with retries and detailed diagnostics.
local function fetchGitHub(url)
    local failures={}
    for attempt=1,3 do
        local target=url..(url:find("?",1,true) and "&" or "?").."dk_retry="..tostring(os.time()).."_"..attempt
        local methods={
            {"request",function()
                local req=request or http_request or (syn and syn.request)
                assert(type(req)=="function","request API unavailable")
                local res=req({Url=target,Method="GET"})
                assert(type(res)=="table","invalid HTTP response")
                local status=tonumber(res.StatusCode or res.Status or res.status_code)
                assert(status==200,"HTTP "..tostring(status))
                return res.Body or res.body
            end},
            {"HttpGet",function()return game:HttpGet(target)end}
        }
        for _,method in ipairs(methods) do
            local ok,body=pcall(method[2])
            if ok and type(body)=="string" and #body>0 then return body end
            failures[#failures+1]=method[1]..": "..tostring(body)
        end
        task.wait(attempt)
    end
    error("GITHUB HTTP FAILED: "..table.concat(failures," | "),2)
end
local function checkRegisteredDevice(keyIndex,device)
    -- Key #4 has been manually approved for this single pseudonymous device.
    -- This pinned binding avoids a stale Raw GitHub CDN copy of the allowlist.
    -- Other keys still follow the live GitHub allowlist.
    if keyIndex==5 then
        if device=="DEV-0F1E58C6-BEF72BC9" then return true,nil end
        return false,"KEY 5 DA GAN VOI MAY KHAC. MA MAY CUA BAN: "..device
    end
    if keyIndex==7 then
        if device=="DEV-90281CAD-5921B21A" then return true,nil end
        return false,"KEY 7 DA GAN VOI MAY KHAC. MA MAY CUA BAN: "..device
    end
    if keyIndex==4 then
        if device=="DEV-90281CAD-5921B21A" then return true,nil end
        return false,"KEY 4 DA GAN VOI MAY KHAC. MA MAY CUA BAN: "..device
    end
    -- Only the repo owner can change the allowlist; no GitHub credential is
    -- embedded in the customer loader, so first-use approval is MANUAL.
    local ok,raw=pcall(function()
        return fetchGitHub(DEVICE_BINDINGS_URL)
    end)
    if not ok or type(raw)~="string" then
        return false,"KHONG DOC DUOC DANH SACH MAY TREN GITHUB: "..tostring(raw):sub(1,220)
    end
    local parsed,db=pcall(function() return HttpService:JSONDecode(raw) end)
    if not parsed or type(db)~="table" or db.schema~=1 or type(db.bindings)~="table" then
        return false,"DANH SACH MAY KHONG HOP LE."
    end
    local linked=db.bindings[tostring(keyIndex)]
    if linked=="UNBOUND" or linked==nil then
        return false,"KEY "..keyIndex.." CHUA GAN MAY. GUI NGUOI BAN MA "..device
    end
    if linked~=device then
        return false,"KEY "..keyIndex.." DA GAN VOI MAY KHAC. MA MAY CUA BAN: "..device
    end
    return true,nil
end
local function decode64(s)
    local chars="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local m={}
    for i=1,#chars do m[chars:sub(i,i)]=i-1 end
    local out={}
    local value,bits=0,0
    for i=1,#s do
        local n=m[s:sub(i,i)]
        if n then
            value=value*64+n; bits=bits+6
            if bits>=8 then
                bits=bits-8
                out[#out+1]=string.char(math.floor(value/2^bits)%256)
                value=value%2^bits
            end
        end
    end
    return table.concat(out)
end
local function xorCipher(data,seeds)
    local x,y,z,w=seeds[1],seeds[2],seeds[3],seeds[4]
    local out={}
    local pos=1
    while pos<=#data do
        local t=bx(x,ls(x,11))
        x,y,z=y,z,w
        w=bx(w,rs(w,19),t,rs(t,8))
        for b=0,3 do
            if pos>#data then break end
            out[pos]=string.char(bx(data:byte(pos),math.floor(w/256^b)%256))
            pos=pos+1
        end
    end
    return table.concat(out)
end
local function unlzw(data)
    if #data%2~=0 then error("Truncated encrypted payload") end
    local dict={}
    for i=0,255 do dict[i]=string.char(i) end
    local hi,lo=data:byte(1,2)
    if not hi then error("Empty data") end
    local prev=dict[hi*256+lo]
    if not prev then error("Bad key / source") end
    local index=256
    local output={prev}
    local n=2
    while n<#data do
        local a,b=data:byte(n+1,n+2)
        n=n+2
        local code=a*256+b
        local entry=dict[code]
        if not entry and code==index then entry=prev..prev:sub(1,1) end
        if not entry then error("Source decode failed") end
        output[#output+1]=entry
        if index<65535 then dict[index]=prev..entry:sub(1,1);index=index+1 end
        prev=entry
    end
    return table.concat(output)
end
local gui=Instance.new("ScreenGui")
gui.Name=NAME;gui.ResetOnSpawn=false;gui.IgnoreGuiInset=true;gui.DisplayOrder=210000;gui.Parent=pg
local panel=Instance.new("Frame")
panel.Size=UDim2.fromOffset(450,305)
panel.Position=UDim2.fromScale(.5,.5);panel.AnchorPoint=Vector2.new(.5,.5)
panel.BackgroundColor3=Color3.fromRGB(26,21,39);panel.BorderSizePixel=0;panel.Parent=gui
local corner=Instance.new("UICorner");corner.CornerRadius=UDim.new(0,11);corner.Parent=panel
local stroke=Instance.new("UIStroke");stroke.Color=Color3.fromRGB(120,95,215);stroke.Thickness=2;stroke.Parent=panel
local function lbl(content,y,h,size,color)
    local obj=Instance.new("TextLabel");obj.Text=content;obj.BackgroundTransparency=1
    obj.Size=UDim2.new(1,-36,0,h);obj.Position=UDim2.fromOffset(18,y)
    obj.TextColor3=color;obj.Font=Enum.Font.GothamBold
    obj.TextSize=size;obj.TextWrapped=true;obj.Parent=panel
    return obj
end
lbl("DKHANG | APL V112.31 KEY R6",20,31,18,Color3.fromRGB(255,212,91))
lbl("1 KEY / 1 MAY • GITHUB • CAN DANG KY MA MAY",63,22,12,Color3.fromRGB(190,185,207))
local entry=Instance.new("TextBox");entry.Size=UDim2.new(1,-42,0,44);entry.Position=UDim2.fromOffset(21,96)
entry.ClearTextOnFocus=false;entry.Text="";entry.PlaceholderText="DK-XXXXX-XXXXX-XXXXX-XXXXX"
entry.BackgroundColor3=Color3.fromRGB(44,40,62);entry.BorderSizePixel=0
entry.TextColor3=Color3.new(1,1,1);entry.PlaceholderColor3=Color3.fromRGB(160,155,180)
entry.Font=Enum.Font.Gotham;entry.TextSize=14;entry.Parent=panel
local ec=Instance.new("UICorner");ec.CornerRadius=UDim.new(0,6);ec.Parent=entry
if type(isfile)=="function" and type(readfile)=="function" then
    local ok,existing=pcall(function()if isfile(KEY_FILE)then return readfile(KEY_FILE)end end)
    if ok and type(existing)=="string" then entry.Text=existing end
end
local activate=Instance.new("TextButton");activate.Size=UDim2.new(1,-42,0,47);activate.Position=UDim2.fromOffset(21,158)
activate.Text="KICH HOAT & CHAY";activate.TextColor3=Color3.new(1,1,1);activate.TextSize=14
activate.Font=Enum.Font.GothamBold;activate.BackgroundColor3=Color3.fromRGB(45,170,110)
activate.BorderSizePixel=0;activate.Parent=panel
local ac=Instance.new("UICorner");ac.CornerRadius=UDim.new(0,6);ac.Parent=activate
local notice=lbl("Nhap key de xem ma DEV, gui nguoi ban dang ky 1 may.",220,68,12,Color3.fromRGB(190,177,197))
local x=Instance.new("TextButton");x.Size=UDim2.fromOffset(28,28);x.Position=UDim2.new(1,-40,0,12)
x.BackgroundColor3=Color3.fromRGB(109,61,80);x.Text="X";x.TextSize=14;x.Font=Enum.Font.GothamBold
x.TextColor3=Color3.new(1,1,1);x.Parent=panel
Instance.new("UICorner",x).CornerRadius=UDim.new(0,6)
x.Activated:Connect(function()gui:Destroy()end)
local busy=false
local function start()
    if busy then return end
    local good,seeds,key,keyIndex=checkKey(entry.Text)
    if not good then notice.Text="KEY KHONG HOP LE (LOADER R6)";notice.TextColor3=Color3.fromRGB(250,130,130);return end
    busy=true;activate.Text="DANG TAI SCRIPT..."
    notice.Text="Key hop le, dang xac thuc va tai source moi tu GitHub..."
    notice.TextColor3=Color3.fromRGB(150,232,170)
    task.spawn(function()
        local ok,err=pcall(function()
            local device,deviceErr=getDeviceCode()
            if not device then error(deviceErr) end
            print("[DKHANG APL] Key",keyIndex,"Ma may (khong phai HWID goc):",device)
            local permitted,denied=checkRegisteredDevice(keyIndex,device)
            if not permitted then error(denied) end
            -- Original three keys still validate against their legacy encrypted payload.
            -- The new key #4 is issued for public V112.24 source only.
            if keyIndex<=3 then
                local encrypted=fetchGitHub(PAYLOAD_URL)
                if type(encrypted)~="string" or #encrypted<100000 then error("Cannot download payload from GitHub") end
                local packed=decode64(encrypted)
                local legacySource=unlzw(xorCipher(packed,seeds))
                if #legacySource<1000000 or not legacySource:find("APL V16.4.97",1,true) or not legacySource:find("installLocalPlayerPreviewV70()",1,true) then
                    error("Invalid licensed payload")
                end
            end
            -- Latest update is public plaintext; the existing key/device authorization remains.
            local source=fetchGitHub(LATEST_SOURCE_URL.."?v=11231")
            if type(source)~="string" or #source<1300000 or
                not source:find("-- APL V16.4.112.31 |",1,true) or
                not source:find("SCRIPT BY DKHANG",1,true) or
                not source:find("installLocalPlayerPreviewV70()",1,true) then
                error("Invalid or outdated V112.31 source")
            end
            local fn,compileErr=loadstring(source)
            if type(fn)~="function" then error(tostring(compileErr or "Cannot compile APL source")) end
            if type(writefile)=="function" then pcall(function()writefile(KEY_FILE,key)end)end
            fn()
        end)
        if ok then
            if gui.Parent then gui:Destroy() end
            print("[DKHANG APL] Key va ma may khop; V112.31 started. No Cloudflare.")
        else
            if gui.Parent then
                notice.Text="LOI: "..tostring(err):sub(1,150)
                notice.TextColor3=Color3.fromRGB(255,130,130)
                activate.Text="THU LAI"
            end
            busy=false
            warn("[DKHANG APL GitHub-only]",err)
        end
    end)
end
activate.Activated:Connect(start)
entry.FocusLost:Connect(function(enter)if enter then start()end end)
