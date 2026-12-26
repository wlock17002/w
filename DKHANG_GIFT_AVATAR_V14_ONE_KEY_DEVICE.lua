-- DKHANG GIFT AVATAR V14 | ONE KEY / ONE DEVICE | GITHUB
-- Client-side protection only; key and HWID check cannot prevent source extraction.
local __licenseFile = "DKHANG_GIFT_V14_LICENSE.txt"
local __salt = "DKHANG-GIFT-V14-8DFFCA296ABDB38F87:"
local __hashes = {1166031942,3674020661,2842688640}
local __pinnedDevice = "DEV-90281CAD-5921B21A"

local __Players = game:GetService("Players")
local __UIS = game:GetService("UserInputService")
local __lp = __Players.LocalPlayer
if not __lp then warn("[DKHANG] Run on Roblox client"); return end
local __pg = __lp:WaitForChild("PlayerGui")

local function __fnv(s)
    local h=2166136261
    for i=1,#s do
        local x=bit32.bxor(h,s:byte(i))
        local l,r=x%65536,math.floor(x/65536)
        h=(l*403+((l*256+r*403)%65536)*65536)%4294967296
    end
    return h
end
local function __keyOK(key)
    key=tostring(key or ""):upper():gsub("%s+","")
    return __fnv(__salt.."K0:"..key)==__hashes[1]
       and __fnv(__salt.."K1:"..key)==__hashes[2]
       and __fnv(__salt.."K2:"..key)==__hashes[3]
end
local function __device()
    local f=(type(gethwid)=="function" and gethwid)
      or (type(get_hwid)=="function" and get_hwid)
      or (type(get_hwid_v2)=="function" and get_hwid_v2)
    if f then
        local ok,s=pcall(f)
        if ok and type(s)=="string" and #s>=8 then
            return string.format("DEV-%08X-%08X",__fnv("DKHANG-APL97-HWID-A:"..s),__fnv("DKHANG-APL97-HWID-B:"..s)),"HWID"
        end
    end
    local ok,s=pcall(function()return game:GetService("RbxAnalyticsService"):GetClientId()end)
    if ok and type(s)=="string" and #s>=8 then
        return string.format("CID-%08X-%08X",__fnv("DKHANG-GIFT-V14-CLIENT-A:"..s),__fnv("DKHANG-GIFT-V14-CLIENT-B:"..s)),"ClientId"
    end
    return nil,"Không lấy được mã máy"
end
local __code,__method=__device()
local function __check(key)
    if not __keyOK(key) then return false,"Key không hợp lệ." end
    if not __code then return false,__method end
    if __code~=__pinnedDevice then return false,"Key đã khóa cho máy khác. Mã máy: "..__code end
    return true,"OK"
end

local function __runPayload()
-- BEGIN ORIGINAL V14 GIFT + AVATAR
-- DK HANG + BF FAKE AVATAR V13 | V14 WINTER 2026 + ULTIMATE GIFT SUPPORT
-- Modules: (1) dkhang_script_MENU_FIXED.lua, (2) BF_Fake_Avatar_V13_Skill_Skin_Lock.lua
-- Integrated menu: dkhang contains an Avatar button; Avatar opens by K.
-- Original gift menu uses configured hotkey (default RightShift); K reserved for Avatar.
-- Client-side cosmetic/gift preview only: does NOT grant real items, Robux, or gifts.
-- Both full module implementations are embedded below; no HTTP, no loadstring.

local mergedEnv = _G
if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then mergedEnv = env end
end
-- V14 uses a new guard so the updated gift catalog loads even after V13 ran.
-- Hide the old panels; the avatar V13 module has its own proper stop/cleanup.
local previousBridge = mergedEnv["DKHANG_GIFT_AVATAR_V13_COMBINED"]
if type(previousBridge) == "table" then
    if type(previousBridge.setGiftVisible) == "function" then
        pcall(previousBridge.setGiftVisible, false)
    end
    if type(previousBridge.hideAvatar) == "function" then
        pcall(previousBridge.hideAvatar)
    end
end
local MERGE_KEY = "DKHANG_GIFT_AVATAR_V14_WINTER_ULTIMATE"
local existing = mergedEnv[MERGE_KEY]
if type(existing) == "table" then
    warn("[Combined] Da chay truoc do; khong tao them GUI / vong lap trung lap.")
    if type(existing.setGiftVisible) == "function" then
        pcall(existing.setGiftVisible, true)
    end
    return
end
local mergedBridge = {}
mergedEnv[MERGE_KEY] = mergedBridge

-- Gift module initialization is isolated from avatar initialization.
local function startGiftModule()
--// COMBINED AUTO GIFT, PERM FAKE & 3-WAY ROBLOX PLUS TOGGLE SYSTEM (FINAL FULL SCRIPT)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local playerName = player.Name
local playerDisplayName = player.DisplayName
local camera = Workspace.CurrentCamera

--------------------------------------------------
-- HỆ THỐNG LƯU TRỮ CẤU HÌNH (CONFIG FILE)
-------------------------------------------------- 
local CONFIG_FILE_NAME = "GrayVisual_Config.json"

local configData = {
    currentRobux = 50,
    selectedItemsMap = { ["Rocket"] = true },
    fakeOwnerEnabled = false,
    plusMode = "RobloxPlus",
    giftNoteText = "Chúc bạn chơi game vui vẻ!",
    isMainUIVisible = true,
    toggleKeyName = "RightShift"
}

local function saveConfig()
    pcall(function()
        if writefile then
            local encoded = HttpService:JSONEncode(configData)
            writefile(CONFIG_FILE_NAME, encoded)
        end
    end)
end

local function loadConfig()
    pcall(function()
        if readfile and isfile and isfile(CONFIG_FILE_NAME) then
            local content = readfile(CONFIG_FILE_NAME)
            local decoded = HttpService:JSONDecode(content)
            if decoded then
                if decoded.currentRobux then configData.currentRobux = decoded.currentRobux end
                if decoded.selectedItemsMap then configData.selectedItemsMap = decoded.selectedItemsMap end
                if decoded.fakeOwnerEnabled ~= nil then configData.fakeOwnerEnabled = decoded.fakeOwnerEnabled end
                if decoded.plusMode then configData.plusMode = decoded.plusMode end
                if decoded.giftNoteText then configData.giftNoteText = decoded.giftNoteText end
                if decoded.isMainUIVisible ~= nil then configData.isMainUIVisible = decoded.isMainUIVisible end
                if decoded.toggleKeyName then 
                    local success, keyCode = pcall(function()
                        return Enum.KeyCode[decoded.toggleKeyName]
                    end)
                    if success and keyCode then
                        configData.toggleKeyName = decoded.toggleKeyName
                    end
                end
            end
        end
    end)
end

loadConfig()
-- Always show the panel at startup even if a previous session saved it hidden.
configData.isMainUIVisible = true

--------------------------------------------------
-- CẤU HÌNH BIẾN TOÀN CỤC & TỶ LỆ 1:1 CHUẨN XÁC
--------------------------------------------------
local fakeOwnerEnabled = configData.fakeOwnerEnabled 
local plusMode = configData.plusMode 
local selectedItemsMap = configData.selectedItemsMap 
local currentRobux = configData.currentRobux
local giftNoteText = configData.giftNoteText
local toggleKey = Enum.KeyCode[configData.toggleKeyName] or Enum.KeyCode.RightShift
-- Reserve K exclusively for Avatar V13; avoid double-toggle from an old gift config.
if toggleKey == Enum.KeyCode.K then
    toggleKey = Enum.KeyCode.RightShift
    configData.toggleKeyName = "RightShift"
    saveConfig()
end

local OWNED_IMAGE_ID = "rbxassetid://95810550268721" 
local PLUS_ICON_ASSET = "rbxassetid://96613751830024"

local AllItemsList = {
    "Rocket", "Spin", "Smoke", "Bomb", "Spike", "Flame", "Eagle", "Ice", "Sand", 
    "Dark", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Buddha", "Quake", 
    "Love", "Spider", "Sound", "Phoenix", "Portal", "Lightning", "Pain", "Blizzard", 
    "Gravity", "Mammoth", "T-Rex", "Dough", "Venom", "Shadow", "Control", "Spirit", 
    "Dragon", "Kitsune", "Tiger", "Yeti", "Gas", "Creation", "Blade",
    "2x Drop Chance", "2x Money", "2x Mastery", "2x Boss Drops", 
    "+1 Fruit Storage", "Fast Boats", "Dark Blade", "Fruit Notifier", "Refund Points","Magnet","x10 Chromatic Magnet 2026 Box","x3 Chromatic Magnet 2026 Box", "x1 Chromatic Magnet 2026 Box", "Soulfire Bundle",
    -- NEW Blox Fruits 2026 shop gifts (old Chromatic Magnet choices preserved)
    "x1 Chromatic Winter 2026 Box", "x3 Chromatic Winter 2026 Box",
    "x10 Chromatic Winter 2026 Box", "2026 Ultimate Bundle"
}

--------------------------------------------------
-- HỆ THỐNG XỬ LÝ KÍCH THƯỚC & TỰ ĐỘNG SCALE ẢNH (OWNED)
--------------------------------------------------
local function processCard(topInfo)
    pcall(function()
        local cardButton = topInfo.Parent and topInfo.Parent.Parent
        local titleObj = topInfo:FindFirstChild("Title")
        local fruitNameObj = titleObj and titleObj:FindFirstChild("FruitName")
        local priceObj = topInfo:FindFirstChild("Price")

        if fruitNameObj and priceObj and fruitNameObj:IsA("TextLabel") and priceObj:IsA("TextLabel") then
            local fruitName = fruitNameObj.Text:gsub("^%s+", ""):gsub("%s+$", "")
            local ownedImg = topInfo:FindFirstChild("CustomOwnedImage")
            
            local infoWrapper = topInfo:FindFirstChild("InfoWrapper")
            local descContainer = infoWrapper and infoWrapper:FindFirstChild("DescriptionContainer")
            local descObj = descContainer and descContainer:FindFirstChild("Description")

            if fakeOwnerEnabled and selectedItemsMap[fruitName] then
                priceObj.Visible = false

                if not ownedImg then
                    ownedImg = Instance.new("ImageLabel")
                    ownedImg.Name = "CustomOwnedImage"
                    ownedImg.BackgroundTransparency = 1
                    ownedImg.AnchorPoint = priceObj.AnchorPoint
                    ownedImg.ScaleType = Enum.ScaleType.Fit
                    ownedImg.ZIndex = priceObj.ZIndex + 1
                    ownedImg.Parent = topInfo
                end

                local isExpanded = false
                if cardButton and cardButton.Parent and cardButton.Parent:IsA("Frame") then
                    if cardButton.Parent.AbsoluteSize.Y > 120 then
                        isExpanded = true
                    end
                end

                local cardScaleFactor = cardButton and (cardButton.AbsoluteSize.Y / 100) or 1
                cardScaleFactor = math.clamp(cardScaleFactor, 0.8, 2.5)

                if isExpanded then
                    ownedImg.Size = UDim2.fromOffset(math.floor(100 * cardScaleFactor), math.floor(24 * cardScaleFactor))
                    ownedImg.Position = priceObj.Position + UDim2.new(0, math.floor(-15 * cardScaleFactor), 0, math.floor(22 * cardScaleFactor))
                    if descObj then descObj.Visible = false end
                else
                    ownedImg.Size = UDim2.fromOffset(math.floor(130 * cardScaleFactor), math.floor(32 * cardScaleFactor))
                    ownedImg.Position = priceObj.Position + UDim2.new(0, math.floor(-20 * cardScaleFactor), 0, math.floor(12 * cardScaleFactor))
                    if descObj then descObj.Visible = true end
                end

                ownedImg.Image = OWNED_IMAGE_ID
                ownedImg.Visible = true
            else
                priceObj.Visible = true
                if ownedImg then ownedImg.Visible = false end
                if descObj then descObj.Visible = true end
            end
        end
    end)
end

task.spawn(function()
    while true do
        task.wait(0.01)
        pcall(function()
            local fruitShopDealer = playerGui:FindFirstChild("FruitShopAndDealer")
            if not fruitShopDealer then return end

            for _, card in ipairs(fruitShopDealer:GetDescendants()) do
                local topInfo = card:FindFirstChild("TopInfo") or (card.Name == "TopInfo" and card)
                if topInfo then
                    processCard(topInfo)
                end
            end
        end)
    end
end)

--------------------------------------------------
-- SCRIPT HOÀN CHỈNH: FAKE OWNER PERM & XÓA TOOLTIP
--------------------------------------------------
RunService.RenderStepped:Connect(function()
    pcall(function()
        if not fakeOwnerEnabled then return end

        local fruitShopDealer = playerGui:FindFirstChild("FruitShopAndDealer")
        if not fruitShopDealer then return end

        -- Khóa kết nối đổi chữ của game 1 lần duy nhất
        if not fruitShopDealer:FindFirstChild("ConnectedByMe") then
            local tag = Instance.new("BoolValue")
            tag.Name = "ConnectedByMe"
            tag.Parent = fruitShopDealer

            for _, desc in ipairs(fruitShopDealer:GetDescendants()) do
                if desc.Name == "PermPurchaseButton" or desc.Name == "ToolTip" then
                    for _, subChild in ipairs(desc:GetDescendants()) do
                        if subChild:IsA("TextLabel") or subChild:IsA("TextButton") then
                            if getconnections then
                                local connections = getconnections(subChild:GetPropertyChangedSignal("Text"))
                                for _, conn in ipairs(connections) do
                                    conn:Disable()
                                end
                            end
                        end
                    end
                end
            end
        end

        -- Quét qua các khung item trái cây trong shop
        for _, itemFrame in ipairs(fruitShopDealer:GetDescendants()) do
            local fruitName = nil
            
            -- Lấy tên trái cây từ khung
            local fruitNameObj = itemFrame:FindFirstChild("FruitName", true) or (itemFrame:FindFirstChild("Title") and itemFrame.Title:FindFirstChild("FruitName"))
            if fruitNameObj and fruitNameObj:IsA("TextLabel") then
                fruitName = fruitNameObj.Text:gsub("^%s+", ""):gsub("%s+$", "")
            end

            -- Chỉ xử lý nếu trái cây này ĐÃ ĐƯỢC CHỌN ở cột 2 (selectedItemsMap)
            if fruitName and selectedItemsMap and selectedItemsMap[fruitName] == true then
                local permBtn = itemFrame:FindFirstChild("PermPurchaseButton", true)
                if permBtn then
                    -- 1. Xóa sạch chữ của "ToolTip" nằm trên nút đi
                    local toolTipObj = permBtn:FindFirstChild("ToolTip")
                    if toolTipObj and (toolTipObj:IsA("TextLabel") or toolTipObj:IsA("TextButton")) then
                        toolTipObj.Text = ""
                    end

                    -- 2. Đổi nhãn chữ trong nút mua thành "Equip"
                    for _, subChild in ipairs(permBtn:GetDescendants()) do
                        if subChild:IsA("TextLabel") or subChild:IsA("TextButton") then
                            -- Không đụng đến ToolTip vì đã xử lý ở trên
                            if subChild.Name ~= "ToolTip" then
                                local txt = subChild.Text
                                if txt:find("") or txt:lower():find("buy") or txt:lower():find("robux") or txt:find("%$") or txt == "Equip" or txt == "" then
                                    subChild.Text = "Equip"
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end)
--------------------------------------------------
-- ICON TRONG LEADERBOARD
--------------------------------------------------
local plusTracked = setmetatable({}, {__mode = "k"})
local plusConnections = {}

local function clearPlusBadges()
    pcall(function()
        for _, v in ipairs(CoreGui:GetDescendants()) do
            if v.Name == "RobloxPlusBadge" then
                v:Destroy()
            end
        end
    end)
    for _, conn in ipairs(plusConnections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(plusConnections)
    table.clear(plusTracked)
end

local function addPlusBadge(label)
    if plusMode ~= "RobloxPlus" then return end
    if plusTracked[label] then return end

    local parent = label.Parent
    if not parent then return end

    if parent:FindFirstChild("RobloxPlusBadge") then
        plusTracked[label] = true
        return
    end

    plusTracked[label] = true

    local img = Instance.new("ImageLabel")
    img.Name = "RobloxPlusBadge"
    img.BackgroundTransparency = 1
    img.Image = PLUS_ICON_ASSET
    img.Size = UDim2.new(0, 35, 0, 35)
    img.ScaleType = Enum.ScaleType.Fit
    img.AnchorPoint = Vector2.new(0, 0.5)
    img.Position = UDim2.new(0, label.Position.X.Offset - 36, 0.5, 0)
    img.ZIndex = (label.ZIndex or 1) + 1
    img.Parent = parent

    local function updatePos()
        if img and img.Parent and label and label.Parent then
            img.Position = UDim2.new(0, label.Position.X.Offset - 36, 0.5, 0)
        end
    end

    local c1 = label:GetPropertyChangedSignal("Position"):Connect(updatePos)
    table.insert(plusConnections, c1)
end

task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(function()
            if plusMode ~= "RobloxPlus" then
                clearPlusBadges()
            else
                for _, v in ipairs(CoreGui:GetDescendants()) do
                    if plusMode == "RobloxPlus" and (v:IsA("TextLabel") or v:IsA("TextButton")) then
                        local t = v.Text
                        if t and (t == playerName or t == playerDisplayName or t:find(playerName, 1, true) or t:find(playerDisplayName, 1, true)) then
                            addPlusBadge(v)
                        end
                    end
                end
            end
        end)
    end
end)

--------------------------------------------------
-- CẤU HÌNH DANH SÁCH & LỜI NHẮN
--------------------------------------------------
local TargetList = {
    "iuuohuspan", "bfnfnfmymg", "jqvyo7", "quy30m1247364", "73hahs89",
    "Petervip37", "xfliqqedxel", "x9vdu3", "denhahaksjr9", "GreyDawn95",
    "halinhcute_cg", "duvax1", "quang_haha32", "anhtraib3", "ygoGIEe4867",
    "TooSlowTooSlowOne", "Bonloidit1", "quy30m1247364", "embexinhngoan1",
    "biigardow", "jqvyo7", "taan123479", "vdvt1239", "lame4z4",
    "rip_inrahi123", "ulxoyrudup8gxkkh", "nosbonen", "anhkhanhbro",
    "Yamate112227", "dindun0876", "dlavxxi", "AokinBlox02634", "gwvahha12",
    "Ghugcx4", "phat860152", "GODVENOM_99NIGHT", "thien12346500",
    "gisAn522", "hoangtiendat47", "meobeobietdi4", "hairaid555",
    "DRAGON_FRUITPLSE", "reyleon2k9kk", "minhkhuenf", "detam0619",
    "binhdzvc9669", "Rink8080", "Shidougeter", "freefirevsmax1",
    "vinh77311", "fygYCg0", "FarrellJuniper53", "dwxc1g", "khanh109111",
    "htzrefoi", "uiuiuivvvv2025", "fffffzzzzzeeeee5", "sting_8888",
    "hvfjjvv", "RIP_ATK1302", "chhffghfhsrwqwfbnnc", "LaurenFrazier14",
    "darknotlikebruh", "wrgffg70", "hellothangem50", "zHgOildvJLj",
    "Aid3nSkyRock3t", "lephongdat141213", "CSGT_Kem20164", "huyve758",
    "phmm715", "zombie202569", "real4_3ars", "68tytrrr", "NICHKYVU080",
    "rip_phat2k13hero", "zeedu193", "hutthfdeh", "Irissayemc", "prorrogoue123",
    "adgwixz942", "TAIFUNNYK", "minhbsss5", "sgpthanhlong5", "dungchoiga09",
    "TessaHallegq57", "pdtLkdmMxEx", "2emHjtxd002", "Dht18n", "sayge_ez",
    "khoitangminh11", "haha_xinchao", "9vxpkp", "tapchoibluelock2k13",
    "choy12345tp", "khoilucky2acckiamat", "tb737t", "gigijiejt", "Hihihih_3457",
    "sae67596", "ozimbav", "huytran0877", "GreyDawn95", "IAMGIO18",
    "skibiditrnhan", "vobao97", "chauchoilaigame", "Ripsoicute55",
    "dialec58934", "kgykem", "KietHumanv4doughv2rb", "elungtung",
    "dlinbfqek", "Ongcudangthuong", "buombexiu98", "nokotinmayha",
    "venom_mous988", "BlueLockRival0600"
}
local currentTargetIndex = 1

local function formatNumber(n)
    local num = tonumber(n) or 0
    local formatted = tostring(math.floor(num))
    while true do  
        local k
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
        if k == 0 then break end
    end
    return formatted
end

local autoGiftEnabled = false
local isRunningCycle = false
local selectedSpeed = "Medium"

local PermImages = {
    ["Smoke"] = "rbxassetid://120166503177102",
    ["Spin"] = "rbxassetid://87708974637543",
    ["Magnet"] = "rbxassetid://89395554671662",
    ["x1 Chromatic Magnet 2026 Box"]= "rbxassetid://84646402275433",
    ["x3 Chromatic Magnet 2026 Box"]= "rbxassetid://115119733448012",
    ["x10 Chromatic Magnet 2026 Box"]= "rbxassetid://73660665008733",
    ["Rocket"] = "rbxassetid://107871907272479",
    ["Dragon"] = "rbxassetid://103930382505198",
    ["Kitsune"] = "rbxassetid://102315573851475",
    ["Dark"] = "rbxassetid://121814943396174",
    ["Spider"] = "rbxassetid://89665393629526",
    ["Quake"] = "rbxassetid://70385400896764",
    ["Rubber"] = "rbxassetid://96992944790563",
    ["Light"] = "rbxassetid://133614972550582",
    ["Diamond"] = "rbxassetid://84512558665905",
    ["Dough"] = "rbxassetid://95991740109420",
    ["Spring"] = "rbxassetid://85029131708628",
    ["Venom"] = "rbxassetid://98800067454496",
    ["Flame"] = "rbxassetid://78440444158914",
    ["Ice"] = "rbxassetid://89522466436363",
    ["Sand"] = "rbxassetid://103851800052340",
    ["Eagle"] = "rbxassetid://78543814080423",
    ["Falcon"] = "rbxassetid://78543814080423",
    ["Magma"] = "rbxassetid://75120522760814",
    ["Buddha"] = "rbxassetid://97891503803695",
    ["Love"] = "rbxassetid://86084724578798",
    ["Gravity"] = "rbxassetid://90337265471506",
    ["Mammoth"] = "rbxassetid://84862946142232",
    ["T-Rex"] = "rbxassetid://98550124130441",
    ["Ghost"] = "rbxassetid://112240182018150",
    ["Phoenix"] = "rbxassetid://71024105287944",
    ["Portal"] = "rbxassetid://101340771100100",
    ["Lightning"] = "rbxassetid://82772790334196",
    ["Rumble"] = "rbxassetid://82772790334196",
    ["Pain"] = "rbxassetid://88207245266804",
    ["Blizzard"] = "rbxassetid://121313065151422",
    ["Shadow"] = "rbxassetid://114871194255932",
    ["Spirit"] = "rbxassetid://81109054210522",
    ["Control"] = "rbxassetid://115303096701176",
    ["Gas"] = "rbxassetid://98992934860593",
    ["Sound"] = "rbxassetid://118342073408938",
    ["Yeti"] = "rbxassetid://79686853033575",
    ["Tiger"] = "rbxassetid://103329127539813",
    ["Creation"] = "rbxassetid://140036214803665",
    ["Blade"] = "rbxassetid://106528525283131",
    ["Bomb"] = "rbxassetid://133442484099808",
    ["Spike"] = "rbxassetid://112074791280405",
    ["Fruit Notifier"] = "rbxassetid://77762544128096",
    ["Refund Points"] = "rbxassetid://78232872384803",
    ["2x Drop Chance"] = "rbxassetid://125236927234858",
    ["2x Money"] = "rbxassetid://101909980833578",
    ["2x Mastery"] = "rbxassetid://105727570228995",
    ["2x Boss Drops"] = "rbxassetid://125236927234858",
    ["+1 Fruit Storage"] = "rbxassetid://89637770416509",
    ["Fast Boats"] = "rbxassetid://100496560222755",
    ["Dark Blade"] = "rbxassetid://101189150764431",
    ["Soulfire Bundle"] = "", -- Image resolved from bundled screenshot / live Shop GUI
    ["x1 Chromatic Winter 2026 Box"] = "", -- screenshot-derived preview below
    ["x3 Chromatic Winter 2026 Box"] = "",
    ["x10 Chromatic Winter 2026 Box"] = "",
    ["2026 Ultimate Bundle"] = "",
}

local PermColors = {
    ["Magnet"] = Color3.fromRGB(12, 12, 12),
    ["Rocket"] = Color3.fromRGB(235, 85, 59),
    ["Spin"] = Color3.fromRGB(90, 70, 160),
    ["Blade"] = Color3.fromRGB(200, 50, 200),
    ["Spring"] = Color3.fromRGB(180, 180, 180),
    ["Bomb"] = Color3.fromRGB(70, 70, 70),
    ["Smoke"] = Color3.fromRGB(150, 150, 160),
    ["Spike"] = Color3.fromRGB(200, 210, 220),
    ["Flame"] = Color3.fromRGB(245, 130, 30),
    ["Ice"] = Color3.fromRGB(100, 210, 255),
    ["Sand"] = Color3.fromRGB(210, 180, 120),
    ["Eagle"] = Color3.fromRGB(100, 40, 30),
    ["Falcon"] = Color3.fromRGB(100, 40, 30),
    ["Dark"] = Color3.fromRGB(0, 0, 0),
    ["Diamond"] = Color3.fromRGB(100, 180, 255),
    ["Light"] = Color3.fromRGB(255, 235, 80),
    ["Rubber"] = Color3.fromRGB(240, 120, 140),
    ["Ghost"] = Color3.fromRGB(100, 230, 200),
    ["Magma"] = Color3.fromRGB(180, 70, 30),
    ["Buddha"] = Color3.fromRGB(240, 190, 90),
    ["Quake"] = Color3.fromRGB(80, 140, 200),
    ["Love"] = Color3.fromRGB(255, 105, 180),
    ["Creation"] = Color3.fromRGB(220, 50, 50),
    ["Spider"] = Color3.fromRGB(255, 255, 255),
    ["Sound"] = Color3.fromRGB(255, 140, 0),
    ["Phoenix"] = Color3.fromRGB(100, 220, 240),
    ["Portal"] = Color3.fromRGB(0, 102, 204),
    ["Lightning"] = Color3.fromRGB(140, 120, 255),
    ["Rumble"] = Color3.fromRGB(140, 120, 255),
    ["Pain"] = Color3.fromRGB(200, 50, 50),
    ["Gravity"] = Color3.fromRGB(160, 50, 220),
    ["Mammoth"] = Color3.fromRGB(140, 50, 40),
    ["T-Rex"] = Color3.fromRGB(60, 179, 113),
    ["Dough"] = Color3.fromRGB(255, 220, 180),
    ["Venom"] = Color3.fromRGB(200, 50, 150),
    ["Shadow"] = Color3.fromRGB(120, 30, 90),
    ["Control"] = Color3.fromRGB(0, 191, 255),
    ["Spirit"] = Color3.fromRGB(255, 210, 0),
    ["Dragon"] = Color3.fromRGB(50, 180, 50),
    ["Kitsune"] = Color3.fromRGB(0, 80, 200),
    ["Tiger"] = Color3.fromRGB(218, 165, 32),
    ["Yeti"] = Color3.fromRGB(100, 150, 255),
    ["Blizzard"] = Color3.fromRGB(100, 220, 255), 
    ["Gas"] = Color3.fromRGB(0, 128, 255), 
    ["Soulfire Bundle"] = Color3.fromRGB(248, 108, 25),
    ["x1 Chromatic Winter 2026 Box"] = Color3.fromRGB(35, 178, 244),
    ["x3 Chromatic Winter 2026 Box"] = Color3.fromRGB(35, 178, 244),
    ["x10 Chromatic Winter 2026 Box"] = Color3.fromRGB(35, 178, 244),
    ["2026 Ultimate Bundle"] = Color3.fromRGB(175, 71, 228),
}

local PermPriceNumbers = {
    ["Spin"] = 75, ["Rocket"] = 50, ["Blade"] = 100, ["Spring"] = 180, ["Bomb"] = 220,
    ["Smoke"] = 250, ["Spike"] = 380, ["Flame"] = 550, ["Eagle"] = 975, ["Falcon"] = 975, ["Ice"] = 750,
    ["Sand"] = 850, ["Dark"] = 950, ["Diamond"] = 1000, ["Light"] = 1100, ["Rubber"] = 1200,
    ["Creation"] = 1750, ["Ghost"] = 1275, ["Magma"] = 1300, ["Buddha"] = 1650, ["Quake"] = 1500,
    ["Love"] = 1700, ["Spider"] = 1800, ["Sound"] = 1900, ["Phoenix"] = 2000, ["Portal"] = 2000,
    ["Lightning"] = 2100, ["Rumble"] = 2100, ["Pain"] = 2200, ["Blizzard"] = 2250, ["Kitsune"] = 4000, 
    ["Dragon"] = 5000, ["Tiger"] = 3000, ["T-Rex"] = 2350, ["Dough"] = 2400, ["Venom"] = 2450, 
    ["Spirit"] = 2550, ["Gravity"] = 2300, ["Mammoth"] = 2350, ["Shadow"] = 2425, ["Control"] = 4000, 
    ["Yeti"] = 3000, ["Gas"] = 2500, ["Magnet"] = 3500,
    ["2x Mastery"] = 450, ["2x Money"] = 450, ["2x Drop Chance"] = 350, ["+1 Fruit Storage"] = 400,
    ["Fast Boats"] = 350, ["Dark Blade"] = 1200, ["Fruit Notifier"] = 2700, ["x1 Chromatic Magnet 2026 Box"] = 199,["x3 Chromatic Magnet 2026 Box"] = 575, ["x10 Chromatic Magnet 2026 Box"] = 1699,
    ["Soulfire Bundle"] = 3499,
    -- Prices on the user-provided 2026 shop screenshots (sale prices)
    ["x1 Chromatic Winter 2026 Box"] = 199,
    ["x3 Chromatic Winter 2026 Box"] = 575,
    ["x10 Chromatic Winter 2026 Box"] = 1699,
    ["2026 Ultimate Bundle"] = 9999, -- Dragon East/West + Venom + Magnet + 10,000 Fragments
}

-- Soulfire Bundle: Shop displays "Soulfire Bundle", GiftWindow displays <Soulfire>.
-- This is a client-side visual gift preview; it does not award Robux or items.
local SoulfireGiftName = "Soulfire Bundle"
local PendingGiftContext = nil
local SoulfireLocalImage = nil
local SoulfireIconPNG64 =
    'iVBORw0KGgoAAAANSUhEUgAAAEoAAABKCAMAAAArDjJDAAADAFBMVEX4/dHy9s/U8fvb5+Ph4NH9/LT9+H726IP85C/o0sbY0tbj0KTfyZbjyoXiyYXhyYXi' ..
    'yIXny3vhyX/61hn4zRPZvrvcwYjixHrbvHf8ww37uAnlv2HWulTVsGrXoJznqC7gli38sQT8rAT5ogX2kga57fmv4PKO6fmB3fW/ur/EtGyJz+CUuM1n3/hr' ..
    '0/ZA1PYQ0vRKuecdt+oPwfQOs/O5p6OnpaS8l76imaS+oHO+n022k2+8kkN6ndGQlJdZmtMvndMUpeQHo/IMmOcLkevkgezIg8m4iJK3d7jyhgfudwTUfyu6' ..
    'gkPuaPTWaeLkXO27aci4X8XpcQbmbQjKaiLBXhibiKOJhoqie66Ke5KjiF2Lh3ehekuKemSkaK2OapulXbCPXZyUbV2XaymdYDyGYDtphNhxgpptdrB5e3d2' ..
    'c3Bva55tam12a1ZoaGdzXqptYHBjYWRgXWFyYFN3Xi9fXF5iXFBZiO9Ghc5WeNM6dbwXhtUFhukZd7oFeuFRaKhKXbZbWltSXW41YckzYpMga64fY6ToU+/n' ..
    'S+/UTuPRQuCtUMOvRcalS5urUBKMTqCBTXOMQ6OFQ3aKUR99TySNRRh6RBvVOOHBNdqrNsyoKcqhNLqfKLqhOJqjKIiIOKOJMaZ/Nol/Oh6HKKuFHq6CKI6B' ..
    'GFFjU6FpUXRvRn5aR4tZV1pXVlhWVlhZVVtcS19oVENqUx1aVlVdUTpoSThqSB1YSEZbRyxkPYtmNIViPTphNU9wPRRhPBhuNRBeMxNuKoVuI4ZfJoNnHIZl' ..
    'FYFgJlxhKg5hGUVlFxdLVM9NSKNSU2FOR29SU1JQTU9LR0lQRT9CT9pBUJ4+R9I3TrskTMM+Un1BSmlCRE40TXodTnNJO4ZHN3BJQUNGO0dPPjJEOzdINCs+' ..
    'Miw1PtQ0OaYlO7IpMbI5Okk1MTgrNFoaNWFGK3lEKmgrK4M0Kl5JJGlJF2cxJF8wG1g9LSkxLTEtLDA4JR4qJSgmJScjISMhHiIfGiMTIk4aGh0ZGh8RER5e' ..
    'Ba2FAAAR+0lEQVR42q3YZ1hTa7YA4Bnsoh4FlIDGAggoIL0koQgCBzQgRXoLAmpoUg4qShGJIEV6aIkXImaAiAQBKZpQIvpcvFJERSmRiOjlAALSYWCc9YU5' ..
    'Z+5zf8/6sRN4sl/WWvvbX9bmL//4b2Hc5yw8yaXa2VOp2RC5KDicZgjufSqXc9/hHBV+5kKgQ62uuW0xk8ksZrQwLHR/Dc/Jyc72+cdf/qCaqJzcNDtLh6aX' ..
    'KJqyuc252blcsJruc7OJeKz+ufv37wND5XDrn1qQSAAxW1uLaDRbC++cx4+zs/+kmjj3c3Oppw8dtrNH4fCymUp9ycnhcJu5tecJOAKBgHP1q4WcqJzmZy/S' ..
    'SZmM1rZpHoNEukeyzXoM8X+o3GZODtXeUk7OEuK0vcMC1d4+rSk329eVADlJSmLwRALB15fLfVqbxfCEtFqneV66uhbp6Z5V9f+PysnJoTqclpPeKnFERu60' ..
    '/UsHu9PQuhw8HrtnJ8SePXsweAKhfrbKl+ila5FSzGxhZJJItiQL3YzaJ08eP/6DasrlcHM4VHs7S+nNW4/IyJ52SIP3p+0ccvX3S+78I3ZjiITucF9fL927' ..
    '9+5lMoru0Wi0dJKnd1btv6nm3CYqNc3B3tISshIXUnZ2p2WB4rjjjwutXSh2Suq7nidmeadn3rtXVFQMUiYj824m41n9nxSH42BvDycf2ip9REJCGgqEkJOR' ..
    'g241NfthxXatZ/XLzj0YXxzRl9HCZN5jtjLptOJ0T2dnbwYD0hJSXLhS5+yg2XLSElJHpCSkZCA7OVkZGVm4nNTm37CSYmIoLaRh8USsb5Z3JpPZNt3Wyiwi' ..
    'WZhD61FaiLrPgfrsT8vJyskcgZCWEJcWvgPK0tI+jeqDxxMwfySGkSRiiOedPb2ZsBimGtNJ3ha6nozWF0Lq/v2XC7lpQMnIyByRkpKWltgKZUpLScvIyslC' ..
    '5+3T/PzqXSV/EcYuSYw+Dk/08vRkMlteuzg6Onp5eTJaXqxTOU1pTdAoe3tZkCTExSXEN28Wl5aCJSEjIwVNs3PIrl+Afu3bvXv3rl2SWCwBT8zIYjBaykP0' ..
    'dHT0XFy8vDJCQqqEFNU+ze605bk0OURthdi8eauEuARkJi0BmVk6ZHMX6l2xmF+EFB5LIPrWPivLcHFxgiCTyejFyQ1RT9Ls7E9byp7jnBFmtXnz5k2bwBOH' ..
    'CyAtDR2Tc2jmchf8jmN+2blrtxhWH08gUp9+Yoe4CSF/f//AwOBHHTo1QHEdYC3Kyfo0O0DLpcS3grRJmJiUuARcTWnLbC4n+7M7RkxMTBKLh2uA0/etFdRd' ..
    'CRRGMIqKLr6QgqzgvpPLafaRkkISouCwGWUmLi4lY0/lpPkOucOCwOJxGN/9xB1YfWJOXXVoWFgEiri4uC4+3/AKol7aW8rKnnnC9TkkLi6E1mPzVtDEj8Ay' ..
    'TXPwrXc/gMUTDoqKEjHu20Ql8b611VeqKx5VVFZWVFR38Pl8ciBQCwtUO6C4n7PPHNr6bwlZB7aIS8ueOXPYwa/G5xwRt0NUlADgxo2iWN/aK9VAPaqoeFhZ' ..
    'gahgJ6CWqxeaHM6c4c7mOpw5sGVd2REkCkexGvzWQ4cPiR/yqaohHtAnEmG7kcRrr1PhiEJ5sSs7oMBqHUQFksPDHz/+PFyfdvgQ/vgOMPZV1SBKW1CFij7s' ..
    'U9UdhN+PwWIwsG9hCX9SkFMlm5HpHVLG7mLrAtXZEehEjggSDAtyfA4f2noAj9f3eXpFByg3QZ2fj89vj2vq+K7HsWJisLB+EZN037Zx2z53P48rUF8lOz3V' ..
    '2kzX3CalyByoOUEc2T+OXC0Y7q4K9/PR18f71NdV+/9101+D4JLX1NRB8F33YTG797ljd4thfPdCWgQPj4hHHR3sxuL8JDNzM+tkujUqcGl5URDs5HRleFjQ' ..
    '3V1TVVVV011XF6S9aVu3AJRuCH8nPyIRuxuTm4vH+uA2bty4TcfNKbjjfwKcSbT8JNtM24JCegFQ8/MrS0tLXTrHrgiGQRPwu0GquxK0TXuWXzdUU7MwG3pM' ..
    'O4iIx0iK5TRxqK5I0gaK3FFuaw5fYiXFxTQ6PRUVOLq0sjg3N+p/zKN+aGh4YXZhGLS67jq3cEFXDXS7tibQqXO5xhUrudu3yR3jDhLhvI6b4TFHT5tUG5v0' ..
    'TJvUfDq9xBb1am1lfm5O0BkRft7P7zMXf9y1aggq7eYLumv2bdmy7zc3t9HlxeUFd7wPh+OKur7XnQBZHXNm0lOtzW0sbGkFBQ+EBc4udy2OLo7yO4PO+7nW' ..
    'cLH74fQgIdbtun//FpzfPu1OwXBzTnZuU677cUn9gxtFXd11yGQ9Z2YJIKjnhSUlDxD121znp6W10c75jiDXHR7NxC2bAHCfFfD5Q5j9+7F+4TiPRUF9NhW+' ..
    'trOxaOfbuHGvqw45mOzobJuSmmpmlpRfWPLgwQOg6pcfjf78udQh4FcRduCGcrA79+/f4zckEAgWfLHuteEEXPhoRz0HJOgU5sw5KHCvth45OI7saJFKo9NS' ..
    'Cgrg66LkOVCLgq65tZ8rHcH8RY+DuKChJ77448R6bY+hKrf6qiBtUZxHV1wooppycJgzDmdwe89r7/XwD+6oJDuTih/ABczMTDF3bgDq43JH19raCr9j5Wc9' ..
    'AYdzDaqtr60niO44TxAlaIvucLsyv9jZzc1t4mTjscS0cwcIv2Z5/ZrhH8LuqnRx9E5P9/ZydnbU1j6GbhxB8PLaMh/lthDuRsAd3KGNw4mK7iDAQVTUbW5p' ..
    'fk7QUZPj447DYGG/wf76uq+3/K53+eALdoihniEEbKY6Ouh27g7vXltbFMyHfUIv3VVBhH3IgPzgqN29sjg/vxx3xVVyNwZzLo3q6/rhpMbJPkbjWN/gVBnZ' ..
    'KRDdP52hsMED9fRp7fLa3Cd+6MrPtfnR+eUVgQdYBz1qa90O7nBbnB+dW1yKCHIVg33dIe1vf5s4qaamdpvHitaI7mvM8CqrBOrRo7i4h0A9C/dbW5vvDOv6' ..
    '+XNtcXRufmllyAPnFj68uDhb5VE3Nze/vCSoDjoutnsf0fe/Zib71dQ01Yz7KMZqapSpwfIyNtoAH8bFRQD1Iivj8+zavGAFqFEIOHe4e25p6e9/RzfU3PLS' ..
    '7FBNuCvsCwcznr2mJESraZpoqt0ASS1h7PdGRnlZWZhwl0dUi3dGhkCwuLK2tjZaEcofhSKXl+bnlxYhR/7c8uxvPq7a+47jfs3ovX1Dw9hYU8sULEhNo78/' ..
    'YaCxsRxFWVgcol54enp7u4XPrfx9ZT7Y0F8wNz8/P9cxNz/6vw87QheXPvv4uR47dj4ja/CkpqaalqaWSVSUiZaWiebJ/gTjG9EUaP8EFBqGKIaFhaen592M' ..
    'zysri3F6ehHV/IcVn5z4XY/ITuTOpZVhjyAPZeWMF1MUDRMEmZhGRUWdMj2lcfK2Mdggro5RBsvJQLUU2aZk0mj37mY9m10WOME9AUSwYVhlcHBcRxw57EOA' ..
    'no6yc0NvQjQwJjExUVExUabqUVEa6sZap05paWreWO0/SSnPAKqkGEY3NMDdy8p4NtwZGFhd3dHV+agzLjjY/6KysrJBpIG8vFfPSWNjLRPTmNtAmUSZGsfE' ..
    'mGpomQJsaqLRP2Z0faIcUZkW5hakomI6s7UlKysjHMLDKSAgwAAYJaUTJ05cvSCvWw7VQWkx76/FRKmqRsWAAf1CVJSpRv+qAWUKUcUW8I1hm4lGr7YWRpZX' ..
    'RsYzxwsQBoqKCoonVFROXL16waaBogE5Rb2PvxZzSkHVJOaGOjT+lLEp5KZ+MiHhwqUpBlBMEkgpKUXPp6eneOXezi7sT86RVyFOKMorqAAFVntPtIYmJPU1' ..
    '8lqMsYKqpomGiqamurqGBnRNUd04OlJ5Zgqo1iILC9Lde0UtjY66urqOLuSP7NJIOF8dKHlFRUUo0eDmbWPIIgooo1MaqipqWqqKmqoKJ9RVjQE9GfM+3qB3' ..
    'BigGoxEmtwy4BQLhpgxhsz8F9BrB+SdUgFJQVIAqlWKjUaei3n+JNFKHRFVUVRVUVeGPqGiYGKveiPnafiF2Ei0GHlsbTW6wW8BAaEgOcblFAQpOUJCHOHpU' ..
    'Xl459rapKSyn91/aDZQUjoocVVA4qqqqYXziqIqGhvrteEStIupFmWFXxL/GrtDKjs6LPdeFWSkCc/SoiIi8vPnlBFMTLcjq65sLRioqIhtEFI6qqGpoqYgc' ..
    'VVG/fv3dtzeRsTPCG8ef/LErDCDQQis7w269u3b9hAKEvIgwtpuRpkZumGppaLz/+vbNBXUVhYvKSopQpKqiiIjCtcier1/eRA4whJRLKJ/fGffw4cO4CBhw' ..
    'QnrfXb2uJKwNQRt006fa6LR2uP4nrsNJ7UbqikY3DYyMUKUiIgaRke/evnkTObFOGcKs1VUB+w5EXIhLT/zV68rrDsSxdGZ+fn5e4fjY77//+PbtC5xmpNTz' ..
    'rj3ygoG8yAaDm5HtbyBuTjMR9UwPRq2uyocVlWjM8Q94F3/16jWlf1UnostItrqTl1fAm5yc/PH92xew2m/eRGakwXbld0LoTfsDZhui2HowAHZWlrGBqmCX' ..
    'hSDq6rVYA/n1+hj5IOUXPp+YmJz8DsSXL2/frEf7hUvCt2/fvSo4m4eoEMdnbHaIV3pmObu6ml1efvOLcLFfNULWdueWkvy8O3cKeYia/A6YUHsrJKBNb9+N' ..
    'fB9IT7K6A5S3ri3cO7rm1qm0cnYHu9zrFeQutC6BdYzRRs+7Y2VV8HwcWT9mfoyMfPsm9N6+gWrfjkAPWaR1ysw6tSDZ2tzcOqmgqIzNLvNivYOPCNNShlbx' ..
    'SpITrRKT6c/HhdbkxMDM6urYGOoaym7ke3/vGCs9/w6iCvILCgtTU0ip+QXw7FpW5uzYA59B/bqqLLLBmUe/k2iVXMLkIQqswdKfq6t9f1oj/bEG/YNFJcmI' ..
    'yk+2odML6cXFJTQbM3N4QDcPGBn5+h5Zl5SVL/PoSWfP0uDZb3xciA2wfq72G1Eo/UJrpO+iklF/3wDTOhEoeqrtA3phQQopkwSbTXo6ydqc1Tv2/StYkZGR' ..
    '7Q3MZCur1NbpH+PrFktIyctfRNa37xQlESVK76Ct2Vm0i5agma0QZkHUeYa3hZmZc+yHn2MjwhovFD3PT7RKSmFMz0wILRZrdRXOF5GnjH0fGemLlQeqdMLW' ..
    'CmVV/ID+ANKCztukpmYyvHXNzMwCAkbnA0bi4UK2lzzPv5N41sqMMTMtLLL08mq/Adx88tf7JwcG+mKVlI16Lk/du4PWFUBAwUU0sylITfF21N2+fbtL7K1R' ..
    'vYvfYfG081phVYGV2sYsymRMTVy+PNCrpK6kpGTUN8ga6KVAlDak2wop2oPnNJjegIERjuTsqLd9w4ZjHy59DDRcHYG+TrcV5iUDllxgbWZmnTnBuny5NBYB' ..
    'lP7BUlZfXx+LxZoyN0tEBVp4eVvYkDKL0TxJ83RxQdT2D729t26tQjO+T/GeQ/mQGaxTM6ukxkEWq7S0p6+vf2xs4DJrcqCUNfh62sZKSOlq68CWruvs7AXz' ..
    'm8utWxdRhb19v/fGxsb29MReLuW1tbXRkxJRWJ0tZwW8/jFQCqmx4FjKKh34MTj4AlYoomBg0zEMRE/Thnp6/h/6KNeMjIwSKL19vZcgLlxiDTQ0IAo+nZh4' ..
    'Nr3cmzXzYxC6L4zSgYkJ77u0vDwhFegPD9MVcWhEIjuFfujriY+Pj74RfZvSj6zY3r6Em+08eh4qMdHKzNrMmjQz+XpmchCaBgVOTDCsrZOskvPygQIiArZQ' ..
    'GN46/J1CPwIVfeNGdDRYY1BjXz/l9u13A610en5eXqKVVeLZs0ltPxrKyydAG0/3tLCxTUo0M6OVoP0KPUfDZox2UX+UFQUkFNHXKZReuNjwY3z7AG+ayaQn' ..
    '50HcyaM/t4XcGicnpopSrc8mF+YnJbWNo2E7LCwUBUxucSirD6hAFAl9scKgJMTHt7e3l/J4bUw6sw325sKC5OTUlkHW64nxFloyDf16/FWPsECoMCIMidCr' ..
    'j69LX73q6ent7Q24BSuit/fDrQA49vS8etXQwOPxpqd5vJaSEmYj6zWLNTjAmoJfjE+N91ASEBUhTAv96wGoznLvhoHB1+vxAeKPV3g3wGpoaGicWYX94Qds' ..
    'WjMzMxNTvMYGWKMgIeo/Fv9B6p9zEShsnV7CeQAAAABJRU5ErkJggg=='

local function decodeSoulfirePNG(encoded)
    local alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
    local lookup = {}
    for i = 1, #alphabet do lookup[alphabet:sub(i,i)] = i-1 end
    local buffer = {}
    for i = 1, #encoded, 4 do
        local a = lookup[encoded:sub(i, i)] or 0
        local b = lookup[encoded:sub(i+1, i+1)] or 0
        local cchar = encoded:sub(i+2, i+2)
        local dchar = encoded:sub(i+3, i+3)
        local c = lookup[cchar] or 0
        local d = lookup[dchar] or 0
        buffer[#buffer+1] = string.char(a*4 + math.floor(b/16))
        if cchar ~= '=' then buffer[#buffer+1] = string.char((b%16)*16 + math.floor(c/4)) end
        if dchar ~= '=' then buffer[#buffer+1] = string.char((c%4)*64 + d) end
    end
    return table.concat(buffer)
end

local function normalizeGiftName(name)
    local trimmed = tostring(name or ''):gsub('^%s+', ''):gsub('%s+$', '')
    trimmed = trimmed:gsub('^[Pp]ermanent%s+', '')
    if trimmed:lower() == 'soulfire' or trimmed:lower() == 'soulfire bundle' then
        return SoulfireGiftName
    end
    local lower = trimmed:lower()
    local giftAliases = {
        ["ultimate"] = "2026 Ultimate Bundle",
        ["ultimate bundle"] = "2026 Ultimate Bundle",
        ["ultimate bundle 2026"] = "2026 Ultimate Bundle",
        ["2026 ultimate bundle"] = "2026 Ultimate Bundle",
        ["x1 chromatic winter 2026 box"] = "x1 Chromatic Winter 2026 Box",
        ["x3 chromatic winter 2026 box"] = "x3 Chromatic Winter 2026 Box",
        ["x10 chromatic winter 2026 box"] = "x10 Chromatic Winter 2026 Box",
        ["1x chromatic winter 2026 box"] = "x1 Chromatic Winter 2026 Box",
        ["3x chromatic winter 2026 box"] = "x3 Chromatic Winter 2026 Box",
        ["10x chromatic winter 2026 box"] = "x10 Chromatic Winter 2026 Box",
        ["x1 chromatic gacha box"] = "x1 Chromatic Winter 2026 Box",
        ["x3 chromatic gacha box"] = "x3 Chromatic Winter 2026 Box",
        ["x10 chromatic gacha box"] = "x10 Chromatic Winter 2026 Box",
    }
    return giftAliases[lower] or trimmed
end

local function getSoulfireGiftIcon()
    if SoulfireLocalImage then return SoulfireLocalImage end
    -- Potassium / compatible clients: load the user-provided icon as a local image.
    local customAsset = getcustomasset or getsynasset or (syn and syn.getcustomasset)
    if customAsset and writefile then
        local ok, asset = pcall(function()
            local filename = 'Soulfire_Bundle_Icon_GrayVisual.png'
            if not isfile or not isfile(filename) then
                writefile(filename, decodeSoulfirePNG(SoulfireIconPNG64))
            end
            return customAsset(filename)
        end)
        if ok and type(asset) == 'string' and asset ~= '' then
            SoulfireLocalImage = asset
            return asset
        end
    end
    -- Fallback: use an actual ImageLabel in the in-game Soulfire shop section, if present.
    local found = nil
    pcall(function()
        for _, label in ipairs(playerGui:GetDescendants()) do
            if (label:IsA('TextLabel') or label:IsA('TextButton'))
                and tostring(label.Text):lower():find('soulfire', 1, true) then
                local card = label.Parent
                for _ = 1, 3 do
                    if not card then break end
                    for _, child in ipairs(card:GetDescendants()) do
                        if (child:IsA('ImageLabel') or child:IsA('ImageButton'))
                            and child.Image ~= '' and child.AbsoluteSize.X >= 35 and child.AbsoluteSize.X <= 180
                            and child.AbsoluteSize.Y >= 35 and child.AbsoluteSize.Y <= 180 then
                            found = child.Image
                            break
                        end
                    end
                    if found then break end
                    card = card.Parent
                end
                if found then break end
            end
        end
    end)
    if found then SoulfireLocalImage = found end
    return found or ''
end

-- New 2026 gift item preview art is cropped from the two screenshots supplied by the user.
-- This is only the local UI image: no server gift/item/Robux grant is performed.
local NewGiftPreviewPNG64 = {
    Winter = table.concat({
        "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",
    }),
    Ultimate = table.concat({
        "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",
    }),
}
local NewGiftPreviewCache = {}

local function getNewGiftPreview(item)
    local key = tostring(item):find("Chromatic Winter 2026 Box", 1, true) and "Winter" or "Ultimate"
    if NewGiftPreviewCache[key] then return NewGiftPreviewCache[key] end

    local customAsset = getcustomasset or getsynasset or (syn and syn.getcustomasset)
    if type(customAsset) == "function" and type(writefile) == "function" then
        local ok, asset = pcall(function()
            local filename = key == "Winter"
                and "DKHANG_Chromatic_Winter_2026_Gift_V14.png"
                or "DKHANG_Ultimate_2026_Gift_V14.png"
            if type(isfile) ~= "function" or not isfile(filename) then
                writefile(filename, decodeSoulfirePNG(NewGiftPreviewPNG64[key]))
            end
            return customAsset(filename)
        end)
        if ok and type(asset) == "string" and asset ~= "" then
            NewGiftPreviewCache[key] = asset
            return asset
        end
    end

    -- When local images aren't supported, try the native Shop artwork.
    -- Never substitute a made-up asset ID or a different fruit for this bundle.
    local needle = key == "Winter" and "chromatic" or "ultimate bundle"
    local nativeImage = nil
    pcall(function()
        for _, label in ipairs(playerGui:GetDescendants()) do
            if (label:IsA("TextLabel") or label:IsA("TextButton"))
                and tostring(label.Text):lower():find(needle, 1, true) then
                local container = label.Parent
                for _ = 1, 3 do
                    if not container then break end
                    for _, child in ipairs(container:GetDescendants()) do
                        if (child:IsA("ImageLabel") or child:IsA("ImageButton"))
                            and child.Image ~= "" and child.AbsoluteSize.X >= 40
                            and child.AbsoluteSize.Y >= 40 then
                            nativeImage = child.Image
                            break
                        end
                    end
                    if nativeImage then break end
                    container = container.Parent
                end
                if nativeImage then break end
            end
        end
    end)
    if nativeImage then NewGiftPreviewCache[key] = nativeImage end
    return nativeImage or ""
end

local function giftImageFor(item)
    item = normalizeGiftName(item)
    if item == "2026 Ultimate Bundle"
        or (item and item:find("Chromatic Winter 2026 Box", 1, true)) then
        return getNewGiftPreview(item)
    end
    if item == SoulfireGiftName then
        return getSoulfireGiftIcon()
    end
    return PermImages[item] or ''
end

local WarningFruitOverride = nil

-- V3: No default item. Capture the selected item from the game's live
-- GiftWindow.Footer.Context, then freeze it for the whole purchase animation.
-- Previously a failed lookup silently fell back to "Rocket".
local function recognizedGiftItem(rawName)
    if rawName == nil then return nil end
    local name = tostring(rawName)
    name = name:gsub('&lt;', '<'):gsub('&gt;', '>')
    name = name:gsub('&LT;', '<'):gsub('&GT;', '>')
    name = name:gsub('^%s+', ''):gsub('%s+$', '')
    name = name:gsub('^<+', ''):gsub('>+$', '')
    name = name:gsub('^%s+', ''):gsub('%s+$', '')
    if name:lower():sub(1, 10) == 'permanent ' then
        name = name:sub(11):gsub('^%s+', '')
    end
    name = normalizeGiftName(name)
    if name == '' then return nil end

    if PermImages[name] ~= nil or PermPriceNumbers[name] ~= nil then
        return name
    end
    -- Case-insensitive compatibility with the game's gift text.
    for item in pairs(PermPriceNumbers) do
        if item:lower() == name:lower() then return item end
    end
    for item in pairs(PermImages) do
        if item:lower() == name:lower() then return item end
    end
    return nil
end

local function getVisibleGiftSelection(giftWindow)
    if not giftWindow then return nil, nil end
    local resultUser, resultItem = nil, nil
    local bestScore = -1

    local function inspectText(raw, obj, priority)
        local text = tostring(raw or '')
        if text == '' then return end
        text = text:gsub('&lt;', '<'):gsub('&gt;', '>')
        text = text:gsub('&LT;', '<'):gsub('&GT;', '>')
        -- Only trust the *Gifting* context, not unrelated items displayed
        -- in the shop behind the gift window.
        local lc = text:lower()
        if not lc:find('gifting', 1, true) then return end

        local username = text:match('%[([^%]]+)%]')
        local giftItem
        -- The game's footer is: Gifting [username] <Permanent Dragon>
        -- or: Gifting [username] <Soulfire>.
        for rawItem in text:gmatch('<([^<>]+)>') do
            local found = recognizedGiftItem(rawItem)
            if found then giftItem = found end
        end

        -- Fallback for labels with unexpected markup or extra > characters.
        if not giftItem then
            local afterGifting = text:sub((lc:find('gifting', 1, true) or 0) + 7)
            local raw = afterGifting:match('[Pp][Ee][Rr][Mm][Aa][Nn][Ee][Nn][Tt]%s+([%w%s%+%-]+)')
            if raw then
                giftItem = recognizedGiftItem(raw)
            end
        end
        -- Some versions escape the brackets or omit them entirely.
        if not giftItem then
            local searchRegion = lc:match('gifting.*') or lc
            if searchRegion:find('soulfire', 1, true) then
                giftItem = SoulfireGiftName
            elseif searchRegion:find('ultimate bundle', 1, true) then
                giftItem = '2026 Ultimate Bundle'
            else
                -- Exact match on new SKUs, longest first, only inside Gifting context.
                for _, item in ipairs({
                    'x10 Chromatic Winter 2026 Box',
                    'x3 Chromatic Winter 2026 Box',
                    'x1 Chromatic Winter 2026 Box'
                }) do
                    if searchRegion:find(item:lower(), 1, true) then
                        giftItem = item
                        break
                    end
                end
                if not giftItem then
                    for item in pairs(PermPriceNumbers) do
                        if searchRegion:find('<permanent ' .. item:lower() .. '>', 1, true)
                            or searchRegion:find('<' .. item:lower() .. '>', 1, true) then
                            giftItem = item
                            break
                        end
                    end
                end
            end
        end

        if username and not resultUser then resultUser = username end
        if giftItem then
            local score = priority or 0
            if obj and obj.Name == 'Context' then score = score + 100 end
            if username then score = score + 20 end
            if score > bestScore then
                bestScore = score
                resultItem = giftItem
                if username then resultUser = username end
            end
        end
    end

    local function inspectObject(obj, priority)
        if not obj or not (obj:IsA('TextLabel') or obj:IsA('TextButton') or obj:IsA('TextBox')) then return end
        pcall(function() inspectText(obj.Text, obj, priority) end)
        pcall(function() inspectText(obj.ContentText, obj, priority) end)
    end

    -- Inspect the *exact* live context first. Do not discard it just because
    -- an animation temporarily makes the footer invisible.
    local window = giftWindow:FindFirstChild('Window', true)
    local footer = window and window:FindFirstChild('Footer', true)
    local context = footer and footer:FindFirstChild('Context', true)
    inspectObject(context, 1000)

    for _, obj in ipairs(giftWindow:GetDescendants()) do
        if obj ~= context and (obj:IsA('TextLabel') or obj:IsA('TextButton') or obj:IsA('TextBox')) then
            inspectObject(obj, obj.Name == 'Context' and 700 or 100)
        end
    end
    return resultUser, resultItem
end

local function giftSelectionError()
    warn('[dkhang script V3] Cannot detect GiftWindow selected item. No fallback to Rocket.')
    pcall(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Gift selection',
            Text = 'Khong doc duoc ten qua. Hay mo lai cua so Gift va thu lai.',
            Duration = 5
        })
    end)
end

local function getGiftContext(isAuto)
    local targetUser = TargetList[currentTargetIndex] or 'Unknown'

    -- Warning -> Equip is a separate flow and always has an explicit item.
    if WarningFruitOverride then
        return targetUser, recognizedGiftItem(WarningFruitOverride)
    end

    -- This snapshot is taken right when the player presses Gift.
    -- Never replace it during the 2.2-second loading animation.
    if PendingGiftContext and not isAuto then
        return PendingGiftContext.targetUser or targetUser,
            recognizedGiftItem(PendingGiftContext.itemName)
    end

    local giftWindow = playerGui:FindFirstChild('GiftWindow')
    local liveUser, liveItem = getVisibleGiftSelection(giftWindow)
    if liveUser and liveUser ~= '' and not isAuto then targetUser = liveUser end
    if isAuto then targetUser = TargetList[currentTargetIndex] or 'Unknown' end

    -- Nil means "not identified". Never pretend the gift was Rocket.
    return targetUser, recognizedGiftItem(liveItem)
end

--------------------------------------------------
-- CONTROL PANEL UI & PICKER UI
--------------------------------------------------
local refreshPickerColumns = nil

local function createControlPanel()
    local old = playerGui:FindFirstChild("FakeGiftControlPanel")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "FakeGiftControlPanel"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 9999999
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = playerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Position = UDim2.fromOffset(50, 100)
    mainFrame.Size = UDim2.fromOffset(260, 395)
    mainFrame.BackgroundColor3 = Color3.fromRGB(28, 29, 34)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Visible = configData.isMainUIVisible
    mainFrame.ZIndex = 1
    mainFrame.Parent = gui

    -- Rescue toggle remains visible outside MainFrame even when menu is hidden.
    local menuToggle = Instance.new("TextButton")
    menuToggle.Name = "MenuToggle"
    menuToggle.Position = UDim2.fromOffset(50, 62)
    menuToggle.Size = UDim2.fromOffset(116, 30)
    menuToggle.BackgroundColor3 = Color3.fromRGB(65, 96, 235)
    menuToggle.BorderSizePixel = 0
    menuToggle.Font = Enum.Font.BuilderSansBold
    menuToggle.TextSize = 13
    menuToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    menuToggle.ZIndex = 100
    menuToggle.Parent = gui
    Instance.new("UICorner", menuToggle).CornerRadius = UDim.new(0, 7)

    local function setMenuVisible(value)
        mainFrame.Visible = value
        if value and mergedBridge.hideAvatar then mergedBridge.hideAvatar() end
        configData.isMainUIVisible = value
        menuToggle.Text = value and "An Menu" or "Mo Menu"
        if not value then
            local picker = gui:FindFirstChild("PickerFrame")
            if picker then picker.Visible = false end
        end
        saveConfig()
    end
    menuToggle.Activated:Connect(function()
        setMenuVisible(not mainFrame.Visible)
    end)
    mergedBridge.setGiftVisible = setMenuVisible
    -- Startup: deliberately visible regardless of saved config.
    setMenuVisible(true)

    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(60, 62, 72)
    stroke.Thickness = 1.5
    stroke.Parent = mainFrame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.fromOffset(0, 5)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.BuilderSansBold
    title.Text = "dkhang script"
    title.TextSize = 15
    title.TextColor3 = Color3.fromRGB(240, 240, 245)
    title.ZIndex = 2
    title.Parent = mainFrame

    local noteBox = Instance.new("TextBox")
    noteBox.Position = UDim2.fromOffset(15, 38)
    noteBox.Size = UDim2.new(1, -30, 0, 26)
    noteBox.BackgroundColor3 = Color3.fromRGB(40, 42, 50)
    noteBox.Font = Enum.Font.BuilderSans
    noteBox.PlaceholderText = "Nhập lời nhắn khi gift..."
    noteBox.Text = giftNoteText
    noteBox.TextSize = 12
    noteBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    noteBox.ZIndex = 2
    noteBox.Parent = mainFrame
    Instance.new("UICorner", noteBox).CornerRadius = UDim.new(0, 6)

    noteBox:GetPropertyChangedSignal("Text"):Connect(function()
        giftNoteText = noteBox.Text
        configData.giftNoteText = giftNoteText
        saveConfig()
    end)

    local robuxBox = Instance.new("TextBox")
    robuxBox.Position = UDim2.fromOffset(15, 70)
    robuxBox.Size = UDim2.new(1, -30, 0, 26)
    robuxBox.BackgroundColor3 = Color3.fromRGB(40, 42, 50)
    robuxBox.Font = Enum.Font.BuilderSans
    robuxBox.PlaceholderText = "Robux amount..."
    robuxBox.Text = tostring(currentRobux)
    robuxBox.TextSize = 13
    robuxBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    robuxBox.ZIndex = 2
    robuxBox.Parent = mainFrame
    Instance.new("UICorner", robuxBox).CornerRadius = UDim.new(0, 6)

    local applyBtn = Instance.new("TextButton")
    applyBtn.Position = UDim2.fromOffset(15, 102)
    applyBtn.Size = UDim2.new(1, -30, 0, 24)
    applyBtn.BackgroundColor3 = Color3.fromRGB(65, 96, 235)
    applyBtn.Font = Enum.Font.BuilderSansMedium
    applyBtn.Text = "Apply Robux"
    applyBtn.TextSize = 12
    applyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    applyBtn.ZIndex = 2
    applyBtn.Parent = mainFrame
    Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 6)

    applyBtn.Activated:Connect(function()
        local val = tonumber(robuxBox.Text)
        if val then
            currentRobux = val
            configData.currentRobux = currentRobux
            saveConfig()
            applyBtn.Text = "Applied!"
            task.wait(0.8)
            applyBtn.Text = "Apply Robux"
        end
    end)

    local speedHeader = Instance.new("TextLabel")
    speedHeader.Position = UDim2.fromOffset(15, 130)
    speedHeader.Size = UDim2.new(1, -30, 0, 16)
    speedHeader.BackgroundTransparency = 1
    speedHeader.Font = Enum.Font.BuilderSansBold
    speedHeader.Text = "Chọn Tốc Độ:"
    speedHeader.TextSize = 11
    speedHeader.TextColor3 = Color3.fromRGB(200, 200, 210)
    speedHeader.TextXAlignment = Enum.TextXAlignment.Left
    speedHeader.ZIndex = 2
    speedHeader.Parent = mainFrame

    local speedScrolling = Instance.new("ScrollingFrame")
    speedScrolling.Position = UDim2.fromOffset(15, 148)
    speedScrolling.Size = UDim2.new(1, -30, 0, 40)
    speedScrolling.BackgroundColor3 = Color3.fromRGB(35, 37, 45)
    speedScrolling.BorderSizePixel = 0
    speedScrolling.CanvasSize = UDim2.new(0, 0, 0, 3 * 24)
    speedScrolling.ScrollBarThickness = 4
    speedScrolling.ZIndex = 2
    speedScrolling.Parent = mainFrame
    Instance.new("UICorner", speedScrolling).CornerRadius = UDim.new(0, 6)

    local uiList2 = Instance.new("UIListLayout")
    uiList2.SortOrder = Enum.SortOrder.LayoutOrder
    uiList2.Parent = speedScrolling

    local speeds = {"Fast", "Medium", "Slow"}
    for _, spd in ipairs(speeds) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -4, 0, 22)
        btn.BackgroundColor3 = (spd == selectedSpeed) and Color3.fromRGB(65, 96, 235) or Color3.fromRGB(45, 47, 55)
        btn.Font = Enum.Font.BuilderSans
        btn.Text = "  " .. spd
        btn.TextSize = 11
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.ZIndex = 3
        btn.Parent = speedScrolling
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        btn.Activated:Connect(function()
            selectedSpeed = spd
            for _, child in ipairs(speedScrolling:GetChildren()) do
                if child:IsA("TextButton") then
                    child.BackgroundColor3 = (child.Text:gsub("^%s+", "") == selectedSpeed) and Color3.fromRGB(65, 96, 235) or Color3.fromRGB(45, 47, 55)
                end
            end
        end)
    end

    local autoGiftBtn = Instance.new("TextButton")
    autoGiftBtn.Position = UDim2.fromOffset(15, 194)
    autoGiftBtn.Size = UDim2.new(1, -30, 0, 26)
    autoGiftBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
    autoGiftBtn.Font = Enum.Font.BuilderSansBold
    autoGiftBtn.Text = "Auto Gift: OFF"
    autoGiftBtn.TextSize = 12
    autoGiftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    autoGiftBtn.ZIndex = 2
    autoGiftBtn.Parent = mainFrame
    Instance.new("UICorner", autoGiftBtn).CornerRadius = UDim.new(0, 6)

    autoGiftBtn.Activated:Connect(function()
        autoGiftEnabled = not autoGiftEnabled
        if autoGiftEnabled then
            autoGiftBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
            autoGiftBtn.Text = "Auto Gift: ON"
        else
            autoGiftBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
            autoGiftBtn.Text = "Auto Gift: OFF"
        end
    end)

    local plusModeToggleBtn = Instance.new("TextButton")
    plusModeToggleBtn.Position = UDim2.fromOffset(15, 226)
    plusModeToggleBtn.Size = UDim2.new(1, -30, 0, 26)
    plusModeToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 47, 55)
    plusModeToggleBtn.Font = Enum.Font.BuilderSansBold
    plusModeToggleBtn.Text = "Plus Mode: " .. plusMode
    plusModeToggleBtn.TextSize = 11
    plusModeToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    plusModeToggleBtn.ZIndex = 2
    plusModeToggleBtn.Parent = mainFrame
    Instance.new("UICorner", plusModeToggleBtn).CornerRadius = UDim.new(0, 6)

    plusModeToggleBtn.Activated:Connect(function()
        if plusMode == "Normal" then
            plusMode = "RobloxPlus"
        elseif plusMode == "RobloxPlus" then
            plusMode = "Promo"
        else
            plusMode = "Normal"
        end

        configData.plusMode = plusMode
        saveConfig()
        plusModeToggleBtn.Text = "Plus Mode: " .. plusMode

        if plusMode ~= "RobloxPlus" then
            clearPlusBadges()
        end
    end)

    local pickerFrame = Instance.new("Frame")
    pickerFrame.Name = "PickerFrame"
    pickerFrame.Position = UDim2.fromOffset(320, 100)
    pickerFrame.Size = UDim2.fromOffset(340, 290)
    pickerFrame.BackgroundColor3 = Color3.fromRGB(28, 29, 34)
    pickerFrame.BorderSizePixel = 0
    pickerFrame.Active = true
    pickerFrame.Draggable = true
    pickerFrame.Visible = false
    pickerFrame.ZIndex = 1
    pickerFrame.Parent = gui

    Instance.new("UICorner", pickerFrame).CornerRadius = UDim.new(0, 12)

    local pickerStroke = Instance.new("UIStroke")
    pickerStroke.Color = Color3.fromRGB(60, 62, 72)
    pickerStroke.Thickness = 1.5
    pickerStroke.Parent = pickerFrame

    local pickerTitle = Instance.new("TextLabel")
    pickerTitle.Size = UDim2.new(1, 0, 0, 30)
    pickerTitle.Position = UDim2.fromOffset(0, 5)
    pickerTitle.BackgroundTransparency = 1
    pickerTitle.Font = Enum.Font.BuilderSansBold
    pickerTitle.Text = "Chọn Trái Fake Owner"
    pickerTitle.TextSize = 13
    pickerTitle.TextColor3 = Color3.fromRGB(240, 240, 245)
    pickerTitle.ZIndex = 2
    pickerTitle.Parent = pickerFrame

    local col1Label = Instance.new("TextLabel")
    col1Label.Position = UDim2.fromOffset(12, 38)
    col1Label.Size = UDim2.fromOffset(150, 18)
    col1Label.BackgroundTransparency = 1
    col1Label.Font = Enum.Font.BuilderSansBold
    col1Label.Text = "Tất Cả Trái"
    col1Label.TextSize = 11
    col1Label.TextColor3 = Color3.fromRGB(200, 200, 210)
    col1Label.TextXAlignment = Enum.TextXAlignment.Left
    col1Label.ZIndex = 2
    col1Label.Parent = pickerFrame

    local col1Scroll = Instance.new("ScrollingFrame")
    col1Scroll.Position = UDim2.fromOffset(12, 60)
    col1Scroll.Size = UDim2.fromOffset(150, 220)
    col1Scroll.BackgroundColor3 = Color3.fromRGB(35, 37, 45)
    col1Scroll.BorderSizePixel = 0
    col1Scroll.CanvasSize = UDim2.new(0, 0, 0, #AllItemsList * 24)
    col1Scroll.ScrollBarThickness = 4
    col1Scroll.ZIndex = 2
    col1Scroll.Parent = pickerFrame
    Instance.new("UICorner", col1Scroll).CornerRadius = UDim.new(0, 6)
    
    local layout1 = Instance.new("UIListLayout")
    layout1.SortOrder = Enum.SortOrder.LayoutOrder
    layout1.Parent = col1Scroll

    local col2Label = Instance.new("TextLabel")
    col2Label.Position = UDim2.fromOffset(178, 38)
    col2Label.Size = UDim2.fromOffset(150, 18)
    col2Label.BackgroundTransparency = 1
    col2Label.Font = Enum.Font.BuilderSansBold
    col2Label.Text = "Đang Chọn (Fake)"
    col2Label.TextSize = 11
    col2Label.TextColor3 = Color3.fromRGB(85, 255, 85)
    col2Label.TextXAlignment = Enum.TextXAlignment.Left
    col2Label.ZIndex = 2
    col2Label.Parent = pickerFrame

    local col2Scroll = Instance.new("ScrollingFrame")
    col2Scroll.Position = UDim2.fromOffset(178, 60)
    col2Scroll.Size = UDim2.fromOffset(150, 220)
    col2Scroll.BackgroundColor3 = Color3.fromRGB(35, 37, 45)
    col2Scroll.BorderSizePixel = 0
    col2Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    col2Scroll.ScrollBarThickness = 4
    col2Scroll.ZIndex = 2
    col2Scroll.Parent = pickerFrame
    Instance.new("UICorner", col2Scroll).CornerRadius = UDim.new(0, 6)
    
    local layout2 = Instance.new("UIListLayout")
    layout2.SortOrder = Enum.SortOrder.LayoutOrder
    layout2.Parent = col2Scroll

    local refreshColumns
    refreshColumns = function()
        for _, child in ipairs(col1Scroll:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        for _, child in ipairs(col2Scroll:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end

        local count1, count2 = 0, 0

        for _, itemName in ipairs(AllItemsList) do
            local isSelected = selectedItemsMap[itemName] == true

            if not isSelected then
                count1 = count1 + 1
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -4, 0, 22)
                btn.BackgroundColor3 = Color3.fromRGB(45, 47, 55)
                btn.Font = Enum.Font.BuilderSans
                btn.Text = " " .. itemName
                btn.TextSize = 11
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.TextXAlignment = Enum.TextXAlignment.Left
                btn.ZIndex = 3
                btn.Parent = col1Scroll
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

                btn.Activated:Connect(function()
                    selectedItemsMap[itemName] = true
                    configData.selectedItemsMap = selectedItemsMap
                    saveConfig()
                    refreshColumns()
                end)
            else
                count2 = count2 + 1
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -4, 0, 22)
                btn.BackgroundColor3 = Color3.fromRGB(65, 96, 235)
                btn.Font = Enum.Font.BuilderSansBold
                btn.Text = " " .. itemName
                btn.TextSize = 11
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.TextXAlignment = Enum.TextXAlignment.Left
                btn.ZIndex = 3
                btn.Parent = col2Scroll
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

                btn.Activated:Connect(function()
                    selectedItemsMap[itemName] = nil
                    configData.selectedItemsMap = selectedItemsMap
                    saveConfig()
                    refreshColumns()
                end)
            end
        end

        col1Scroll.CanvasSize = UDim2.new(0, 0, 0, count1 * 24)
        col2Scroll.CanvasSize = UDim2.new(0, 0, 0, count2 * 24)
    end

    refreshColumns()
    refreshPickerColumns = refreshColumns

    local permFakeBtn = Instance.new("TextButton")
    permFakeBtn.Position = UDim2.fromOffset(15, 258)
    permFakeBtn.Size = UDim2.new(1, -30, 0, 26)
    permFakeBtn.BackgroundColor3 = Color3.fromRGB(50, 52, 62)
    permFakeBtn.Font = Enum.Font.BuilderSansBold
    permFakeBtn.Text = "Chọn PermFake"
    permFakeBtn.TextSize = 12
    permFakeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    permFakeBtn.ZIndex = 2
    permFakeBtn.Parent = mainFrame
    Instance.new("UICorner", permFakeBtn).CornerRadius = UDim.new(0, 6)

    permFakeBtn.Activated:Connect(function()
        pickerFrame.Visible = not pickerFrame.Visible
    end)

    local toggleFakeBtn = Instance.new("TextButton")
    toggleFakeBtn.Position = UDim2.fromOffset(15, 290)
    toggleFakeBtn.Size = UDim2.new(1, -30, 0, 26)
    toggleFakeBtn.BackgroundColor3 = Color3.fromRGB(45, 47, 55)
    toggleFakeBtn.Font = Enum.Font.BuilderSansBold
    toggleFakeBtn.Text = "Fake Owner"
    toggleFakeBtn.TextSize = 12
    toggleFakeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleFakeBtn.ZIndex = 2
    toggleFakeBtn.Parent = mainFrame
    Instance.new("UICorner", toggleFakeBtn).CornerRadius = UDim.new(0, 6)

    local statusIndicator = Instance.new("Frame")
    statusIndicator.Name = "StatusIndicator"
    statusIndicator.AnchorPoint = Vector2.new(1, 0.5)
    statusIndicator.Position = UDim2.new(1, -10, 0.5, 0)
    statusIndicator.Size = UDim2.fromOffset(10, 10)
    statusIndicator.BackgroundColor3 = fakeOwnerEnabled and Color3.fromRGB(50, 220, 50) or Color3.fromRGB(220, 50, 50)
    statusIndicator.BorderSizePixel = 0
    statusIndicator.ZIndex = 3
    statusIndicator.Parent = toggleFakeBtn
    Instance.new("UICorner", statusIndicator).CornerRadius = UDim.new(1, 0)

    toggleFakeBtn.Activated:Connect(function()
        fakeOwnerEnabled = not fakeOwnerEnabled
        configData.fakeOwnerEnabled = fakeOwnerEnabled
        saveConfig()

        if fakeOwnerEnabled then
            statusIndicator.BackgroundColor3 = Color3.fromRGB(50, 220, 50)
        else
            statusIndicator.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
        end
    end)

    local hotkeyBtn = Instance.new("TextButton")
    hotkeyBtn.Position = UDim2.fromOffset(15, 322)
    hotkeyBtn.Size = UDim2.new(1, -30, 0, 24)
    hotkeyBtn.BackgroundColor3 = Color3.fromRGB(50, 52, 62)
    hotkeyBtn.Font = Enum.Font.BuilderSansMedium
    hotkeyBtn.Text = "Hotkey: [" .. toggleKey.Name .. "]"
    hotkeyBtn.TextSize = 11
    hotkeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    hotkeyBtn.ZIndex = 2
    hotkeyBtn.Parent = mainFrame
    Instance.new("UICorner", hotkeyBtn).CornerRadius = UDim.new(0, 6)

    local isListening = false
    hotkeyBtn.Activated:Connect(function()
        if isListening then return end
        isListening = true
        hotkeyBtn.Text = "[...] Press Key..."
        hotkeyBtn.BackgroundColor3 = Color3.fromRGB(180, 90, 40)

        local connection
        connection = UserInputService.InputBegan:Connect(function(input, gpe)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                if input.KeyCode == Enum.KeyCode.K then
                    hotkeyBtn.Text = "K da danh cho Avatar"
                    task.delay(1.3, function()
                        if hotkeyBtn.Parent then
                            hotkeyBtn.Text = "Hotkey: [" .. toggleKey.Name .. "]"
                        end
                    end)
                    return
                end
                toggleKey = input.KeyCode
                configData.toggleKeyName = toggleKey.Name
                saveConfig()
                
                hotkeyBtn.Text = "Hotkey: [" .. toggleKey.Name .. "]"
                hotkeyBtn.BackgroundColor3 = Color3.fromRGB(50, 52, 62)
                isListening = false
                connection:Disconnect()
            end
        end)
    end)

    UserInputService.InputBegan:Connect(function(input, gpe)
        -- Hotkey works even when the game has handled RightShift.
        if isListening or UserInputService:GetFocusedTextBox() then return end
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == toggleKey then
            setMenuVisible(not mainFrame.Visible)
        end
    end)

    -- Combined script launcher: cosmetics are local-only and independent of gifting.
    local avatarOpenBtn = Instance.new("TextButton")
    avatarOpenBtn.Name = "OpenFakeAvatarV13"
    avatarOpenBtn.Position = UDim2.fromOffset(15, 353)
    avatarOpenBtn.Size = UDim2.new(1, -30, 0, 29)
    avatarOpenBtn.BackgroundColor3 = Color3.fromRGB(43, 120, 255)
    avatarOpenBtn.BorderSizePixel = 0
    avatarOpenBtn.Font = Enum.Font.BuilderSansBold
    avatarOpenBtn.TextSize = 12
    avatarOpenBtn.TextColor3 = Color3.fromRGB(255,255,255)
    avatarOpenBtn.Text = "FAKE AVATAR V13  [K]"
    avatarOpenBtn.ZIndex = 2
    avatarOpenBtn.Parent = mainFrame
    Instance.new("UICorner", avatarOpenBtn).CornerRadius = UDim.new(0, 6)
    avatarOpenBtn.Activated:Connect(function()
        if type(mergedBridge.setAvatarVisible) == "function" then
            mergedBridge.setAvatarVisible(true)
        else
            avatarOpenBtn.Text = "Avatar chua tai - xem console"
        end
    end)
end

createControlPanel()

--------------------------------------------------
-- WARNING CONTINUE -> ACTIVE / BUY -> HOTBAR ICON
-- Integrated directly into BFMagnet.
--------------------------------------------------
local WarningEquipFlow = false

local WarningPermFlowGuiName = "BFMagnetWarningPermFlow"
local WarningPermOverlayOffsetY = 60
local WarningPermBusy = false
local WarningPermOverlayGui = nil
local WarningPermOverlayButton = nil
local WarningPermCurrentDialog = nil
local WarningPermCurrentContinue = nil
local WarningPermPurchaseGui = nil

local function warningFindDialog()
    local dealer = playerGui:FindFirstChild("FruitShopAndDealer")
    if dealer then
        local dialog = dealer:FindFirstChild("WarningDialog", true)
        if dialog then
            return dialog
        end
    end
    return playerGui:FindFirstChild("WarningDialog", true)
end

local function warningFindContinue(dialog)
    if not dialog then return nil end

    local confirm = dialog:FindFirstChild("Confirm", true)
    if confirm and confirm:IsA("GuiButton") then
        return confirm
    end

    for _, obj in ipairs(dialog:GetDescendants()) do
        if obj:IsA("GuiButton") then
            local txt = ""
            pcall(function() txt = tostring(obj.Text or "") end)
            if txt:lower():find("continue", 1, true) then
                return obj
            end
        end
    end

    return nil
end

local function warningGetFruit(dialog)
    if not dialog then return nil end

    local result = nil
    local lastPos = -1

    -- Prefer literal <Fruit> in the warning text.
    for _, obj in ipairs(dialog:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local text = ""
            pcall(function() text = tostring(obj.Text or "") end)

            if text ~= "" then
                local at = 1
                while true do
                    local a, b, value = string.find(text, "<%s*([^<>]+)%s*>", at)
                    if not a then break end

                    value = value:gsub("^%s+", ""):gsub("%s+$", "")
                    value = value:gsub("^[Pp]ermanent%s+", "")
                    value = value:gsub("[%]%}>]+$", "")
                    value = value:gsub("^%s+", ""):gsub("%s+$", "")

                    if PermImages[value] and a >= lastPos then
                        result = value
                        lastPos = a
                    end

                    at = b + 1
                end
            end
        end
    end

    -- Fallback: inspect actual fruit names, taking the last one.
    for _, obj in ipairs(dialog:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local text = ""
            pcall(function() text = tostring(obj.Text or "") end)

            if text ~= "" then
                for fruitName in pairs(PermImages) do
                    local at = 1
                    while true do
                        local found = string.find(text, fruitName, at, true)
                        if not found then break end

                        if found >= lastPos then
                            result = fruitName
                            lastPos = found
                        end

                        at = found + #fruitName
                    end
                end
            end
        end
    end

    return result
end

local function warningFindHotbarContainer()
    local backpack = playerGui:FindFirstChild("Backpack", true)
    if not backpack then
        return nil
    end

    local hotbar = backpack:FindFirstChild("Hotbar", true)
    if not hotbar then
        return nil
    end

    return hotbar:FindFirstChild("Container", true)
end

local function warningFindSandIcon()
    local container = warningFindHotbarContainer()
    if not container then
        return nil
    end

    -- Same Sand identification used by the standalone icon changer.
    for _, slot in ipairs(container:GetChildren()) do
        local matched = false

        pcall(function()
            local itemName = slot:GetAttribute("ItemName")
            local toolTip = slot:GetAttribute("ToolTip")
            local itemId = slot:GetAttribute("ItemId")

            if tostring(itemName) == "Sand-Sand"
                or tostring(toolTip) == "Sand-Sand"
                or tonumber(itemId) == 53 then
                matched = true
            end
        end)

        if not matched then
            for _, obj in ipairs(slot:GetDescendants()) do
                if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                    local txt = ""
                    pcall(function() txt = tostring(obj.Text or "") end)
                    if txt == "Sand-Sand" or txt == "Sand" then
                        matched = true
                        break
                    end
                end
            end
        end

        if matched then
            local image = slot:FindFirstChild("Image", true)
            if image and (image:IsA("ImageLabel") or image:IsA("ImageButton")) then
                return image
            end
        end
    end

    -- Fallback: find the current Sand asset.
    local sandAsset = PermImages["Sand"]
    for _, obj in ipairs(container:GetDescendants()) do
        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            local current = ""
            pcall(function() current = tostring(obj.Image or "") end)
            if current == sandAsset then
                return obj
            end
        end
    end

    return nil
end

local function warningChangeHotbarIcon(fruitName)
    local assetId = PermImages[fruitName]
    if not assetId then
        return false
    end

    local image = warningFindSandIcon()
    if not image then
        return false
    end

    return pcall(function()
        image.Image = assetId
        image.ImageColor3 = Color3.new(1, 1, 1)
        image.ImageRectOffset = Vector2.new(0, 0)
        image.ImageRectSize = Vector2.new(0, 0)
    end)
end

local function warningDestroyPurchase()
    if WarningPermPurchaseGui then
        pcall(function() WarningPermPurchaseGui:Destroy() end)
        WarningPermPurchaseGui = nil
    end
end

local function warningBuyFruit(fruitName, buyButton)
    if not selectedItemsMap then
        return false
    end

    selectedItemsMap[fruitName] = true
    configData.selectedItemsMap = selectedItemsMap
    saveConfig()

    -- Rebuild the actual BFMagnet picker so the fruit moves to Active.
    if refreshPickerColumns then
        pcall(refreshPickerColumns)
    end

    -- Wait for the active column/UI to rebuild, then change the hotbar icon.
    for _ = 1, 60 do
        if refreshPickerColumns then
            pcall(refreshPickerColumns)
        end

        if selectedItemsMap[fruitName] == true and warningChangeHotbarIcon(fruitName) then
            return true
        end

        task.wait(0.05)
    end

    return false
end

local function warningCreatePurchasePrompt(fruitName)
    warningDestroyPurchase()

    local imageId = giftImageFor(fruitName) or ""

    local gui = Instance.new("ScreenGui")
    gui.Name = "WarningPermPurchaseMock"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 30000000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.Parent = playerGui
    WarningPermPurchaseGui = gui

    local dim = Instance.new("Frame")
    dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    dim.BackgroundTransparency = 0.38
    dim.BorderSizePixel = 0
    dim.Size = UDim2.fromScale(1, 1)
    dim.ZIndex = 1
    dim.Parent = gui

    local window = Instance.new("Frame")
    window.Name = "Window"
    window.AnchorPoint = Vector2.new(0.5, 0.5)
    window.Position = UDim2.fromScale(0.5, 0.5)
    window.Size = UDim2.fromOffset(458, 222)
    window.BackgroundColor3 = Color3.fromRGB(28, 29, 34)
    window.BorderSizePixel = 0
    window.ZIndex = 10
    window.Parent = gui

    Instance.new("UICorner", window).CornerRadius = UDim.new(0, 14)

    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(55, 56, 64)
    outline.Thickness = 1
    outline.Parent = window

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(22, 17)
    title.Size = UDim2.fromOffset(260, 32)
    title.Font = Enum.Font.BuilderSansBold
    title.Text = "Buy item"
    title.TextSize = 20
    title.TextColor3 = Color3.fromRGB(235, 235, 240)
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 11
    title.Parent = window

    local close = Instance.new("TextButton")
    close.BackgroundTransparency = 1
    close.AnchorPoint = Vector2.new(1, 0)
    close.Position = UDim2.new(1, -15, 0, 15)
    close.Size = UDim2.fromOffset(30, 30)
    close.Font = Enum.Font.BuilderSans
    close.Text = "×"
    close.TextSize = 26
    close.TextColor3 = Color3.fromRGB(235, 235, 240)
    close.ZIndex = 12
    close.Parent = window
    close.Activated:Connect(warningDestroyPurchase)

    local iconFrame = Instance.new("Frame")
    iconFrame.Position = UDim2.fromOffset(22, 64)
    iconFrame.Size = UDim2.fromOffset(72, 72)
    iconFrame.BackgroundTransparency = 1
    iconFrame.ZIndex = 11
    iconFrame.Parent = window

    local icon = Instance.new("ImageLabel")
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    icon.Position = UDim2.fromScale(0.5, 0.5)
    icon.Size = UDim2.fromScale(0.92, 0.92)
    icon.BackgroundTransparency = 1
    icon.ScaleType = Enum.ScaleType.Fit
    icon.Image = imageId
    icon.ZIndex = 12
    icon.Parent = iconFrame

    local itemName = Instance.new("TextLabel")
    itemName.BackgroundTransparency = 1
    itemName.Position = UDim2.fromOffset(102, 66)
    itemName.Size = UDim2.fromOffset(320, 24)
    itemName.Font = Enum.Font.BuilderSansBold
    itemName.Text = fruitName
    itemName.TextSize = 15
    itemName.TextColor3 = Color3.fromRGB(240, 240, 245)
    itemName.TextXAlignment = Enum.TextXAlignment.Left
    itemName.ZIndex = 11
    itemName.Parent = window

    local info = Instance.new("TextLabel")
    info.BackgroundTransparency = 1
    info.Position = UDim2.fromOffset(102, 92)
    info.Size = UDim2.fromOffset(330, 55)
    info.Font = Enum.Font.BuilderSans
    info.Text = "This fruit is not in Active.\nBuy it to add it to Active and change the hotbar icon."
    info.TextSize = 12
    info.TextWrapped = true
    info.TextColor3 = Color3.fromRGB(170, 170, 178)
    info.TextXAlignment = Enum.TextXAlignment.Left
    info.ZIndex = 11
    info.Parent = window

    local buy = Instance.new("TextButton")
    buy.Name = "Buy"
    buy.Position = UDim2.fromOffset(20, 160)
    buy.Size = UDim2.new(1, -40, 0, 40)
    buy.BackgroundColor3 = Color3.fromRGB(65, 96, 235)
    buy.BorderSizePixel = 0
    buy.AutoButtonColor = true
    buy.Font = Enum.Font.BuilderSansMedium
    buy.Text = "Buy"
    buy.TextSize = 15
    buy.TextColor3 = Color3.new(1, 1, 1)
    buy.ZIndex = 11
    buy.Parent = window
    Instance.new("UICorner", buy).CornerRadius = UDim.new(0, 8)

    buy.Activated:Connect(function()
        if WarningPermBusy then return end
        WarningPermBusy = true
        buy.Active = false
        buy.AutoButtonColor = false
        buy.Text = "Adding..."

        task.spawn(function()
            local ok = warningBuyFruit(fruitName, buy)

            if ok then
                warningDestroyPurchase()
            else
                buy.Active = true
                buy.AutoButtonColor = true
                buy.Text = "Buy"
            end

            WarningPermBusy = false
        end)
    end)
end

local WarningOriginalPurchaseMock = nil

local function warningHandleContinue()
    if WarningPermBusy then return end

    local dialog = WarningPermCurrentDialog or warningFindDialog()
    if not dialog then return end

    local fruitName = warningGetFruit(dialog)
    if not fruitName then return end

    WarningPermBusy = true

    if selectedItemsMap and selectedItemsMap[fruitName] == true then
        -- Already Active: only change the fake hotbar icon.
        for _ = 1, 60 do
            if warningChangeHotbarIcon(fruitName) then
                break
            end
            task.wait(0.05)
        end

        WarningPermBusy = false
        return
    end

    -- Not Active:
    -- Call the ORIGINAL BFMagnet PurchaseMock. No replacement purchase UI.
    if not WarningOriginalPurchaseMock then
        warn("[WarningPermFlow] Original makePurchaseMock is not ready.")
        WarningPermBusy = false
        return
    end

    -- Mark this PurchaseMock instance as the special Warning -> Equip flow.
    -- The flag is consumed by the original executeBuy() when Buy is pressed.
    WarningEquipFlow = true

    -- makePurchaseMock() uses getGiftContext() to determine which item it
    -- displays. Temporarily override only that value for this one call.
    WarningFruitOverride = fruitName

    local finished = false

    local ok, err = pcall(function()
        WarningOriginalPurchaseMock(false, function()
            -- This callback belongs to the original BFMagnet purchase flow.
            -- After the original PurchaseMock has completed, move the fruit
            -- into Active and update the fake hotbar icon.
            selectedItemsMap[fruitName] = true
            configData.selectedItemsMap = selectedItemsMap
            saveConfig()

            if refreshPickerColumns then
                pcall(refreshPickerColumns)
            end

            for _ = 1, 60 do
                if warningChangeHotbarIcon(fruitName) then
                    break
                end

                if refreshPickerColumns then
                    pcall(refreshPickerColumns)
                end

                task.wait(0.05)
            end

            finished = true
        end)
    end)

    WarningFruitOverride = nil

    if not ok then
        warn("[WarningPermFlow] makePurchaseMock error:", err)
        WarningEquipFlow = false
    end

    WarningPermBusy = false
end

local function warningSetupOverlay()
    if WarningPermOverlayGui and WarningPermOverlayGui.Parent then
        return
    end

    local old = playerGui:FindFirstChild(WarningPermFlowGuiName)
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = WarningPermFlowGuiName
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 10000000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.Parent = playerGui
    WarningPermOverlayGui = gui

    local overlay = Instance.new("TextButton")
    overlay.Name = "ContinueOverlay"
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel = 0
    overlay.Text = ""
    overlay.TextTransparency = 1
    overlay.AutoButtonColor = false
    overlay.Active = true
    overlay.Selectable = true
    overlay.Modal = true
    overlay.Visible = false
    overlay.ZIndex = 20000000
    overlay.Parent = gui
    WarningPermOverlayButton = overlay

    overlay.Activated:Connect(function()
        task.spawn(warningHandleContinue)
    end)
end

warningSetupOverlay()

RunService.RenderStepped:Connect(function()
    local dialog = warningFindDialog()
    WarningPermCurrentDialog = dialog

    if not dialog then
        WarningPermCurrentContinue = nil
        if WarningPermOverlayButton then
            WarningPermOverlayButton.Visible = false
        end
        return
    end

    local continueButton = warningFindContinue(dialog)
    WarningPermCurrentContinue = continueButton

    if continueButton and continueButton.Parent then
        local p = continueButton.AbsolutePosition
        local s = continueButton.AbsoluteSize

        WarningPermOverlayButton.Position = UDim2.fromOffset(p.X, p.Y + WarningPermOverlayOffsetY)
        WarningPermOverlayButton.Size = UDim2.fromOffset(s.X, s.Y)
        WarningPermOverlayButton.Visible = true

        -- Give the overlay the input layer while Warning is open.
        pcall(function()
            continueButton.Active = false
            continueButton.AutoButtonColor = false
        end)
    else
        WarningPermOverlayButton.Visible = false
    end
end)

--------------------------------------------------
-- TOP NOTIFICATION ANIMATION
--------------------------------------------------
local function showEquipNotification()
    local old = playerGui:FindFirstChild("EquipSuccessNotifGui")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "EquipSuccessNotifGui"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 5000000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.Parent = playerGui

    local notif = Instance.new("TextLabel")
    notif.Name = "EquipSuccess"
    notif.AnchorPoint = Vector2.new(0.5, 0)
    notif.Position = UDim2.new(0.5, 0, 0, -50)
    notif.Size = UDim2.new(0, 800, 0, 32)
    notif.BackgroundTransparency = 1
    notif.Font = Enum.Font.SourceSansBold
    notif.Text = "Successfully Equip!"
    notif.TextSize = 25
    notif.TextColor3 = Color3.fromRGB(85, 255, 85)
    notif.TextStrokeTransparency = 0.2
    notif.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    notif.ZIndex = 10
    notif.Parent = gui

    task.spawn(function()
        -- Same entrance animation/timing as the normal success notification.
        local enter = TweenService:Create(
            notif,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 48) }
        )
        enter:Play()

        task.wait(0.8)

        local settle = TweenService:Create(
            notif,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 78) }
        )
        settle:Play()

        task.wait(3.5)

        local lift = TweenService:Create(
            notif,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 70) }
        )
        lift:Play()
        lift.Completed:Wait()

        local exit = TweenService:Create(
            notif,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.In),
            {
                Position = UDim2.new(1.4, 0, 0, 70),
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }
        )
        exit:Play()
        exit.Completed:Wait()

        gui:Destroy()
    end)
end

local function showTopNotifications(playerNameVal, fruitName)
    local old = playerGui:FindFirstChild("TopNotifGui")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "TopNotifGui"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 5000000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.Parent = playerGui

    local displayName2 = fruitName

    if fruitName == "x1 Chromatic Magnet 2026 Box" then
        displayName2 = "x1 Chromatic Box"
    elseif fruitName == "x3 Chromatic Magnet 2026 Box" then
        displayName2 = "x3 Chromatic Box"
    elseif fruitName == "x10 Chromatic Magnet 2026 Box" then
        displayName2 = "x10 Chromatic Box"
    end

    local notif1 = Instance.new("TextLabel")
    notif1.Name = "Notif1"
    notif1.AnchorPoint = Vector2.new(0.5, 0)
    notif1.Position = UDim2.new(0.5, 0, 0, -50)
    notif1.Size = UDim2.new(0, 800, 0, 32)
    notif1.BackgroundTransparency = 1
    notif1.Font = Enum.Font.SourceSansBold
    notif1.RichText = true
    local newGiftType = fruitName == '2026 Ultimate Bundle'
        or tostring(fruitName):find('Chromatic Winter 2026 Box', 1, true) ~= nil
    local giftPrefix = (fruitName == SoulfireGiftName or newGiftType) and "" or "Permanent "
    if fruitName == SoulfireGiftName then displayName2 = "Soulfire" end
    notif1.Text = 'Sending gift <font color="rgb(247, 210, 0)">&lt;' .. giftPrefix .. displayName2 .. '&gt;</font> to ' .. playerNameVal .. '...'
    notif1.TextSize = 25
    notif1.TextColor3 = Color3.fromRGB(255, 255, 255)
    notif1.TextStrokeTransparency = 0.2
    notif1.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    notif1.ZIndex = 10
    notif1.Parent = gui

    local notif2 = Instance.new("TextLabel")
    notif2.Name = "Notif2"
    notif2.AnchorPoint = Vector2.new(0.5, 0)
    notif2.Position = UDim2.new(0.5, 0, 0, -50)
    notif2.Size = UDim2.new(0, 800, 0, 32)
    notif2.BackgroundTransparency = 1
    notif2.Font = Enum.Font.SourceSansBold
    notif2.Text = "Gift sent successfully!"
    notif2.TextSize = 25
    notif2.TextColor3 = Color3.fromRGB(85, 255, 85)
    notif2.TextStrokeTransparency = 0.2
    notif2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    notif2.ZIndex = 10
    notif2.Parent = gui

    task.spawn(function()
        local t1 = TweenService:Create(
            notif1,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 48) }
        )
        t1:Play()

        task.wait(0.8)
        local t2 = TweenService:Create(
            notif2,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 78) }
        )
        t2:Play()

        task.wait(3.5)

        local up1 = TweenService:Create(
            notif1,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 40) }
        )
        local up2 = TweenService:Create(
            notif2,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Position = UDim2.new(0.5, 0, 0, 70) }
        )
        up1:Play()
        up2:Play()
        up2.Completed:Wait()

        local exit1 = TweenService:Create(
            notif1,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.In),
            { Position = UDim2.new(-0.4, 0, 0, 40), TextTransparency = 1, TextStrokeTransparency = 1 }
        )
        exit1:Play()

        task.wait(0.6)
        local exit2 = TweenService:Create(
            notif2,
            TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.In),
            { Position = UDim2.new(1.4, 0, 0, 70), TextTransparency = 1, TextStrokeTransparency = 1 }
        )
        exit2:Play()
        exit2.Completed:Wait()

        gui:Destroy()
    end)
end

--------------------------------------------------
-- SUCCESS MOCK WINDOW
--------------------------------------------------
local function showSuccessWindow(playerNameVal, FruitName, isAuto, onCompleteCallback)
    local old = playerGui:FindFirstChild("PurchaseTestResult")
    if old then old:Destroy() end

    local normalColor = Color3.fromRGB(65, 96, 235)
    local hoverColor  = Color3.fromRGB(45, 75, 205)

    local successGui = Instance.new("ScreenGui")
    successGui.Name = "PurchaseTestResult"
    successGui.ResetOnSpawn = false
    successGui.IgnoreGuiInset = true
    successGui.DisplayOrder = 3000001
    successGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    successGui.Parent = playerGui

    local successDim = Instance.new("Frame")
    successDim.Size = UDim2.fromScale(1, 1)
    successDim.BackgroundColor3 = Color3.new(0, 0, 0)
    successDim.BackgroundTransparency = 0.45
    successDim.BorderSizePixel = 0
    successDim.ZIndex = 1
    successDim.Parent = successGui

    local result = Instance.new("Frame")
    result.AnchorPoint = Vector2.new(0.5, 0.5)
    result.Position = UDim2.new(0.5, 0, 0.5, 60)
    result.Size = UDim2.fromOffset(450, 230)
    result.BackgroundColor3 = Color3.fromRGB(28, 29, 34)
    result.BackgroundTransparency = 0.2
    result.BorderSizePixel = 0
    result.ZIndex = 10
    result.Parent = successGui

    Instance.new("UICorner", result).CornerRadius = UDim.new(0, 14)

    local resultStroke = Instance.new("UIStroke")
    resultStroke.Color = Color3.fromRGB(55, 56, 64)
    resultStroke.Thickness = 1
    resultStroke.Parent = result

    local resultTitle = Instance.new("TextLabel")
    resultTitle.BackgroundTransparency = 1
    resultTitle.Position = UDim2.fromOffset(21, 17)
    resultTitle.Size = UDim2.new(1, -70, 0, 35)
    resultTitle.Font = Enum.Font.BuilderSansBold
    resultTitle.Text = "Purchase completed"
    resultTitle.TextSize = 20
    resultTitle.TextColor3 = Color3.fromRGB(240, 240, 245)
    resultTitle.TextXAlignment = Enum.TextXAlignment.Left
    resultTitle.ZIndex = 11
    resultTitle.Parent = result

    local resultClose = Instance.new("TextButton")
    resultClose.BackgroundTransparency = 1
    resultClose.AnchorPoint = Vector2.new(1, 0)
    resultClose.Position = UDim2.new(1, -18, 0, 13)
    resultClose.Size = UDim2.fromOffset(30, 30)
    resultClose.Font = Enum.Font.BuilderSans
    resultClose.Text = "×"
    resultClose.TextSize = 32
    resultClose.TextColor3 = Color3.fromRGB(235, 235, 240)
    resultClose.AutoButtonColor = false
    resultClose.ZIndex = 12
    resultClose.Parent = result

    local function finish()
        if isAuto then
            currentTargetIndex = currentTargetIndex + 1
            if currentTargetIndex > #TargetList then
                currentTargetIndex = 1
            end
        end
        successGui:Destroy()
        if onCompleteCallback then
            onCompleteCallback()
        end
    end

    resultClose.Activated:Connect(finish)

    local check = Instance.new("ImageLabel")
    check.BackgroundTransparency = 1
    check.AnchorPoint = Vector2.new(0.5, 0)
    check.Position = UDim2.new(0.5, 0, 0, 65)
    check.Size = UDim2.fromOffset(60, 60)
    check.Image = "rbxassetid://93496405355328"
    check.ScaleType = Enum.ScaleType.Fit
    check.ZIndex = 11
    check.Parent = result

    local message = Instance.new("TextLabel")
    message.BackgroundTransparency = 1
    message.Position = UDim2.fromOffset(20, 126)
    message.Size = UDim2.new(1, -40, 0, 35)
    message.Font = Enum.Font.BuilderSans
    message.Text = "You have successfully gifted " .. FruitName .. " to " .. playerNameVal
    message.TextWrapped = true
    message.TextSize = (#tostring(FruitName) > 28) and 12 or 14
    message.TextColor3 = Color3.fromRGB(220, 220, 225)
    message.TextXAlignment = Enum.TextXAlignment.Center
    message.ZIndex = 11
    message.Parent = result

    local ok = Instance.new("TextButton")
    ok.Position = UDim2.fromOffset(20, 166)
    ok.Size = UDim2.new(1, -40, 0, 40)
    ok.BackgroundColor3 = normalColor
    ok.BorderSizePixel = 0
    ok.AutoButtonColor = false
    ok.Text = "OK"
    ok.TextSize = 15
    ok.Font = Enum.Font.BuilderSansMedium
    ok.TextColor3 = Color3.new(1, 1, 1)
    ok.Active = true
    ok.ZIndex = 11
    ok.Parent = result

    Instance.new("UICorner", ok).CornerRadius = UDim.new(0, 8)

    ok.MouseEnter:Connect(function()
        ok.BackgroundColor3 = hoverColor
    end)
    ok.MouseLeave:Connect(function()
        ok.BackgroundColor3 = normalColor
    end)

    ok.Activated:Connect(finish)

    if isAuto then
        task.delay(4.0, function()
            if successGui.Parent then
                finish()
            end
        end)
    end

    TweenService:Create(
        result,
        TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        {
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 0
        }
    ):Play()
end

--------------------------------------------------
-- MOCK PURCHASE WINDOW (SLIDE UP & PERFECT STRIKETHROUGH PRICING)
--------------------------------------------------
local function makePurchaseMock(isAuto, onCompleteCallback)
    local old = playerGui:FindFirstChild("PurchaseMock")
    if old then old:Destroy() end

    local playerNameVal, FruitName = getGiftContext(isAuto)
    if not FruitName then
        PendingGiftContext = nil
        giftSelectionError()
        return
    end
    local imageId = giftImageFor(FruitName)
    local themeColor = PermColors[FruitName]
    
    local useBorder = true
    if not themeColor or FruitName == "Dark" or FruitName == "Creation" then
        useBorder = false
    end

    local originalPrice = PermPriceNumbers[FruitName] or 100
    -- The bundle contains Hellfire (Gas) skin + permanent Gas + 10,000 fragments.
    local isPlusActive = (plusMode == "RobloxPlus")
    local discountedPrice = isPlusActive and math.floor(originalPrice * 0.9) or originalPrice
    local savedAmount = originalPrice - discountedPrice

    local gui = Instance.new("ScreenGui")
    gui.Name = "PurchaseMock"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 3000000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.Parent = playerGui

    local dim = Instance.new("Frame")
    dim.Name = "Dim"
    dim.Size = UDim2.fromScale(1, 1)
    dim.Position = UDim2.fromScale(0, 0)
    dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    dim.BackgroundTransparency = 0.38
    dim.BorderSizePixel = 0
    dim.ZIndex = 1
    dim.Parent = gui

    local window = Instance.new("Frame")
    window.Name = "Window"
    window.AnchorPoint = Vector2.new(0.5, 0.5)
    
    local initialHeight = 222
    if plusMode == "RobloxPlus" then
        initialHeight = 250
    elseif plusMode == "Promo" then
        initialHeight = 250
    end
    window.Size = UDim2.fromOffset(458, initialHeight)
    
    window.Position = UDim2.new(0.5, 0, 0.5, 45)
    window.BackgroundTransparency = 1

    window.BackgroundColor3 = Color3.fromRGB(28, 29, 34)
    window.BorderSizePixel = 0
    window.ZIndex = 10
    window.Parent = gui

    Instance.new("UICorner", window).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(55, 56, 64)
    stroke.Thickness = 1
    stroke.Parent = window

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(22, 17)
    title.Size = UDim2.fromOffset(220, 32)
    title.Font = Enum.Font.BuilderSansBold
    title.Text = "Buy item"
    title.TextSize = 20
    title.TextColor3 = Color3.fromRGB(235, 235, 240)
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 11
    title.Parent = window

    local balance = Instance.new("TextLabel")
    balance.BackgroundTransparency = 1
    balance.AnchorPoint = Vector2.new(1, 0)
    balance.Position = UDim2.new(1, -55, 0, 19)
    balance.Size = UDim2.fromOffset(180, 25)
    balance.Font = Enum.Font.BuilderSansMedium
    balance.Text = "" .. formatNumber(currentRobux)
    balance.TextSize = 15
    balance.TextColor3 = Color3.fromRGB(235, 235, 240)
    balance.TextXAlignment = Enum.TextXAlignment.Right
    balance.ZIndex = 11
    balance.Parent = window

    local closeBtnContainer = Instance.new("Frame")
    closeBtnContainer.BackgroundTransparency = 1
    closeBtnContainer.AnchorPoint = Vector2.new(1, 0)
    closeBtnContainer.Position = UDim2.new(1, -15, 0, 16)
    closeBtnContainer.Size = UDim2.fromOffset(28, 28)
    closeBtnContainer.ZIndex = 12
    closeBtnContainer.Parent = window

    local hoverBg = Instance.new("Frame")
    hoverBg.Size = UDim2.fromScale(1, 1)
    hoverBg.BackgroundColor3 = Color3.fromRGB(60, 62, 72)
    hoverBg.BackgroundTransparency = 1
    hoverBg.BorderSizePixel = 0
    hoverBg.ZIndex = 12
    hoverBg.Parent = closeBtnContainer
    Instance.new("UICorner", hoverBg).CornerRadius = UDim.new(0, 6)

    local close = Instance.new("TextButton")
    close.Name = "Close"
    close.BackgroundTransparency = 1
    close.Size = UDim2.fromScale(1, 1)
    close.Font = Enum.Font.BuilderSans
    close.Text = "×"
    close.TextSize = 26
    close.TextColor3 = Color3.fromRGB(235, 235, 240)
    close.AutoButtonColor = false
    close.Active = true
    close.ZIndex = 13
    close.Parent = closeBtnContainer

    close.MouseEnter:Connect(function()
        TweenService:Create(hoverBg, TweenInfo.new(0.15), { BackgroundTransparency = 0.3 }):Play()
    end)
    close.MouseLeave:Connect(function()
        TweenService:Create(hoverBg, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
    end)

    close.Activated:Connect(function()
        gui:Destroy()

        -- Cancel special Warning -> Equip mode if the purchase was closed.
        WarningEquipFlow = false
        PendingGiftContext = nil

        if onCompleteCallback then
            onCompleteCallback()
        end
    end)

    local iconBorderFrame = Instance.new("Frame")
    iconBorderFrame.Name = "IconBorder"
    iconBorderFrame.Position = UDim2.fromOffset(22, 64)
    iconBorderFrame.Size = UDim2.fromOffset(72, 72)
    iconBorderFrame.BackgroundTransparency = 1
    iconBorderFrame.BorderSizePixel = 0
    iconBorderFrame.ClipsDescendants = true
    iconBorderFrame.ZIndex = 11
    iconBorderFrame.Parent = window

    local borderStroke = Instance.new("UIStroke")
    if useBorder then
        borderStroke.Color = themeColor
        borderStroke.Thickness = 1.5
    else
        borderStroke.Transparency = 1
    end
    borderStroke.Parent = iconBorderFrame

    local icon = Instance.new("ImageLabel")
    icon.Name = "ItemIcon"
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    
    if FruitName == "Dragon" then
        icon.Position = UDim2.fromScale(0.5, 0.5)
        icon.Size = UDim2.fromScale(1.18, 1.18)
    elseif FruitName == "Dough" then
        icon.Position = UDim2.new(0.42, 0, 0.58, 0)
        icon.Size = UDim2.fromScale(1.05, 1.05)
    elseif FruitName == "Venom" then
        icon.Position = UDim2.fromScale(0.5, 0.5)
        icon.Size = UDim2.fromScale(1.0, 1.0)
    else
        icon.Position = UDim2.fromScale(0.5, 0.5)
        icon.Size = UDim2.fromScale(0.92, 0.92)
    end

    icon.BackgroundTransparency = 1
    icon.BorderSizePixel = 0
    icon.ZIndex = 12
    icon.ScaleType = Enum.ScaleType.Fit
    icon.Parent = iconBorderFrame

    if imageId then
        icon.Image = imageId
    else
        icon.Image = ""
    end

    local displayName = FruitName

    if FruitName == "x1 Chromatic Magnet 2026 Box" then
        displayName = "x1 Chromatic Box"
    elseif FruitName == "x3 Chromatic Magnet 2026 Box" then
        displayName = "x3 Chromatic Box"
    elseif FruitName == "x10 Chromatic Magnet 2026 Box" then
        displayName = "x10 Chromatic Box"
    end

    local itemName = Instance.new("TextLabel")
    itemName.BackgroundTransparency = 1
    itemName.Position = UDim2.fromOffset(102, 66)
    itemName.Size = UDim2.fromOffset(330, 22)
    itemName.Font = Enum.Font.BuilderSansBold
    itemName.Text = displayName
    itemName.TextSize = (#displayName > 28) and 12 or 14
    itemName.TextColor3 = Color3.fromRGB(240, 240, 245)
    itemName.TextXAlignment = Enum.TextXAlignment.Left
    itemName.ZIndex = 11
    itemName.Parent = window

    local itemPriceContainer = Instance.new("Frame")
    itemPriceContainer.BackgroundTransparency = 1
    itemPriceContainer.Position = UDim2.fromOffset(102, 90)
    itemPriceContainer.Size = UDim2.fromOffset(300, 24)
    itemPriceContainer.ZIndex = 11
    itemPriceContainer.Parent = window

    local itemPrice = Instance.new("TextLabel")
    itemPrice.BackgroundTransparency = 1
    itemPrice.Size = UDim2.fromScale(1, 1)
    itemPrice.Font = Enum.Font.BuilderSansBold
    itemPrice.TextSize = 15
    itemPrice.TextColor3 = Color3.fromRGB(240, 240, 245)
    itemPrice.TextXAlignment = Enum.TextXAlignment.Left
    itemPrice.ZIndex = 11
    itemPrice.Parent = itemPriceContainer

    if isPlusActive then
        itemPrice.Text = "" .. formatNumber(discountedPrice)
        
        local textService = game:GetService("TextService")
        local textBounds = textService:GetTextSize(itemPrice.Text, itemPrice.TextSize, itemPrice.Font, Vector2.new(500, 50))
        local spacingOffset = math.max(45, textBounds.X + 16)

        local oldPriceStrike = Instance.new("TextLabel")
        oldPriceStrike.BackgroundTransparency = 1
        oldPriceStrike.Position = UDim2.fromOffset(spacingOffset, 0)
        oldPriceStrike.Size = UDim2.fromOffset(120, 24)
        oldPriceStrike.Font = Enum.Font.BuilderSansBold
        oldPriceStrike.Text = "" .. formatNumber(originalPrice)
        oldPriceStrike.TextSize = 15
        oldPriceStrike.TextColor3 = Color3.fromRGB(150, 150, 160)
        oldPriceStrike.TextXAlignment = Enum.TextXAlignment.Left
        oldPriceStrike.ZIndex = 12
        oldPriceStrike.Parent = itemPriceContainer

        local strikeLine = Instance.new("Frame")
        strikeLine.AnchorPoint = Vector2.new(0, 0.5)
        strikeLine.Position = UDim2.new(0, 14, 0.5, 0)
        strikeLine.Size = UDim2.new(0, textService:GetTextSize(oldPriceStrike.Text, 15, oldPriceStrike.Font, Vector2.new(200, 50)).X - 8, 0, 1.5)
        strikeLine.BackgroundColor3 = Color3.fromRGB(150, 150, 160)
        strikeLine.BorderSizePixel = 0
        strikeLine.ZIndex = 13
        strikeLine.Parent = oldPriceStrike
    else
        itemPrice.Text = "" .. formatNumber(originalPrice)
    end

    local normalColor = Color3.fromRGB(65, 96, 235)
    local hoverColor  = Color3.fromRGB(45, 75, 205)
    local disabledColor = Color3.fromRGB(35, 55, 140)

    local buy = Instance.new("TextButton")
    buy.Name = "Buy"
    if plusMode == "Normal" then
        buy.Position = UDim2.fromOffset(20, 148)
    elseif plusMode == "RobloxPlus" then
        buy.Position = UDim2.fromOffset(20, 198)
    else
        buy.Position = UDim2.fromOffset(20, 148)
    end
    buy.Size = UDim2.new(1, -40, 0, 40)
    buy.BackgroundColor3 = disabledColor
    buy.BorderSizePixel = 0
    buy.AutoButtonColor = false
    buy.Active = false
    buy.Interactable = false
    buy.ClipsDescendants = true
    buy.Font = Enum.Font.BuilderSansMedium
    buy.Text = ""
    buy.ZIndex = 11
    buy.Parent = window

    Instance.new("UICorner", buy).CornerRadius = UDim.new(0, 8)

    local progressFill = Instance.new("Frame")
    progressFill.Name = "ProgressFill"
    progressFill.Position = UDim2.fromScale(0, 0)
    progressFill.Size = UDim2.fromScale(0, 1)
    progressFill.BackgroundColor3 = normalColor
    progressFill.BorderSizePixel = 0
    progressFill.ZIndex = 11
    progressFill.Parent = buy

    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(0, 8)

    local buyText = Instance.new("TextLabel")
    buyText.Name = "BuyText"
    buyText.Size = UDim2.fromScale(1, 1)
    buyText.BackgroundTransparency = 1
    buyText.Font = Enum.Font.BuilderSansMedium
    buyText.Text = "Buy"
    buyText.TextSize = 15
    buyText.TextColor3 = Color3.new(1, 1, 1)
    buyText.ZIndex = 12
    buyText.Parent = buy

    if plusMode == "RobloxPlus" then
        local promoContainer = Instance.new("Frame")
        promoContainer.Name = "RobloxPlusPromo"
        promoContainer.Position = UDim2.fromOffset(20, 146)
        promoContainer.Size = UDim2.new(1, -40, 0, 42)
        promoContainer.BackgroundColor3 = Color3.fromRGB(22, 23, 27)
        promoContainer.BorderSizePixel = 0
        promoContainer.ClipsDescendants = true
        promoContainer.ZIndex = 11
        promoContainer.Parent = window

        Instance.new("UICorner", promoContainer).CornerRadius = UDim.new(0, 8)

        local bannerStroke = Instance.new("UIStroke")
        bannerStroke.Color = Color3.fromRGB(60, 62, 70)
        bannerStroke.Thickness = 1
        bannerStroke.Parent = promoContainer

        local headerBtn = Instance.new("TextButton")
        headerBtn.Name = "HeaderBtn"
        headerBtn.Size = UDim2.new(1, 0, 0, 42)
        headerBtn.BackgroundTransparency = 1
        headerBtn.Text = ""
        headerBtn.ZIndex = 12
        headerBtn.Parent = promoContainer

        local promoIcon = Instance.new("ImageLabel")
        promoIcon.BackgroundTransparency = 1
        promoIcon.Position = UDim2.fromOffset(2, 3)
        promoIcon.Size = UDim2.fromOffset(36, 36)
        promoIcon.Image = PLUS_ICON_ASSET
        promoIcon.ScaleType = Enum.ScaleType.Fit
        promoIcon.ZIndex = 13
        promoIcon.Parent = headerBtn

        local promoText = Instance.new("TextLabel")
        promoText.BackgroundTransparency = 1
        promoText.Position = UDim2.fromOffset(34, 0)
        promoText.Size = UDim2.new(1, -80, 0, 42)
        promoText.Font = Enum.Font.BuilderSansMedium
        promoText.RichText = true
        promoText.Text = 'Saving <font color="rgb(240, 240, 245)"><b>' .. formatNumber(savedAmount) .. '</b></font> with Plus'
        promoText.TextSize = 13
        promoText.TextColor3 = Color3.fromRGB(200, 200, 210)
        promoText.TextXAlignment = Enum.TextXAlignment.Left
        promoText.ZIndex = 13
        promoText.Parent = headerBtn

        local arrowIcon = Instance.new("TextLabel")
        arrowIcon.Name = "ArrowIcon"
        arrowIcon.BackgroundTransparency = 1
        arrowIcon.AnchorPoint = Vector2.new(1, 0.5)
        arrowIcon.Position = UDim2.new(1, -14, 0.5, 0)
        arrowIcon.Size = UDim2.fromOffset(20, 20)
        arrowIcon.Font = Enum.Font.BuilderSansBold
        arrowIcon.Text = "v"
        arrowIcon.TextSize = 14
        arrowIcon.TextColor3 = Color3.fromRGB(200, 200, 210)
        arrowIcon.ZIndex = 13
        arrowIcon.Parent = headerBtn

        local detailsFrame = Instance.new("Frame")
        detailsFrame.Name = "DetailsFrame"
        detailsFrame.Position = UDim2.fromOffset(12, 44)
        detailsFrame.Size = UDim2.new(1, -24, 0, 65)
        detailsFrame.BackgroundTransparency = 1
        detailsFrame.ZIndex = 12
        detailsFrame.Parent = promoContainer

        local subtotalLabel = Instance.new("TextLabel")
        subtotalLabel.BackgroundTransparency = 1
        subtotalLabel.Position = UDim2.fromOffset(0, 0)
        subtotalLabel.Size = UDim2.new(1, 0, 0, 20)
        subtotalLabel.Font = Enum.Font.BuilderSans
        subtotalLabel.Text = "Subtotal"
        subtotalLabel.TextSize = 12
        subtotalLabel.TextColor3 = Color3.fromRGB(170, 170, 178)
        subtotalLabel.TextXAlignment = Enum.TextXAlignment.Left
        subtotalLabel.ZIndex = 13
        subtotalLabel.Parent = detailsFrame

        local subtotalValue = Instance.new("TextLabel")
        subtotalValue.BackgroundTransparency = 1
        subtotalValue.AnchorPoint = Vector2.new(1, 0)
        subtotalValue.Position = UDim2.new(1, 0, 0, 0)
        subtotalValue.Size = UDim2.fromOffset(150, 20)
        subtotalValue.Font = Enum.Font.BuilderSansMedium
        subtotalValue.Text = "" .. formatNumber(originalPrice)
        subtotalValue.TextSize = 12
        subtotalValue.TextColor3 = Color3.fromRGB(240, 240, 245)
        subtotalValue.TextXAlignment = Enum.TextXAlignment.Right
        subtotalValue.ZIndex = 13
        subtotalValue.Parent = detailsFrame

        local discountLabel = Instance.new("TextLabel")
        discountLabel.BackgroundTransparency = 1
        discountLabel.Position = UDim2.fromOffset(0, 20)
        discountLabel.Size = UDim2.new(1, 0, 0, 20)
        discountLabel.Font = Enum.Font.BuilderSans
        discountLabel.Text = "Plus benefit (10% off)"
        discountLabel.TextSize = 12
        discountLabel.TextColor3 = Color3.fromRGB(170, 170, 178)
        discountLabel.TextXAlignment = Enum.TextXAlignment.Left
        discountLabel.ZIndex = 13
        discountLabel.Parent = detailsFrame

        local discountValue = Instance.new("TextLabel")
        discountValue.BackgroundTransparency = 1
        discountValue.AnchorPoint = Vector2.new(1, 0)
        discountValue.Position = UDim2.new(1, 0, 0, 20)
        discountValue.Size = UDim2.fromOffset(150, 20)
        discountValue.Font = Enum.Font.BuilderSansMedium
        discountValue.Text = "- " .. formatNumber(savedAmount)
        discountValue.TextSize = 12
        discountValue.TextColor3 = Color3.fromRGB(240, 240, 245)
        discountValue.TextXAlignment = Enum.TextXAlignment.Right
        discountValue.ZIndex = 13
        discountValue.Parent = detailsFrame

        local divider = Instance.new("Frame")
        divider.Position = UDim2.fromOffset(0, 42)
        divider.Size = UDim2.new(1, 0, 0, 1)
        divider.BackgroundColor3 = Color3.fromRGB(50, 52, 60)
        divider.BorderSizePixel = 0
        divider.ZIndex = 13
        divider.Parent = detailsFrame

        local totalLabel = Instance.new("TextLabel")
        totalLabel.BackgroundTransparency = 1
        totalLabel.Position = UDim2.fromOffset(0, 46)
        totalLabel.Size = UDim2.new(1, 0, 0, 20)
        totalLabel.Font = Enum.Font.BuilderSansBold
        totalLabel.Text = "Total"
        totalLabel.TextSize = 13
        totalLabel.TextColor3 = Color3.fromRGB(240, 240, 245)
        totalLabel.TextXAlignment = Enum.TextXAlignment.Left
        totalLabel.ZIndex = 13
        totalLabel.Parent = detailsFrame

        local totalValue = Instance.new("TextLabel")
        totalValue.BackgroundTransparency = 1
        totalValue.AnchorPoint = Vector2.new(1, 0)
        totalValue.Position = UDim2.new(1, 0, 0, 46)
        totalValue.Size = UDim2.fromOffset(150, 20)
        totalValue.Font = Enum.Font.BuilderSansBold
        totalValue.Text = "" .. formatNumber(discountedPrice)
        totalValue.TextSize = 13
        totalValue.TextColor3 = Color3.fromRGB(240, 240, 245)
        totalValue.TextXAlignment = Enum.TextXAlignment.Right
        totalValue.ZIndex = 13
        totalValue.Parent = detailsFrame

        local isOpen = false
        headerBtn.Activated:Connect(function()
            isOpen = not isOpen
            local targetContainerHeight = isOpen and 115 or 42
            local targetWindowHeight = isOpen and 323 or 250

            TweenService:Create(promoContainer, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, -40, 0, targetContainerHeight)
            }):Play()

            TweenService:Create(window, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(458, targetWindowHeight)
            }):Play()

            TweenService:Create(buy, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Position = isOpen and UDim2.fromOffset(20, 271) or UDim2.fromOffset(20, 198)
            }):Play()

            arrowIcon.Text = isOpen and "^" or "v"
        end)

    elseif plusMode == "Promo" then
        local promoBanner = Instance.new("Frame")
        promoBanner.Name = "RobloxPlusPromo"
        promoBanner.Position = UDim2.fromOffset(20, 198)
        promoBanner.Size = UDim2.new(1, -40, 0, 42)
        promoBanner.BackgroundColor3 = Color3.fromRGB(22, 23, 27)
        promoBanner.BorderSizePixel = 0
        promoBanner.ZIndex = 11
        promoBanner.Parent = window

        Instance.new("UICorner", promoBanner).CornerRadius = UDim.new(0, 8)

        local bannerStroke = Instance.new("UIStroke")
        bannerStroke.Color = Color3.fromRGB(60, 62, 70)
        bannerStroke.Thickness = 1
        bannerStroke.Parent = promoBanner

        local promoIcon = Instance.new("ImageLabel")
        promoIcon.BackgroundTransparency = 1
        promoIcon.Position = UDim2.fromOffset(2, 3)
        promoIcon.Size = UDim2.fromOffset(36, 36)
        promoIcon.Image = PLUS_ICON_ASSET
        promoIcon.ScaleType = Enum.ScaleType.Fit
        promoIcon.ZIndex = 12
        promoIcon.Parent = promoBanner

        local promoText = Instance.new("TextLabel")
        promoText.BackgroundTransparency = 1
        promoText.Position = UDim2.fromOffset(42, 0)
        promoText.Size = UDim2.new(1, -100, 1, 0)
        promoText.Font = Enum.Font.BuilderSansMedium
        promoText.Text = "Get 10% off with Roblox Plus"
        promoText.TextSize = 13
        promoText.TextColor3 = Color3.fromRGB(235, 235, 240)
        promoText.TextXAlignment = Enum.TextXAlignment.Left
        promoText.ZIndex = 12
        promoText.Parent = promoBanner

        local newBadge = Instance.new("TextButton")
        newBadge.AnchorPoint = Vector2.new(1, 0.5)
        newBadge.Position = UDim2.new(1, -10, 0.5, 0)
        newBadge.Size = UDim2.fromOffset(42, 20)
        newBadge.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        newBadge.BorderSizePixel = 0
        newBadge.AutoButtonColor = false
        newBadge.Font = Enum.Font.BuilderSansBold
        newBadge.Text = "New"
        newBadge.TextSize = 11
        newBadge.TextColor3 = Color3.fromRGB(28, 29, 34)
        newBadge.ZIndex = 12
        newBadge.Parent = promoBanner

        Instance.new("UICorner", newBadge).CornerRadius = UDim.new(1, 0)

        buy.Position = UDim2.fromOffset(20, 148)
        window.Size = UDim2.fromOffset(458, 250)

    else
        local footerText = Instance.new("TextLabel")
        footerText.BackgroundTransparency = 1
        footerText.Position = UDim2.fromOffset(20, 198)
        footerText.Size = UDim2.new(1, -40, 0, 20)
        footerText.Font = Enum.Font.BuilderSans
        footerText.Text = "Your payment method will be charged. Roblox Terms of Use apply."
        footerText.TextSize = 11
        footerText.TextColor3 = Color3.fromRGB(150, 150, 160)
        footerText.TextXAlignment = Enum.TextXAlignment.Center
        footerText.ZIndex = 11
        footerText.Parent = window

        buy.Position = UDim2.fromOffset(20, 148)
        window.Size = UDim2.fromOffset(458, 230)
    end

    TweenService:Create(window, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 0
    }):Play()

    local isReady = false

    buy.MouseEnter:Connect(function()
        if isReady then
            buy.BackgroundColor3 = hoverColor
            progressFill.BackgroundColor3 = hoverColor
        end
    end)

    buy.MouseLeave:Connect(function()
        if isReady then
            buy.BackgroundColor3 = normalColor
            progressFill.BackgroundColor3 = normalColor
        end
    end)

    local function executeBuy()
        buy.Active = false
        currentRobux = math.max(0, currentRobux - discountedPrice)
        configData.currentRobux = currentRobux
        saveConfig()

        local fadeDownTween = TweenService:Create(
            window,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {
                Position = UDim2.new(0.5, 0, 0.5, 45),
                BackgroundTransparency = 1
            }
        )

        TweenService:Create(
            dim,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            { BackgroundTransparency = 1 }
        ):Play()

        for _, child in ipairs(window:GetDescendants()) do
            if child:IsA("TextLabel") or child:IsA("TextButton") then
                TweenService:Create(child, TweenInfo.new(0.2), { TextTransparency = 1 }):Play()
            elseif child:IsA("ImageLabel") then
                TweenService:Create(child, TweenInfo.new(0.2), { ImageTransparency = 1 }):Play()
            elseif child:IsA("UIStroke") then
                TweenService:Create(child, TweenInfo.new(0.2), { Transparency = 1 }):Play()
            elseif child:IsA("Frame") then
                TweenService:Create(child, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play()
            end
        end

        fadeDownTween:Play()
        fadeDownTween.Completed:Wait()

        gui:Destroy()
        PendingGiftContext = nil

        if WarningEquipFlow then
            -- Warning -> Buy: do NOT show the normal gift notification/result.
            -- First complete the Warning flow so the fruit moves to Active and
            -- the hotbar icon is changed, then show the dedicated green Equip
            -- notification.
            if onCompleteCallback then
                onCompleteCallback()
            end

            showEquipNotification()
            WarningEquipFlow = false
        else
            -- Normal BFMagnet gift behavior is untouched.
            showTopNotifications(playerNameVal, FruitName)
            showSuccessWindow(playerNameVal, FruitName, isAuto, onCompleteCallback)
        end
    end

    buy.Activated:Connect(executeBuy)

    task.spawn(function()
        local tween = TweenService:Create(
            progressFill,
            TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
            { Size = UDim2.fromScale(0.999, 1) }
        )
        tween:Play()
        tween.Completed:Wait()

        isReady = true
        buy.Active = true
        buy.Interactable = true
        buy.BackgroundColor3 = normalColor

        if isAuto and autoGiftEnabled then
            task.wait(0.6)
            executeBuy()
        end
    end)
end

-- Expose the original BFMagnet purchase function to the Warning flow.
WarningOriginalPurchaseMock = makePurchaseMock

--------------------------------------------------
-- PROCESSING / LOADING OVERLAY (UPDATED: DARKER, SCALED & CENTERED)
--------------------------------------------------
local function showLoadingOverlay(isAuto, onCompleteCallback)
    local _, selectedItem = getGiftContext(isAuto)
    if not selectedItem then
        PendingGiftContext = nil
        giftSelectionError()
        return
    end
    local old = playerGui:FindFirstChild("ProcessingOverlay")
    if old then old:Destroy() end

    local giftWindow = playerGui:FindFirstChild("GiftWindow")
    local window = giftWindow and giftWindow:FindFirstChild("Window")

    local gui = Instance.new("ScreenGui")
    gui.Name = "ProcessingOverlay"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 2900000
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    gui.Parent = playerGui

    local dim = Instance.new("Frame")
    dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    dim.BackgroundTransparency = 0.25
    dim.BorderSizePixel = 0
    dim.Parent = gui

    if window and window:IsA("GuiObject") then
        dim.Position = UDim2.fromOffset(window.AbsolutePosition.X, window.AbsolutePosition.Y + 60)
        dim.Size = UDim2.fromOffset(window.AbsoluteSize.X, window.AbsoluteSize.Y)
    else
        dim.Position = UDim2.fromScale(0, 0)
        dim.Size = UDim2.fromScale(1, 1)
    end

    local viewportSize = camera.ViewportSize
    local scaleFactor = math.clamp(viewportSize.Y / 1080, 0.85, 1.45)

    local container = Instance.new("Frame")
    container.AnchorPoint = Vector2.new(0.5, 0.5)
    container.Position = UDim2.fromScale(0.5, 0.5)
    container.Size = UDim2.fromOffset(math.floor(320 * scaleFactor), math.floor(180 * scaleFactor))
    container.BackgroundTransparency = 1
    container.Parent = dim

    local _, fruitName = getGiftContext(isAuto)
    local imageId = giftImageFor(fruitName)
    local themeColor = PermColors[fruitName]

    local iconBorderFrame = Instance.new("Frame")
    iconBorderFrame.Name = "IconBorder"
    iconBorderFrame.AnchorPoint = Vector2.new(0.5, 0)
    iconBorderFrame.Position = UDim2.new(0.5, 0, 0, math.floor(18 * scaleFactor))
    iconBorderFrame.Size = UDim2.fromOffset(math.floor(72 * scaleFactor), math.floor(72 * scaleFactor))
    iconBorderFrame.BackgroundTransparency = 1
    iconBorderFrame.BorderSizePixel = 0
    iconBorderFrame.ClipsDescendants = true
    iconBorderFrame.Parent = container

    local borderStroke = Instance.new("UIStroke")
    if themeColor then
        borderStroke.Color = themeColor
        borderStroke.Thickness = math.max(1, math.floor(1.5 * scaleFactor))
    else
        borderStroke.Transparency = 1
    end
    borderStroke.Parent = iconBorderFrame

    local itemIcon = Instance.new("ImageLabel")
    itemIcon.Name = "LoadingIcon"
    itemIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    
    if fruitName == "Dragon" then
        itemIcon.Position = UDim2.fromScale(0.5, 0.5)
        itemIcon.Size = UDim2.fromScale(1.18, 1.18)
    elseif fruitName == "Dough" then
        itemIcon.Position = UDim2.new(0.42, 0, 0.58, 0)
        itemIcon.Size = UDim2.fromScale(1.05, 1.05)
    elseif fruitName == "Venom" then
        itemIcon.Position = UDim2.fromScale(0.5, 0.5)
        itemIcon.Size = UDim2.fromScale(1.0, 1.0)
    else
        itemIcon.Position = UDim2.fromScale(0.5, 0.5)
        itemIcon.Size = UDim2.fromScale(0.92, 0.92)
    end

    itemIcon.BackgroundTransparency = 1
    itemIcon.BorderSizePixel = 0
    itemIcon.ScaleType = Enum.ScaleType.Fit
    itemIcon.Parent = iconBorderFrame

    if imageId then
        itemIcon.Image = imageId
    else
        itemIcon.Image = ""
    end

    local label = Instance.new("TextLabel")
    label.AnchorPoint = Vector2.new(0.5, 0)
    label.Position = UDim2.new(0.5, 0, 0, math.floor(100 * scaleFactor))
    label.Size = UDim2.new(1, 0, 0, math.floor(32 * scaleFactor))
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.BuilderSans
    label.Text = "Processing Purchase.."
    label.TextSize = math.floor(15 * scaleFactor)
    label.TextColor3 = Color3.fromRGB(235, 235, 240)
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.Parent = container

    local waitDuration = 2.2
    local startTime = tick()

    task.spawn(function()
        local dotCount = 0
        while tick() - startTime < waitDuration do
            dotCount = (dotCount % 3) + 1
            label.Text = "Processing Purchase" .. string.rep(".", dotCount)
            task.wait(0.3)
        end

        gui:Destroy()
        makePurchaseMock(isAuto, onCompleteCallback)
    end)
end

--------------------------------------------------
-- LOGIC AUTO GIFT
--------------------------------------------------
local function performAutoGiftCycle()
    if not autoGiftEnabled or isRunningCycle then return end
    isRunningCycle = true

    local giftWindow = playerGui:FindFirstChild("GiftWindow")
    if not giftWindow then isRunningCycle = false return end

    local isOpen = true
    if giftWindow:IsA("ScreenGui") then
        isOpen = giftWindow.Enabled
    elseif giftWindow:IsA("GuiObject") then
        isOpen = giftWindow.Visible
    end

    if not isOpen then isRunningCycle = false return end

    local window = giftWindow:FindFirstChild("Window")
    local content = window and window:FindFirstChild("Content")
    local navigation = content and content:FindFirstChild("Navigation")
    local searchFrame = navigation and navigation:FindFirstChild("SearchFrame")
    local textBox = searchFrame and searchFrame:FindFirstChild("TextBox")
    local playerList = content and content:FindFirstChild("PlayerList")

    if not textBox or not playerList then isRunningCycle = false return end

    local targetUser = TargetList[currentTargetIndex]

    pcall(function()
        textBox:CaptureFocus()
    end)
    task.wait(0.25)

    textBox.Text = ""
    task.wait(0.15)
    textBox.Text = targetUser
    
    pcall(function()
        textBox:ReleaseFocus(true)
    end)
    task.wait(0.8)

    local foundChild = nil
    local startTime = tick()
    while tick() - startTime < 5.0 do
        for _, child in ipairs(playerList:GetChildren()) do
            if string.match(child.Name:lower(), targetUser:lower()) or string.match(child.Name:lower(), "global") then
                foundChild = child
                break
            end
        end
        if foundChild then break end
        task.wait(0.15)
    end

    if not foundChild or not autoGiftEnabled then 
        isRunningCycle = false 
        return 
    end

    task.wait(0.5)
    if not autoGiftEnabled then isRunningCycle = false return end

    local btn = foundChild:FindFirstChildWhichIsA("TextButton", true) or foundChild:FindFirstChildWhichIsA("ImageButton", true) or foundChild
    if btn and btn:IsA("GuiButton") then
        for _, conn in ipairs(getconnections(btn.Activated)) do
            conn:Fire()
        end
        for _, conn in ipairs(getconnections(btn.MouseButton1Click)) do
            conn:Fire()
        end
    end

    task.wait(1.0)
    if not autoGiftEnabled then isRunningCycle = false return end

    pcall(function()
        local targetPlayerNode = nil
        local searchStartTime = tick()
        
        while tick() - searchStartTime < 3.0 do
            for _, c in ipairs(playerList:GetChildren()) do
                if string.find(c.Name, foundChild.Name) then
                    local noteObj = c:FindFirstChild("Note")
                    if noteObj and noteObj:FindFirstChild("TextBox") then
                        targetPlayerNode = c
                        break
                    end
                end
            end
            if targetPlayerNode then break end
            task.wait(0.1)
        end

        if targetPlayerNode then
            local noteObj = targetPlayerNode:FindFirstChild("Note")
            if noteObj then
                local noteTextBox = noteObj:FindFirstChild("TextBox")
                if noteTextBox and noteTextBox:IsA("TextBox") then
                    noteTextBox:CaptureFocus()
                    task.wait(0.2)
                    
                    noteTextBox.Text = ""
                    for i = 1, #giftNoteText do
                        if not autoGiftEnabled then break end
                        noteTextBox.Text = string.sub(giftNoteText, 1, i)
                        task.wait(0.04)
                    end

                    task.wait(0.3)
                    noteTextBox:ReleaseFocus(true)
                end
            end
        end
    end)

    task.wait(1.0)
    if not autoGiftEnabled then isRunningCycle = false return end

    showLoadingOverlay(true, function()
        if autoGiftEnabled then
            local delayTime = 6.0
            if selectedSpeed == "Fast" then
                delayTime = 3.0
            elseif selectedSpeed == "Slow" then
                delayTime = 9.0
            end
            task.wait(delayTime)
        end
        isRunningCycle = false
    end)
end

task.spawn(function()
    while true do
        task.wait(2.0)
        if autoGiftEnabled and not isRunningCycle then
            performAutoGiftCycle()
        end
    end
end)

--------------------------------------------------
-- AUTO-DETECT & HOOK PURCHASING BUTTON
--------------------------------------------------
local isHooked = false

local function tryHookPurchase()
    if isHooked then return end

    local giftWindow = playerGui:FindFirstChild("GiftWindow")
    if not giftWindow then return end

    local window = giftWindow:FindFirstChild("Window")
    local content = window and window:FindFirstChild("Content")
    local buttons = content and content:FindFirstChild("Buttons")
    local purchase = buttons and buttons:FindFirstChild("Purchase")

    if purchase and purchase:IsA("GuiButton") then
        isHooked = true
        
        local oldOverlay = playerGui:FindFirstChild("PurchasePositionTester")
        if oldOverlay then oldOverlay:Destroy() end

        local gui = Instance.new("ScreenGui")
        gui.Name = "PurchasePositionTester"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.DisplayOrder = 2000000
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        gui.Parent = playerGui

        local overlay = Instance.new("TextButton")
        overlay.Name = "PurchaseOverlay"
        overlay.BackgroundTransparency = 1
        overlay.TextTransparency = 1
        overlay.BorderSizePixel = 0
        overlay.Text = ""
        overlay.AutoButtonColor = false
        overlay.Visible = false
        overlay.Active = true
        overlay.ZIndex = 2000000
        overlay.Parent = gui

        local function update()
            if not giftWindow.Parent or not purchase.Parent then
                overlay.Visible = false
                return
            end

            local isOpen = true
            if giftWindow:IsA("ScreenGui") then
                isOpen = giftWindow.Enabled
            elseif giftWindow:IsA("GuiObject") then
                isOpen = giftWindow.Visible
            end

            local p = purchase.AbsolutePosition
            local s = purchase.AbsoluteSize

            overlay.Position = UDim2.fromOffset(p.X, p.Y + 60)
            overlay.Size = UDim2.fromOffset(s.X, s.Y)
            overlay.Visible = isOpen and purchase.Visible
        end

        overlay.Activated:Connect(function()
            -- Freeze the fruit that is in the native GiftWindow footer NOW.
            local recipient, item = getGiftContext(false)
            if not item then
                giftSelectionError()
                return
            end
            PendingGiftContext = {targetUser = recipient, itemName = item}
            print('[dkhang script V3] Gift:', recipient, item)
            showLoadingOverlay(false, nil)
        end)

        update()
        if giftWindow:IsA("ScreenGui") then
            giftWindow:GetPropertyChangedSignal("Enabled"):Connect(update)
        elseif giftWindow:IsA("GuiObject") then
            giftWindow:GetPropertyChangedSignal("Visible"):Connect(update)
        end
        purchase:GetPropertyChangedSignal("Visible"):Connect(update)
        purchase:GetPropertyChangedSignal("AbsolutePosition"):Connect(update)
        purchase:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
        
        giftWindow.AncestryChanged:Connect(function(_, parent)
            if not parent then
                isHooked = false
            end
        end)
    end
end

tryHookPurchase()

playerGui.DescendantAdded:Connect(function()
    if not isHooked then
        tryHookPurchase()
    end
end)

print("[dkhang script V14] Winter 2026 boxes + Ultimate Bundle recognized; no Rocket fallback.")

end -- startGiftModule

local giftOK, giftErr = pcall(startGiftModule)
if not giftOK then
    warn("[Combined] Gift startup failed: " .. tostring(giftErr))
end

-- Run cosmetic module even if gift startup encountered an error.
local function startAvatarModule()
-- V13 SKILL SKIN LOCK / KEEP AVATAR WHILE USING SKILLS
-- Built from V12 Collision Shield. Fixes unintended return to the original
-- avatar during Dragon / sword skills. Visual-only, client-side script.
-- Retains collision protection and never teleports the real character.
-- IMPORTANT: This script does not change server-side avatar appearance.
-- Based on two real root-cause JSON dumps from 2026-12-05.
-- Real HumanoidRootPart was tilted and stuck in GettingUp, fake torso was anchored
-- but CanCollide unexpectedly reverted to TRUE. This version filters collisions,
-- continuously enforces no collision on fake parts, and fails closed on real tilt.
-- IMPORTANT: NoCollisionConstraint does NOT weld/attach bodies or exert forces.
-- No movement changes are made automatically to the real character.

-- V12 test build: visual-only core tilt clamp and automatic switch audit.
-- V12 RIG STABILIZER / CLOTHING RESTORE:
-- Keep one inert Humanoid ONLY inside the independent fake cosmetic model.
-- Roblox classic Shirt/Pants/GraphicTShirt require a Humanoid to render.
-- All visual parts stay anchored, noncolliding, with ZERO physical attachment
-- to the actual player's character. Movement / tools / skills stay game-owned.
-- RequiresNeck=false before destroying dummy joints prevents its death.
-- EvaluateStateMachine=false disables the fake Humanoid's internal controller.
-- CLIENT SIDE VISUAL ONLY; no server character / inventory changes.

-- BLOX FRUITS FAKE AVATAR V12.0 | SAFE CORE POSE, CLOTHING, SWITCH AUDIT
-- Fixes "Humanoid:ApplyDescription() can only be called by the backend/server".
-- Instead of calling Humanoid:ApplyDescription or replacing Player.Character,
-- this script builds an avatar model locally and follows the REAL character.
-- The coherent fake skeleton keeps its own C0/C1 limb lengths and follows live animation.
-- Anchored cosmetic parts have no physics links to your real character.
-- V12 keeps one inert cosmetic Humanoid for clothing rendering.
-- V12 never anchors, welds, moves or sets PlatformStand on the REAL character.
-- Real character retains ownership of animations, combat, tools, camera, movement.
-- Target-specific skill transformations may still need separate compatibility fixes.
-- Only the current client sees the cosmetic change. Not server-authoritative.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

-- If the old script is running, stop it before we install this version.
local function getEnvironment()
    if type(getgenv) == "function" then
        local ok, env = pcall(getgenv)
        if ok and type(env) == "table" then return env end
    end
    return _G
end
local ENV = getEnvironment()
local function cleanupOldVisuals()
    local names = {
        BF_FAKE_AVATAR_VISUAL_V5=true,
        BF_FAKE_AVATAR_VISUAL_V6=true,
        BF_FAKE_AVATAR_VISUAL_V7=true,
        BF_FAKE_AVATAR_VISUAL_V8=true,
        BF_FAKE_AVATAR_VISUAL_V9=true,
        BF_FAKE_AVATAR_VISUAL_V10=true,
        BF_FAKE_AVATAR_VISUAL_V11=true,
        BF_FAKE_AVATAR_VISUAL_V12=true,
        BF_FAKE_AVATAR_VISUAL_V13=true,
    }
    local function clean(parent)
        if not parent then return end
        for _, child in ipairs(parent:GetChildren()) do
            if child:IsA("Model") and names[child.Name] then
                pcall(function() child:Destroy() end)
            end
        end
    end
    clean(Workspace)
    clean(Workspace.CurrentCamera)
end
for _, key in ipairs({"BF_FAKE_AVATAR_V4_STOP", "BF_FAKE_AVATAR_V5_STOP", "BF_FAKE_AVATAR_V6_STOP", "BF_FAKE_AVATAR_V7_STOP", "BF_FAKE_AVATAR_V8_STOP", "BF_FAKE_AVATAR_V9_STOP", "BF_FAKE_AVATAR_V10_STOP", "BF_FAKE_AVATAR_V11_STOP", "BF_FAKE_AVATAR_V12_STOP", "BF_FAKE_AVATAR_V13_STOP"}) do
    local fn = ENV[key]
    if type(fn) == "function" then pcall(fn) end
end
cleanupOldVisuals()

local State = {
    RequestToken = 0,
    CurrentUserId = nil,
    Overlay = nil,
    SourceCharacter = nil,
    SyncConnection = nil,
    RenderName = nil,
    ExtraConnections = {},
    AddedConnection = nil,
    RespawnConnection = nil,
    Hidden = {},
    NameValues = nil,
    Stopped = false,
    Busy = false,
    Mode = "",
    HideExtraArms = true,
    ExtraArmCount = 0,
    RealStateAtStart = nil,
    SafetyTripped = false,
    ClothingInfo = "",
    CollisionGuardConnections = {},
    CollisionResetCount = 0,
    CollisionShieldPairs = 0,
}

local BODY_PARTS = {
    Head=true, Torso=true, ["Left Arm"]=true, ["Right Arm"]=true,
    ["Left Leg"]=true, ["Right Leg"]=true,
    UpperTorso=true, LowerTorso=true,
    LeftUpperArm=true, LeftLowerArm=true, LeftHand=true,
    RightUpperArm=true, RightLowerArm=true, RightHand=true,
    LeftUpperLeg=true, LeftLowerLeg=true, LeftFoot=true,
    RightUpperLeg=true, RightLowerLeg=true, RightFoot=true,
}

local function getCharacter()
    local char = LP.Character
    if not char then return nil end
    return char,
        char:FindFirstChildOfClass("Humanoid"),
        char:FindFirstChild("HumanoidRootPart")
end

local function getRealAccessory(child)
    local a = child:FindFirstAncestorOfClass("Accessory")
    return a and a.Parent == State.SourceCharacter
end

-- Only hide clearly arm-related character cosmetics; never hide Tool or arbitrary skill effects.
local function isSupplementalArmPart(part)
    local char = State.SourceCharacter
    if not char or not part:IsA("BasePart") or not part:IsDescendantOf(char) then
        return false
    end
    if part:FindFirstAncestorOfClass("Tool") or part.Name == "HumanoidRootPart" then
        return false
    end
    if part.Parent == char and BODY_PARTS[part.Name] then return false end
    local obj = part
    local armLabel = false
    while obj and obj ~= char do
        local name = obj.Name:lower()
        if name:find("haki", 1, true) or name:find("buso", 1, true)
            or name:find("glove", 1, true) or name:find("sleeve", 1, true)
            or name:find("arm", 1, true) or name:find("hand", 1, true) then
            armLabel = true
            break
        end
        obj = obj.Parent
    end
    if not armLabel then return false end
    -- Don't hide distant projectiles with similar names.
    local arm = char:FindFirstChild("RightUpperArm") or char:FindFirstChild("Right Arm")
        or char:FindFirstChild("LeftUpperArm") or char:FindFirstChild("Left Arm")
    return arm and (arm.Position - part.Position).Magnitude < 5
end

local function isVisibleRealPart(part)
    if not part:IsA("BasePart") then return false end
    if not part:IsDescendantOf(State.SourceCharacter) then return false end
    if part.Name == "HumanoidRootPart" then return false end
    if part:FindFirstAncestorOfClass("Tool") then return false end
    return (part.Parent == State.SourceCharacter and BODY_PARTS[part.Name] == true)
        or (getRealAccessory(part) ~= nil)
        or (State.HideExtraArms and isSupplementalArmPart(part))
end

local function hideOne(item)
    if not State.SourceCharacter then return end
    if item:IsA("BasePart") and isVisibleRealPart(item) then
        if State.Hidden[item] == nil then
            State.Hidden[item] = item.LocalTransparencyModifier
        end
        item.LocalTransparencyModifier = 1
        -- The original face decal must not appear through a new head.
        if BODY_PARTS[item.Name] and item.Parent == State.SourceCharacter then
            for _, d in ipairs(item:GetDescendants()) do
                if d:IsA("Decal") or d:IsA("Texture") then
                    if State.Hidden[d] == nil then State.Hidden[d] = d.Transparency end
                    d.Transparency = 1
                end
            end
        end
    elseif (item:IsA("Decal") or item:IsA("Texture")) then
        local parentPart = item:FindFirstAncestorOfClass("BasePart")
        if parentPart and parentPart.Parent == State.SourceCharacter
            and BODY_PARTS[parentPart.Name] then
            if State.Hidden[item] == nil then State.Hidden[item] = item.Transparency end
            item.Transparency = 1
        end
    end
end

local function hideReal(char, humanoid)
    State.SourceCharacter = char
    State.NameValues = nil
    if humanoid then
        State.NameValues = {
            Humanoid = humanoid,
            DisplayDistanceType = humanoid.DisplayDistanceType,
            NameDisplayDistance = humanoid.NameDisplayDistance,
            HealthDisplayDistance = humanoid.HealthDisplayDistance,
        }
        pcall(function()
            humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            humanoid.NameDisplayDistance = 0
            humanoid.HealthDisplayDistance = 0
        end)
    end
    for _, item in ipairs(char:GetDescendants()) do hideOne(item) end
    State.AddedConnection = char.DescendantAdded:Connect(function(d)
        task.defer(function()
            if State.SourceCharacter == char and d.Parent then
                hideOne(d)
            end
        end)
    end)
end

local function removeOverlay()
    -- These connections are bound to individual cosmetic parts, not the UI.
    for _, conn in ipairs(State.CollisionGuardConnections) do
        pcall(function() conn:Disconnect() end)
    end
    State.CollisionGuardConnections = {}
    if State.RenderName then
        pcall(function() RunService:UnbindFromRenderStep(State.RenderName) end)
        State.RenderName = nil
    end
    if State.SyncConnection then
        State.SyncConnection:Disconnect()
        State.SyncConnection = nil
    end
    if State.AddedConnection then
        State.AddedConnection:Disconnect()
        State.AddedConnection = nil
    end
    -- Restore exact local transparency values, not all zeros.
    for inst, old in pairs(State.Hidden) do
        if inst and inst.Parent then
            pcall(function()
                if inst:IsA("BasePart") then
                    inst.LocalTransparencyModifier = old
                else
                    inst.Transparency = old
                end
            end)
        end
    end
    State.Hidden = {}
    local record = State.NameValues
    State.NameValues = nil
    if record and record.Humanoid and record.Humanoid.Parent then
        pcall(function()
            record.Humanoid.DisplayDistanceType = record.DisplayDistanceType
            record.Humanoid.NameDisplayDistance = record.NameDisplayDistance
            record.Humanoid.HealthDisplayDistance = record.HealthDisplayDistance
        end)
    end
    if State.Overlay then
        pcall(function() State.Overlay:Destroy() end)
        State.Overlay = nil
    end
    State.SourceCharacter = nil
    State.RealStateAtStart = nil
    State.ClothingInfo = ""
    State.CollisionShieldPairs = 0
    State.Mode = ""
end

local function stopAll()
    State.Stopped = true
    State.RequestToken = State.RequestToken + 1
    removeOverlay()
    if State.RespawnConnection then State.RespawnConnection:Disconnect() end
    for _, conn in ipairs(State.ExtraConnections) do pcall(function() conn:Disconnect() end) end
    State.ExtraConnections = {}
end
ENV.BF_FAKE_AVATAR_V13_STOP = stopAll

local function stripScripts(model)
    for _, obj in ipairs(model:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("LocalScript") or obj:IsA("ModuleScript") then
            pcall(function() obj:Destroy() end)
        end
    end
end

local function getTargetPlayerClone(userId, rig)
    local p = Players:GetPlayerByUserId(userId)
    if not p or not p.Character then return nil end
    local h = p.Character:FindFirstChildOfClass("Humanoid")
    if not h or h.RigType ~= rig then return nil end
    local char = p.Character
    local oldArchivable = char.Archivable
    local clone
    local ok = pcall(function()
        char.Archivable = true
        clone = char:Clone()
    end)
    pcall(function() char.Archivable = oldArchivable end)
    if ok then return clone end
    return nil
end

local function createAvatar(userId, rig)
    -- Prefer a clean avatar description over an in-combat player clone.
    -- This gives stable resting bind offsets, regardless of what skill they run.
    local okDesc, desc = pcall(function()
        return Players:GetHumanoidDescriptionFromUserIdAsync(userId)
    end)
    local model = nil
    if okDesc and desc then
        local okBuild, created = pcall(function()
            return Players:CreateHumanoidModelFromDescriptionAsync(desc, rig)
        end)
        if okBuild then model = created end
    end
    if model and desc then
        -- Do not invent clothing IDs; only use the target's Roblox description.
        local function addClassic(className, prop, assetId)
            if model:FindFirstChildOfClass(className) then return end
            assetId = tonumber(assetId)
            if not assetId or assetId <= 0 then return end
            local clothing = Instance.new(className)
            clothing[prop] = "rbxassetid://" .. tostring(assetId)
            clothing.Parent = model
        end
        pcall(function()
            addClassic("Shirt", "ShirtTemplate", desc.Shirt)
            addClassic("Pants", "PantsTemplate", desc.Pants)
            addClassic("ShirtGraphic", "Graphic", desc.GraphicTShirt)
        end)
    end
    if desc then pcall(function() desc:Destroy() end) end
    if model then return model, "DESCRIPTION MODEL" end

    -- In-server fallback when the client cannot generate a description avatar.
    local live = getTargetPlayerClone(userId, rig)
    if live then return live, "PLAYER CLONE" end

    -- Backup on Roblox clients supporting user-model generation directly.
    local okUser, byUser = pcall(function()
        return Players:CreateHumanoidModelFromUserIdAsync(userId)
    end)
    if okUser and byUser then return byUser, "USER MODEL" end
    local okOld, legacy = pcall(function()
        return Players:CreateHumanoidModelFromUserId(userId)
    end)
    if okOld and legacy then return legacy, "USER MODEL OLD" end
    return nil, "Roblox không cho tải model avatar trong phiên này"
end

-- V12: Solve avatar as a visual rig with one inert clothing-only Humanoid.
-- All fake BaseParts are anchored, so no fake physics/joints can push the real avatar.
-- The fake's OWN C0/C1 bind offsets keep its limbs attached when proportions differ.
local function isRigJoint(obj)
    return obj:IsA("Motor6D") or obj:IsA("AnimationConstraint")
end

local function readRigJoint(obj)
    local success, p0, p1, c0, c1 = pcall(function()
        return obj.Part0, obj.Part1, obj.C0, obj.C1
    end)
    if success and p0 and p1 and typeof(c0) == "CFrame" and typeof(c1) == "CFrame" then
        return p0, p1, c0, c1
    end
end

local function collectBody(model)
    local body = {}
    local n = 0
    for _, part in ipairs(model:GetChildren()) do
        if part:IsA("BasePart") and (BODY_PARTS[part.Name] or part.Name == "HumanoidRootPart") then
            if not body[part.Name] then
                body[part.Name] = part
                n = n + 1
            end
        end
    end
    return body, n
end

local function createRigLinks(model, body)
    local edges, childHasLink = {}, {}
    local function addLink(name, p0, p1, c0, c1)
        if body[p0.Name] ~= p0 or body[p1.Name] ~= p1
            or childHasLink[p1.Name] or p0 == p1 then return end
        local e = {
            name = name, a = p0.Name, b = p1.Name,
            c0 = c0, c1 = c1,
            key = p0.Name .. ">" .. p1.Name,
        }
        edges[#edges + 1] = e
        childHasLink[p1.Name] = true
    end

    -- Normal Roblox rigs: Motor6D; newer rigs: AnimationConstraint.
    for _, obj in ipairs(model:GetDescendants()) do
        if isRigJoint(obj) then
            local p0, p1, c0, c1 = readRigJoint(obj)
            if p0 and p1 then addLink(obj.Name, p0, p1, c0, c1) end
        end
    end

    -- Fallback for a partially migrated rig: matching RigAttachments.
    for childName, child in pairs(body) do
        if childName ~= "HumanoidRootPart" and not childHasLink[childName] then
            for _, att in ipairs(child:GetChildren()) do
                if att:IsA("Attachment") and att.Name:sub(-13) == "RigAttachment" then
                    for parentName, parent in pairs(body) do
                        if parentName ~= childName then
                            local other = parent:FindFirstChild(att.Name)
                            if other and other:IsA("Attachment") then
                                addLink(att.Name, parent, child, other.CFrame, att.CFrame)
                                break
                            end
                        end
                    end
                end
                if childHasLink[childName] then break end
            end
        end
    end

    -- Root-first traversal: a child can only be placed after its fake parent.
    local sorted, visited, used = {}, {HumanoidRootPart = true}, {}
    for _ = 1, #edges do
        local progressed = false
        for i, e in ipairs(edges) do
            if not used[i] and visited[e.a] and not visited[e.b] then
                sorted[#sorted + 1] = e
                used[i] = true
                visited[e.b] = true
                progressed = true
            end
        end
        if not progressed then break end
    end
    return sorted, visited
end

local function getAccessoryBinding(accessory, body)
    local handle = accessory:FindFirstChild("Handle")
    if not (handle and handle:IsA("BasePart")) then
        handle = accessory:FindFirstChildWhichIsA("BasePart", true)
    end
    if not handle then return nil end

    -- Most accurate source: welded handle's relative pose in the cosmetic rig.
    for _, obj in ipairs(accessory:GetDescendants()) do
        if obj:IsA("JointInstance") or obj:IsA("WeldConstraint") then
            local a, b = obj.Part0, obj.Part1
            if a and b then
                if b == handle and body[a.Name] == a then
                    if obj:IsA("JointInstance") then
                        return handle, a.Name, obj.C0 * obj.C1:Inverse()
                    else
                        return handle, a.Name, a.CFrame:ToObjectSpace(handle.CFrame)
                    end
                elseif a == handle and body[b.Name] == b then
                    if obj:IsA("JointInstance") then
                        return handle, b.Name, obj.C1 * obj.C0:Inverse()
                    else
                        return handle, b.Name, b.CFrame:ToObjectSpace(handle.CFrame)
                    end
                end
            end
        end
    end
    -- Avatar items generated from HumanoidDescription usually have Attachments.
    for _, att in ipairs(handle:GetChildren()) do
        if att:IsA("Attachment") then
            for name, part in pairs(body) do
                local other = part:FindFirstChild(att.Name)
                if other and other:IsA("Attachment") then
                    return handle, name, other.CFrame * att.CFrame:Inverse()
                end
            end
        end
    end
    return nil
end

local function linkOverlay(model, char, realHum, realRoot)
    local fakeHum = model:FindFirstChildOfClass("Humanoid")
    local fakeRoot = model:FindFirstChild("HumanoidRootPart")
    if not fakeHum or not fakeRoot or fakeHum.RigType ~= realHum.RigType then
        error("Rig avatar không tương thích R6/R15")
    end
    stripScripts(model)
    for _, item in ipairs(model:GetChildren()) do
        if item:IsA("Tool") then item:Destroy() end
    end

    local body, bodyCount = collectBody(model)
    local links, reached = createRigLinks(model, body)
    local realBody = collectBody(char)
    if not body.HumanoidRootPart or bodyCount < 6 or #links < bodyCount - 2 then
        error("Rig avatar thiếu khớp cơ thể: " .. tostring(#links) .. "/" .. tostring(bodyCount - 1))
    end
    for name in pairs(body) do
        if not realBody[name] then
            error("Rig khác bộ phận: " .. name)
        end
    end

    local extras, baseLocal = {}, {}
    local suspectCount = 0
    for _, accessory in ipairs(model:GetChildren()) do
        if accessory:IsA("Accessory") then
            local handle, bodyName, offset = getAccessoryBinding(accessory, body)
            if handle and bodyName and reached[bodyName] then
                local n = accessory.Name:lower()
                local looksLikeArms = n:find("arm", 1, true) ~= nil
                    or n:find("hand", 1, true) ~= nil
                    or n:find("glove", 1, true) ~= nil
                    or n:find("buso", 1, true) ~= nil
                    or n:find("haki", 1, true) ~= nil
                local shoulder = false
                local isLayeredClothing = accessory:FindFirstChildWhichIsA("WrapLayer", true) ~= nil
                pcall(function() shoulder = accessory.AccessoryType == Enum.AccessoryType.Shoulder end)
                for _, part in ipairs(accessory:GetDescendants()) do
                    if part:IsA("BasePart") then
                        -- V7 made every secondary accessory limb visible, causing
                        -- duplicate arm/glove meshes. V9 hides suspicious parts.
                        -- Layered garments are not "extra arms" even if they have
                        -- multiple visual MeshParts or an arm/shoulder-like name.
                        local suspect = (not isLayeredClothing)
                            and ((part ~= handle) or looksLikeArms or shoulder)
                        if suspect then suspectCount = suspectCount + 1 end
                        extras[part] = {
                            anchorName = bodyName,
                            offset = offset * handle.CFrame:ToObjectSpace(part.CFrame),
                            suspect = suspect,
                        }
                    end
                end
            end
        end
    end

    State.ExtraArmCount = suspectCount
    model.Name = "BF_FAKE_AVATAR_VISUAL_V13"
    model.PrimaryPart = fakeRoot
    for _, obj in ipairs(model:GetDescendants()) do
        if obj:IsA("BasePart") then
            -- No joints/constraints or forces link this model to real gameplay.
            obj.Anchored = true
            obj.CanCollide = false
            obj.CanTouch = false
            obj.CanQuery = false
            obj.Massless = true
            baseLocal[obj] = obj.LocalTransparencyModifier
            if obj == fakeRoot then
                obj.Transparency = 1
            end
        elseif obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
            obj.Enabled = false
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
            -- Never duplicate a target player's transient combat effects.
            obj.Enabled = false
        end
    end

    -- Clothing must have a Humanoid as a sibling in its Model. Keep this ONE
    -- humanoid solely for visual clothing rendering, but shut down its physics.
    -- It has no connection to LP.Character, and EVERY fake BasePart is Anchored.
    pcall(function()
        fakeHum.RequiresNeck = false
        fakeHum.BreakJointsOnDeath = false
        fakeHum.AutoRotate = false
        fakeHum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        fakeHum.NameDisplayDistance = 0
        fakeHum.HealthDisplayDistance = 0
    end)
    pcall(function()
        fakeHum.EvaluateStateMachine = false
    end)
    pcall(function()
        if fakeHum.Health <= 0 then
            fakeHum.MaxHealth = math.max(100, fakeHum.MaxHealth)
            fakeHum.Health = fakeHum.MaxHealth
        end
    end)

    -- Cosmetic rig is manually solved on the render thread.
    -- Remove its Motor6Ds AFTER reading bind offsets; all parts remain Anchored.
    for _, obj in ipairs(model:GetDescendants()) do
        if isRigJoint(obj) or obj:IsA("JointInstance") or obj:IsA("Constraint")
            or obj:IsA("BodyMover") or obj:IsA("Animator") then
            obj:Destroy()
        end
    end
    -- Do NOT destroy fakeHum: Roblox would stop rendering Shirt/Pants.
    -- Destroy ONLY extra controllers and nonessential fake humanoids.
    for _, obj in ipairs(model:GetDescendants()) do
        if (obj:IsA("Humanoid") and obj ~= fakeHum)
            or obj:IsA("AnimationController") or obj:IsA("Animator")
            or obj:IsA("VehicleSeat") or obj:IsA("Seat") then
            pcall(function() obj:Destroy() end)
        end
    end

    -- Clothing status helps distinguish V9's missing Humanoid from avatars
    -- that genuinely have no classic clothing data on the Roblox profile.
    local shirtCount, pantsCount, teeCount, layeredCount = 0, 0, 0, 0
    for _, obj in ipairs(model:GetChildren()) do
        if obj:IsA("Shirt") and obj.ShirtTemplate ~= "" then
            shirtCount = shirtCount + 1
        elseif obj:IsA("Pants") and obj.PantsTemplate ~= "" then
            pantsCount = pantsCount + 1
        elseif obj:IsA("ShirtGraphic") and obj.Graphic ~= "" then
            teeCount = teeCount + 1
        elseif obj:IsA("Accessory") and obj:FindFirstChildWhichIsA("WrapLayer", true) then
            layeredCount = layeredCount + 1
        end
    end
    State.ClothingInfo = string.format("Áo:%d Quần:%d T:%d L:%d",
        shirtCount, pantsCount, teeCount, layeredCount)
    if shirtCount == 0 and pantsCount == 0 and layeredCount == 0 then
        warn("[BF Fake Avatar V12] Avatar không có Shirt/Pants/Layered được tải từ Roblox. "
            .. "Trang phục mục tiêu có thể không chứa các asset này hoặc client không tải được.")
    end

    -- Store read-only baseline. V12 NEVER writes these real gameplay properties.
    local baseline = {
        RootAnchored = realRoot.Anchored,
        PlatformStand = realHum.PlatformStand,
        WalkSpeed = realHum.WalkSpeed,
    }
    State.RealStateAtStart = baseline
    State.SafetyTripped = false

    -- Cache real joints once. Only reindex if Blox Fruits replaces body joints.
    local realJoints, lastIndexTime = {}, 0
    local function indexRealJoints()
        realJoints = {}
        for _, obj in ipairs(char:GetDescendants()) do
            if isRigJoint(obj) then
                local a, b, c0, c1 = readRigJoint(obj)
                if a and b and realBody[a.Name] == a and realBody[b.Name] == b then
                    local key = a.Name .. ">" .. b.Name
                    realJoints[key] = { joint = obj, baseC0 = c0, baseC1 = c1 }
                end
            end
        end
        lastIndexTime = os.clock()
    end
    indexRealJoints()

    local visualParts = {}
    for _, obj in ipairs(model:GetDescendants()) do
        if obj:IsA("BasePart") then visualParts[#visualParts + 1] = obj end
    end

    State.CollisionResetCount = 0
    -- Prevent anchored fake torsos from physically pushing the REAL character.
    -- The engine may turn UpperTorso/LowerTorso.CanCollide back on when a model
    -- contains Humanoid, even when disabled before parenting to Workspace.Camera.
    -- Defense A: NoCollisionConstraint pairs never apply force or weld bodies.
    -- Defense B: property-change watchers + PreSimulation keep fake parts noncolliding.
    local collisionShield = Instance.new("Folder")
    collisionShield.Name = "BFV13_NoCollisionShield"
    collisionShield.Parent = model
    local realPhysicsParts = {}
    for _, part in pairs(realBody) do
        if part and part:IsA("BasePart") and part:IsDescendantOf(char) then
            table.insert(realPhysicsParts, part)
        end
    end
    -- Explicitly include the real HumanoidRootPart even on nonstandard rigs.
    if not realBody.HumanoidRootPart then
        table.insert(realPhysicsParts, realRoot)
    end
    local pairCount, pairFailures = 0, 0
    for _, visual in ipairs(visualParts) do
        for _, physical in ipairs(realPhysicsParts) do
            local ok = pcall(function()
                local nc = Instance.new("NoCollisionConstraint")
                nc.Name = "BFV13_Filter"
                nc.Part0 = visual
                nc.Part1 = physical
                nc.Parent = collisionShield
            end)
            if ok then pairCount = pairCount + 1 else pairFailures = pairFailures + 1 end
        end
    end
    State.CollisionShieldPairs = pairCount
    if pairCount == 0 or pairFailures > 0 then
        error("Không thiết lập được đầy đủ NoCollisionConstraint (" .. pairCount
            .. " thành công / " .. pairFailures .. " lỗi). Đã hủy fake để bảo vệ di chuyển.")
    end
    local function enforceCollisionOff()
        if State.Stopped or State.Overlay ~= model then return end
        for _, visual in ipairs(visualParts) do
            if visual.Parent then
                if visual.CanCollide then
                    State.CollisionResetCount = State.CollisionResetCount + 1
                    visual.CanCollide = false
                end
                if visual.CanTouch then visual.CanTouch = false end
                if visual.CanQuery then visual.CanQuery = false end
            end
        end
    end
    for _, visual in ipairs(visualParts) do
        local conn = visual:GetPropertyChangedSignal("CanCollide"):Connect(function()
            if State.Overlay == model and visual.Parent and visual.CanCollide then
                State.CollisionResetCount = State.CollisionResetCount + 1
                visual.CanCollide = false
            end
        end)
        table.insert(State.CollisionGuardConnections, conn)
    end
    -- Prior to physics simulation; unlike RenderStep, this protects the physics timestep.
    State.SyncConnection = RunService.PreSimulation:Connect(enforceCollisionOff)
    enforceCollisionOff()
    -- Reconstruct animation DELTA relative to the SOURCE rig, then apply that
    -- delta to the TARGET rig's own rest offsets.  V10 tried to compensate
    -- for C0/C1 twice, algebraically cancelling the target proportions.
    local function sampleJointPose(edge)
        local realA, realB = realBody[edge.a], realBody[edge.b]
        if not realA or not realB or not realA.Parent or not realB.Parent then
            return CFrame.new()
        end
        local liveRelative = realA.CFrame:ToObjectSpace(realB.CFrame)
        local record = realJoints[edge.key]
        if record and record.joint and record.joint.Parent then
            local a, b, c0, c1 = readRigJoint(record.joint)
            if a == realA and b == realB and c0 and c1 then
                return c0:Inverse() * liveRelative * c1
            end
        end
        if os.clock() - lastIndexTime > 0.75 then
            indexRealJoints()
        end
        -- Missing/replaced joint: approximate using the original fake bind.
        return edge.c0:Inverse() * liveRelative * edge.c1
    end

    -- R6: weapon scripts sometimes override RootJoint and swing the whole
    -- torso through 90-180 degrees.  In V10 this looked like a ragdoll right
    -- after switching.  Keep the CORE upright, but let arms/legs still animate.
    local clampedCoreCount = 0
    local function clampCorePose(edge, pose)
        local isCore = edge.a == "HumanoidRootPart"
            and (edge.b == "Torso" or edge.b == "LowerTorso")
        if not isCore then return pose end
        local rx, _, rz = pose:ToOrientation()
        local maxTilt = math.rad(42)
        if math.abs(rx) > maxTilt or math.abs(rz) > maxTilt then
            clampedCoreCount = clampedCoreCount + 1
            -- Keep small core displacement, avoid wildly offset meshes.
            local p = pose.Position
            local position = CFrame.new(
                math.clamp(p.X, -0.7, 0.7),
                math.clamp(p.Y, -0.7, 0.7),
                math.clamp(p.Z, -0.7, 0.7)
            )
            return position
        end
        return pose
    end

    local function setVisible(active)
        for _, part in ipairs(visualParts) do
            local isBody = body[part.Name] == part
            local accessory = extras[part]
            local displayed = active and (
                (isBody and reached[part.Name])
                or (accessory ~= nil and (not State.HideExtraArms or not accessory.suspect))
            )
            if part == fakeRoot or not displayed then
                part.LocalTransparencyModifier = 1
            else
                -- Skill transformations sometimes set the REAL body parts'
                -- Transparency=1. That affects only the game-owned body;
                -- never copy it to the cosmetic avatar. Preserve the
                -- target avatar's own appearance/hidden state instead.
                part.LocalTransparencyModifier = baseLocal[part] or 0
            end
        end
    end

    local function updateRealVisibility(active)
        for inst, original in pairs(State.Hidden) do
            if inst and inst.Parent then
                local currentPart = inst:IsA("BasePart") and inst or inst:FindFirstAncestorOfClass("BasePart")
                local cover = currentPart and (
                    (currentPart.Parent == char and body[currentPart.Name] and reached[currentPart.Name])
                    or getRealAccessory(currentPart)
                    or (State.HideExtraArms and isSupplementalArmPart(currentPart))
                )
                if inst:IsA("BasePart") then
                    inst.LocalTransparencyModifier = active and cover and 1 or original
                else
                    inst.Transparency = active and cover and 1 or original
                end
            end
        end
    end

    local parent = Workspace.CurrentCamera or Workspace
    model.Parent = parent
    enforceCollisionOff()  -- humanoid can flip CanCollide during parenting
    task.defer(enforceCollisionOff)
    -- SKILL SKIN LOCK:
    -- Keep cosmetics active during temporary root tilt, humanoid animations,
    -- original body transparency, or temporary body-joint replacement.
    -- V12 treated these normal skill effects as failures and exposed the
    -- original skin. V13 never disables the overlay for those conditions.
    local scanAt = 0
    local lastGoodOffsets = {}
    local lastFlatForward = Vector3.new(0, 0, -1)
    local lastGoodAt = 0
    local lastRootTiltWarning = 0
    local lastFallbackWarning = 0
    local poseFallbackCount = 0
    State.SkillPoseFallbacks = 0
    State.SkillTiltFrames = 0
    State.SkillVisibilityKeeps = 0

    local function draw()
        if State.Stopped or State.Overlay ~= model or LP.Character ~= char then
            return
        end
        if not model.Parent then return end
        local currentRoot = char:FindFirstChild("HumanoidRootPart")
        local hasRealRoot = currentRoot and currentRoot:IsA("BasePart")
        local sourceCFrame = hasRealRoot and currentRoot.CFrame or fakeRoot.CFrame

        -- Render only: a skill can rotate the gameplay root by >90 degrees.
        -- Keep cosmetic torso upright in world space, while following its
        -- POSITION and preserving animation on the independent fake rig.
        local rootUp = sourceCFrame.UpVector.Y
        local look = sourceCFrame.LookVector
        local flat = Vector3.new(look.X, 0, look.Z)
        if flat.Magnitude > 0.05 and rootUp > 0.40 then
            lastFlatForward = flat.Unit
        end
        if hasRealRoot then
            if rootUp < 0.40 then
                State.SkillTiltFrames = State.SkillTiltFrames + 1
                fakeRoot.CFrame = CFrame.lookAt(
                    sourceCFrame.Position,
                    sourceCFrame.Position + lastFlatForward
                )
                if os.clock() - lastRootTiltWarning > 8 then
                    lastRootTiltWarning = os.clock()
                    warn("[BF Avatar V13] Skill/root tilt detected: keeping fake skin; real gameplay physics untouched")
                end
            else
                fakeRoot.CFrame = sourceCFrame
            end
        end

        -- Sample each source joint as in V12; do not weld/anchor/move REAL parts.
        -- In a skill's brief transformation animation the source rig may become
        -- partially invalid. Freeze the last valid cosmetic pose instead of
        -- setting active=false and showing the player's original appearance.
        local solved = hasRealRoot
        if solved then
            for _, edge in ipairs(links) do
                local a, b = body[edge.a], body[edge.b]
                local realA, realB = realBody[edge.a], realBody[edge.b]
                if a and b and a.Parent and b.Parent and realA and realB
                    and realA.Parent and realB.Parent then
                    local pose = clampCorePose(edge, sampleJointPose(edge))
                    b.CFrame = a.CFrame * edge.c0 * pose * edge.c1:Inverse()
                else
                    solved = false
                    break
                end
            end
        end

        if solved then
            local fakeHead = body.Head
            local realHead = realBody.Head
            local fakeChest = body.UpperTorso or body.Torso
            local realChest = realBody.UpperTorso or realBody.Torso
            if fakeHead and realHead and realHead.Parent and
                (fakeHead.Position - realHead.Position).Magnitude > 5 then
                solved = false
            end
            if fakeChest and realChest and realChest.Parent and
                (fakeChest.Position - realChest.Position).Magnitude > 5 then
                solved = false
            end
        end

        if not solved and next(lastGoodOffsets) ~= nil then
            poseFallbackCount = poseFallbackCount + 1
            State.SkillPoseFallbacks = poseFallbackCount
            for name, offset in pairs(lastGoodOffsets) do
                local part = body[name]
                if part and part.Parent then
                    part.CFrame = fakeRoot.CFrame * offset
                end
            end
            if os.clock() - lastFallbackWarning > 6 then
                lastFallbackWarning = os.clock()
                warn("[BF Avatar V13] Source pose temporarily invalid; using last good visual pose, not original avatar")
            end
        elseif solved then
            for name, part in pairs(body) do
                if name ~= "HumanoidRootPart" and part and part.Parent then
                    lastGoodOffsets[name] = fakeRoot.CFrame:ToObjectSpace(part.CFrame)
                end
            end
            lastGoodAt = os.clock()
        elseif lastGoodAt == 0 then
            -- Very first frame after avatar creation; use the avatar's bind
            -- positions, then accept normal joint data as soon as it arrives.
            for name, part in pairs(body) do
                if name ~= "HumanoidRootPart" and part and part.Parent then
                    lastGoodOffsets[name] = fakeRoot.CFrame:ToObjectSpace(part.CFrame)
                end
            end
            lastGoodAt = os.clock()
        end

        -- Accessories remain attached to the cosmetic rig, not the real rig.
        for part, data in pairs(extras) do
            local anchor = body[data.anchorName]
            if part.Parent and anchor and anchor.Parent then
                part.CFrame = anchor.CFrame * data.offset
            end
        end

        -- New Blox Fruits effects can add additional arm adornments; re-hide
        -- only body/accessory parts, leaving Tools and skill projectiles alone.
        if State.HideExtraArms and os.clock() - scanAt > 0.6 then
            scanAt = os.clock()
            for _, inst in ipairs(char:GetDescendants()) do
                if inst:IsA("BasePart") and isVisibleRealPart(inst)
                    and State.Hidden[inst] == nil then
                    hideOne(inst)
                end
            end
        end

        -- Maintain the V12 collision shield. NoCollisionConstraint prevents
        -- visual torso collisions even if Roblox toggles fake CanCollide on.
        enforceCollisionOff()
        setVisible(true)
        updateRealVisibility(true)
        State.SkillVisibilityKeeps = State.SkillVisibilityKeeps + 1
    end

    -- Bind AFTER native camera/character transparency controllers.
    -- This prevents the real character's arms from appearing through the fake avatar.
    local renderName = "BF_FAKE_AVATAR_V13_" .. tostring(LP.UserId)
    State.RenderName = renderName
    local errors = 0
    RunService:BindToRenderStep(renderName, Enum.RenderPriority.Last.Value + 50, function()
        local ok, err = pcall(draw)
        if not ok then
            errors = errors + 1
            if errors == 1 or errors == 50 then
                warn("[BF Fake Avatar V13] Visual sync error (fake remains visible): ", err)
            end
            -- Do NOT delete cosmetics because an occasional skill frame has
            -- missing joints. Keep previous cosmetic pose and collision guard.
            pcall(enforceCollisionOff)
        else
            errors = 0
        end
    end)
    draw()
    return "V13 SKIN LOCK | " .. tostring(#links) .. " khớp | " .. State.ClothingInfo
end

local function showStatus(statusLabel, value)
    if statusLabel and statusLabel.Parent then
        statusLabel.Text = tostring(value)
    end
end

-- Automatic lightweight switch audit: if the avatar still tilts,
-- rootUp (real) vs fakeTorsoUp separates real-physics from visual-only faults.
-- Writes JSON via an executor's writefile function when available.
local function auditAvatarSwitch(model, char, hum, root, token)
    local data = {version = "V13", result = "", samples = {}}
    local function dotUp(part)
        if part and part:IsA("BasePart") and part.Parent then
            return math.floor(part.CFrame.UpVector.Y * 1000) / 1000
        end
        return nil
    end
    task.spawn(function()
        local started = os.clock()
        for _ = 1, 51 do
            if State.Stopped or token ~= State.RequestToken or LP.Character ~= char then
                data.result = "interrupted"
                break
            end
            local realTorso = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
            local fakeTorso = model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
            local ok, state = pcall(function() return tostring(hum:GetState()) end)
            table.insert(data.samples, {
                t = math.floor((os.clock() - started)*100)/100,
                realRootUp = dotUp(root),
                realTorsoUp = dotUp(realTorso),
                fakeTorsoUp = dotUp(fakeTorso),
                rootAnchored = root.Anchored,
                platformStand = hum.PlatformStand,
                walkSpeed = hum.WalkSpeed,
                humanoidState = ok and state or "unknown",
                speed = math.floor(root.AssemblyLinearVelocity.Magnitude * 10)/10,
                fakeExists = model.Parent ~= nil,
                fakeUpperTorsoCanCollide = fakeTorso and fakeTorso.CanCollide or nil,
                fakeLowerTorsoCanCollide = model:FindFirstChild("LowerTorso") and model.LowerTorso.CanCollide or nil,
                collisionShieldPairs = State.CollisionShieldPairs,
                collisionResetCount = State.CollisionResetCount,
                skillPoseFallbacks = State.SkillPoseFallbacks or 0,
                skillTiltFrames = State.SkillTiltFrames or 0,
                skinLockFrames = State.SkillVisibilityKeeps or 0,
                realFloorMaterial = tostring(hum.FloorMaterial),
            })
            task.wait(0.2)
        end
        if data.result == "" then data.result = "complete" end
        if type(writefile) == "function" then
            local ok, err = pcall(function()
                writefile("BF_V13_SKILL_AUDIT.json", HttpService:JSONEncode(data))
            end)
            if ok then
                warn("[BF FAKE AVATAR V12] Saved BF_V13_SKILL_AUDIT.json")
            else
                warn("[BF FAKE AVATAR V12] Cannot save audit: ", err)
            end
        else
            warn("[BF FAKE AVATAR V12] writefile unavailable; diagnostic audit not saved")
        end
    end)
end

local function applyUserId(userId, statusLabel)
    userId = tonumber(userId)
    if not userId or userId < 1 then
        showStatus(statusLabel, "UserId không hợp lệ")
        return
    end
    State.RequestToken = State.RequestToken + 1
    local token = State.RequestToken
    showStatus(statusLabel, "Đang tải avatar...")

    task.spawn(function()
        if State.Busy then
            while State.Busy and not State.Stopped and token == State.RequestToken do
                task.wait(0.05)
            end
        end
        if State.Stopped or token ~= State.RequestToken then return end
        State.Busy = true
        local model = nil
        local success, err = pcall(function()
            local char, hum, root = getCharacter()
            if not char or not hum or not root then error("Chưa có nhân vật") end
            if root.Anchored or hum.PlatformStand then
                error("Nhân vật thật đang bị khóa di chuyển. Dùng FIX DI CHUYEN hoặc rejoin trước khi fake")
            end
            if root.CFrame.UpVector.Y < 0.60 then
                error("Root nhân vật thật đã bị nghiêng trước khi fake. Hãy rejoin rồi thử V13.")
            end
            if char:GetAttribute("AnimeDiceFakeAvatarV3") then
                error("Đang chạy script V3 thay Character. Rejoin rồi dùng V13")
            end
            local created, source = createAvatar(userId, hum.RigType)
            if not created then error(source) end
            model = created
            if State.Stopped or token ~= State.RequestToken then return end
            if LP.Character ~= char then error("Nhân vật vừa respawn") end
            removeOverlay()
            -- Register overlay before rendering its skeleton.
            State.Overlay = model
            State.Mode = linkOverlay(model, char, hum, root)
            hideReal(char, hum)
            State.CurrentUserId = userId
            auditAvatarSwitch(model, char, hum, root, token)
            showStatus(statusLabel, "Đã fake " .. tostring(userId) .. " | " .. State.Mode .. "")
        end)
        if not success then
            -- A failed load should restore the previous original appearance.
            removeOverlay()
            showStatus(statusLabel, "Lỗi V13: " .. tostring(err):sub(1, 180))
            warn("[BF FAKE AVATAR V13]", err)
        end
        if model and (State.Stopped or token ~= State.RequestToken or not success) then
            pcall(function() model:Destroy() end)
        end
        State.Busy = false
    end)
end

local function restoreMe(statusLabel)
    State.RequestToken = State.RequestToken + 1
    State.CurrentUserId = nil
    removeOverlay()
    showStatus(statusLabel, "Đã khôi phục avatar gốc • animation game giữ nguyên")
end

-- USER-INITIATED rescue only. Unlike the fake-avatar renderer, this action
-- intentionally unlocks the real character after old scripts leave it stuck.
-- Do not invoke mid-transformation, seated or inside a scripted cutscene.
local function rescueMovement(statusLabel)
    restoreMe(statusLabel)
    local char, hum, root = getCharacter()
    if not char or not hum or not root then
        showStatus(statusLabel, "Không tìm thấy nhân vật thật; hãy respawn hoặc rejoin")
        return
    end
    local issues = {}
    pcall(function()
        if root.Anchored then
            root.Anchored = false
            table.insert(issues, "bỏ Anchor")
        end
    end)
    pcall(function()
        if hum.PlatformStand then
            hum.PlatformStand = false
            table.insert(issues, "bỏ PlatformStand")
        end
        if hum.Sit then hum.Sit = false end
        hum.AutoRotate = true
        if hum.WalkSpeed <= 0 then
            hum.WalkSpeed = 16
            table.insert(issues, "WalkSpeed=16")
        end
        -- User pressed the recovery button intentionally; do not do this
        -- automatically during a skill or transformation.
        if root.CFrame.UpVector.Y < 0.60 then
            local forward = root.CFrame.LookVector
            local flat = Vector3.new(forward.X, 0, forward.Z)
            if flat.Magnitude < 0.01 then
                flat = Vector3.new(0, 0, -1)
            else
                flat = flat.Unit
            end
            root.CFrame = CFrame.lookAt(root.Position, root.Position + flat)
            root.AssemblyAngularVelocity = Vector3.zero
            table.insert(issues, "dựng lại Root")
        end
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
    end)
    pcall(function()
        local camera = Workspace.CurrentCamera
        if camera then camera.CameraSubject = hum end
    end)
    if #issues == 0 then
        showStatus(statusLabel, "Không thấy Anchor/PlatformStand; nếu còn kẹt hãy rejoin")
    else
        showStatus(statusLabel, "Đã thử khôi phục: " .. table.concat(issues, ", "))
    end
end

local function resolveUsername(username, statusLabel)
    username = tostring(username or ""):match("^%s*(.-)%s*$")
    username = username:gsub("^@", "")
    if username == "" then
        showStatus(statusLabel, "Nhập username Roblox")
        return
    end
    if tonumber(username) then
        applyUserId(tonumber(username), statusLabel)
        return
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Name:lower() == username:lower()
          or p.DisplayName:lower() == username:lower() then
            applyUserId(p.UserId, statusLabel)
            return
        end
    end
    showStatus(statusLabel, "Đang tìm username...")
    task.spawn(function()
        local ok, userId = pcall(function()
            return Players:GetUserIdFromNameAsync(username)
        end)
        if ok and userId and not State.Stopped then
            applyUserId(userId, statusLabel)
        else
            showStatus(statusLabel, "Không tìm thấy username")
        end
    end)
end

State.RespawnConnection = LP.CharacterAdded:Connect(function(char)
    local id = State.CurrentUserId
    State.RequestToken = State.RequestToken + 1
    removeOverlay()
    if not id then return end
    task.spawn(function()
        char:WaitForChild("Humanoid", 20)
        char:WaitForChild("HumanoidRootPart", 20)
        task.wait(1.2)
        if not State.Stopped and LP.Character == char and State.CurrentUserId == id then
            applyUserId(id, nil)
        end
    end)
end)


-- UI parent
local uiParent = PG

if typeof(gethui) == "function" then
    pcall(function()
        local h = gethui()
        if h then
            uiParent = h
        end
    end)
end

for _, oldName in ipairs({"AnimeDiceFakeAvatarV33", "BloxFruitsFakeAvatarV40", "BloxFruitsFakeAvatarV50", "BloxFruitsFakeAvatarV60", "BloxFruitsFakeAvatarV70", "BloxFruitsFakeAvatarV80", "BloxFruitsFakeAvatarV90", "BloxFruitsFakeAvatarV100", "BloxFruitsFakeAvatarV110", "BloxFruitsFakeAvatarV120", "BloxFruitsFakeAvatarV130"}) do
    local old = uiParent:FindFirstChild(oldName)
    if old then old:Destroy() end
end
local gui = Instance.new("ScreenGui")
gui.Name = "BloxFruitsFakeAvatarV130"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 2147483647
gui.Parent = uiParent

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.fromOffset(128, 30)
toggle.Position = UDim2.fromOffset(179, 62)
toggle.BackgroundColor3 = Color3.fromRGB(43, 120, 255)
toggle.BorderSizePixel = 0
toggle.Text = "FAKE AVATAR"
toggle.TextColor3 = Color3.new(1,1,1)
toggle.TextSize = 15
toggle.Font = Enum.Font.GothamBold
toggle.Parent = gui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 9)
toggleCorner.Parent = toggle

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(370, 500)
frame.Position = UDim2.fromOffset(18, 120)
frame.BackgroundColor3 = Color3.fromRGB(18, 19, 24)
frame.BorderSizePixel = 0
frame.Parent = gui
frame.Name = "AvatarMainFrame"
frame.Visible = false -- One unified startup panel: open Avatar from dkhang or K.

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 42)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "BF FAKE AVATAR • SKILL SKIN LOCK"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 34)
close.Position = UDim2.new(1, -40, 0, 4)
close.BackgroundColor3 = Color3.fromRGB(45, 46, 55)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.TextSize = 16
close.Font = Enum.Font.GothamBold
close.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = close

local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -28, 0, 40)
input.Position = UDim2.fromOffset(14, 50)
input.BackgroundColor3 = Color3.fromRGB(37, 38, 46)
input.BorderSizePixel = 0
input.PlaceholderText = "Nhập username Roblox..."
input.Text = ""
input.TextColor3 = Color3.new(1,1,1)
input.PlaceholderColor3 = Color3.fromRGB(145,145,155)
input.TextSize = 15
input.Font = Enum.Font.Gotham
input.ClearTextOnFocus = false
input.Parent = frame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 8)
inputCorner.Parent = input

local apply = Instance.new("TextButton")
apply.Size = UDim2.new(0.5, -18, 0, 38)
apply.Position = UDim2.fromOffset(14, 98)
apply.BackgroundColor3 = Color3.fromRGB(36, 184, 92)
apply.BorderSizePixel = 0
apply.Text = "FAKE AVATAR"
apply.TextColor3 = Color3.new(1,1,1)
apply.TextSize = 14
apply.Font = Enum.Font.GothamBold
apply.Parent = frame

local applyCorner = Instance.new("UICorner")
applyCorner.CornerRadius = UDim.new(0, 8)
applyCorner.Parent = apply

local restore = Instance.new("TextButton")
restore.Size = UDim2.new(0.5, -18, 0, 38)
restore.Position = UDim2.new(0.5, 4, 0, 98)
restore.BackgroundColor3 = Color3.fromRGB(70, 72, 84)
restore.BorderSizePixel = 0
restore.Text = "RESTORE ME"
restore.TextColor3 = Color3.new(1,1,1)
restore.TextSize = 14
restore.Font = Enum.Font.GothamBold
restore.Parent = frame

local restoreCorner = Instance.new("UICorner")
restoreCorner.CornerRadius = UDim.new(0, 8)
restoreCorner.Parent = restore

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -28, 0, 34)
status.Position = UDim2.fromOffset(14, 142)
status.BackgroundTransparency = 1
status.Text = "Overlay client • giữ animation Blox Fruits"
status.TextColor3 = Color3.fromRGB(185,190,205)
status.TextSize = 12
status.TextWrapped = true
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = frame

local armSwitch = Instance.new("TextButton")
armSwitch.Size = UDim2.new(1, -28, 0, 28)
armSwitch.Position = UDim2.fromOffset(14, 177)
armSwitch.BackgroundColor3 = Color3.fromRGB(47, 51, 67)
armSwitch.TextColor3 = Color3.fromRGB(235, 238, 245)
armSwitch.TextSize = 13
armSwitch.Font = Enum.Font.GothamBold
armSwitch.BorderSizePixel = 0
armSwitch.Parent = frame
local armCorner = Instance.new("UICorner")
armCorner.CornerRadius = UDim.new(0, 7)
armCorner.Parent = armSwitch
local function refreshArmSwitch()
    armSwitch.Text = State.HideExtraArms and "TAY PHU / PHU KIEN TAY: AN [ON]"
        or "TAY PHU / PHU KIEN TAY: HIEN [OFF]"
end
armSwitch.Activated:Connect(function()
    State.HideExtraArms = not State.HideExtraArms
    refreshArmSwitch()
end)
refreshArmSwitch()

local rescueButton = Instance.new("TextButton")
rescueButton.Size = UDim2.new(1, -28, 0, 30)
rescueButton.Position = UDim2.fromOffset(14, 209)
rescueButton.BackgroundColor3 = Color3.fromRGB(163, 66, 48)
rescueButton.TextColor3 = Color3.fromRGB(255, 255, 255)
rescueButton.TextSize = 13
rescueButton.Font = Enum.Font.GothamBold
rescueButton.Text = "FIX DI CHUYEN (DUNG KHI BI KET)"
rescueButton.BorderSizePixel = 0
rescueButton.Parent = frame
local rescueCorner = Instance.new("UICorner")
rescueCorner.CornerRadius = UDim.new(0, 7)
rescueCorner.Parent = rescueButton
rescueButton.Activated:Connect(function()
    rescueMovement(status)
end)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -28, 0, 24)
subtitle.Position = UDim2.fromOffset(14, 245)
subtitle.BackgroundTransparency = 1
subtitle.Text = "PLAYERS TRONG SERVER"
subtitle.TextColor3 = Color3.fromRGB(220,220,230)
subtitle.TextSize = 13
subtitle.Font = Enum.Font.GothamBold
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = frame

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -28, 1, -288)
list.Position = UDim2.fromOffset(14, 273)
list.BackgroundColor3 = Color3.fromRGB(27, 28, 34)
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.CanvasSize = UDim2.new(0,0,0,0)
list.Parent = frame

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 8)
listCorner.Parent = list

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 8)
padding.PaddingBottom = UDim.new(0, 8)
padding.PaddingLeft = UDim.new(0, 8)
padding.PaddingRight = UDim.new(0, 8)
padding.Parent = list

local function rebuildPlayers()
    for _, c in ipairs(list:GetChildren()) do
        if c:IsA("TextButton") then
            c:Destroy()
        end
    end

    local order = 0

    for _, p in ipairs(Players:GetPlayers()) do
        order = order + 1

        local button = Instance.new("TextButton")
        button.Name = tostring(p.UserId)
        button.LayoutOrder = order
        button.Size = UDim2.new(1, -4, 0, 40)
        button.BackgroundColor3 = Color3.fromRGB(43,44,53)
        button.BorderSizePixel = 0
        button.Text =
            p.DisplayName
            .. "  (@"
            .. p.Name
            .. ")"
        button.TextColor3 = Color3.new(1,1,1)
        button.TextSize = 14
        button.Font = Enum.Font.Gotham
        button.TextXAlignment = Enum.TextXAlignment.Left
        button.Parent = list

        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0,7)
        buttonCorner.Parent = button

        local buttonPadding = Instance.new("UIPadding")
        buttonPadding.PaddingLeft = UDim.new(0,12)
        buttonPadding.Parent = button

        button.Activated:Connect(function()
            input.Text = p.Name
            applyUserId(p.UserId, status)
        end)
    end

    task.defer(function()
        list.CanvasSize = UDim2.new(
            0,0,
            0,layout.AbsoluteContentSize.Y + 16
        )
    end)
end

apply.Activated:Connect(function()
    resolveUsername(input.Text, status)
end)

input.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        resolveUsername(input.Text, status)
    end
end)

restore.Activated:Connect(function()
    restoreMe(status)
end)

local function setAvatarVisible(visible)
    frame.Visible = not not visible
    if frame.Visible and mergedBridge.setGiftVisible then
        mergedBridge.setGiftVisible(false)
    end
end
mergedBridge.setAvatarVisible = setAvatarVisible
mergedBridge.hideAvatar = function() frame.Visible = false end

toggle.Activated:Connect(function()
    setAvatarVisible(not frame.Visible)
end)

close.Activated:Connect(function()
    setAvatarVisible(false)
end)

table.insert(State.ExtraConnections, Players.PlayerAdded:Connect(rebuildPlayers))
table.insert(State.ExtraConnections, Players.PlayerRemoving:Connect(rebuildPlayers))

-- Drag window.
local dragging = false
local dragStart = nil
local startPos = nil

title.InputBegan:Connect(function(inputObj)
    if inputObj.UserInputType == Enum.UserInputType.MouseButton1
        or inputObj.UserInputType == Enum.UserInputType.Touch
    then
        dragging = true
        dragStart = inputObj.Position
        startPos = frame.Position
    end
end)

title.InputEnded:Connect(function(inputObj)
    if inputObj.UserInputType == Enum.UserInputType.MouseButton1
        or inputObj.UserInputType == Enum.UserInputType.Touch
    then
        dragging = false
    end
end)

table.insert(State.ExtraConnections, UserInputService.InputChanged:Connect(function(inputObj)
    if not dragging or not dragStart or not startPos then
        return
    end

    if inputObj.UserInputType == Enum.UserInputType.MouseMovement
        or inputObj.UserInputType == Enum.UserInputType.Touch
    then
        local delta = inputObj.Position - dragStart

        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end))

rebuildPlayers()

table.insert(State.ExtraConnections, UserInputService.InputBegan:Connect(function(inputObj, processed)
    if processed or UserInputService:GetFocusedTextBox() then return end
    if inputObj.KeyCode == Enum.KeyCode.K then
        setAvatarVisible(not frame.Visible)
    end
end))

print("[BF FAKE AVATAR V13] skill skin lock + collision shield (K = menu)")


end -- startAvatarModule

local avatarOK, avatarErr = pcall(startAvatarModule)
if not avatarOK then
    warn("[Combined] Fake Avatar startup failed: " .. tostring(avatarErr))
end
mergedBridge.giftOK = giftOK
mergedBridge.avatarOK = avatarOK
print("[Combined V14] 2026 NEW GIFTS + BF Fake Avatar V13 | Gift=" .. tostring(giftOK) .. ", Avatar=" .. tostring(avatarOK))

-- END ORIGINAL V14 GIFT + AVATAR
end -- __runPayload
local function __begin(key,gui)
    local valid,msg=__check(key)
    if not valid then return false,msg end
    if type(writefile)=="function" then pcall(writefile,__licenseFile,key) end
    if gui and gui.Parent then gui:Destroy() end
    task.spawn(function()
        local ok,err=pcall(__runPayload)
        if not ok then warn("[DKHANG GIFT V14] "..tostring(err)) end
    end)
    return true,"OK"
end
local __saved
if type(readfile)=="function" and type(isfile)=="function" then
    local ok,result=pcall(function() if isfile(__licenseFile) then return readfile(__licenseFile) end end)
    if ok and type(result)=="string" then __saved=result end
end
if __saved and __check(__saved) then
    __begin(__saved)
    return
end
local __prev=__pg:FindFirstChild("DKHANG_GIFT_V14_LICENSE_GUI")
if __prev then __prev:Destroy() end
local function __new(kind,parent,props)
    local obj=Instance.new(kind)
    for k,v in pairs(props) do obj[k]=v end
    obj.Parent=parent
    return obj
end
local gui=__new("ScreenGui",__pg,{Name="DKHANG_GIFT_V14_LICENSE_GUI",ResetOnSpawn=false,DisplayOrder=9999,IgnoreGuiInset=true})
local box=__new("Frame",gui,{Size=UDim2.fromOffset(405,245),Position=UDim2.new(.5,-202,.5,-122),BackgroundColor3=Color3.fromRGB(22,24,31),BorderSizePixel=0})
__new("UICorner",box,{CornerRadius=UDim.new(0,12)})
__new("UIStroke",box,{Color=Color3.fromRGB(83,87,106),Thickness=1.4})
local header=__new("TextLabel",box,{Position=UDim2.fromOffset(16,12),Size=UDim2.new(1,-32,0,29),Text="DKHANG | GIFT + AVATAR V14",TextSize=17,Font=Enum.Font.GothamBold,BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=Color3.new(1,1,1)})
__new("TextLabel",box,{Position=UDim2.fromOffset(16,44),Size=UDim2.new(1,-32,0,19),Text="1 KEY / 1 DEVICE",TextSize=12,Font=Enum.Font.Gotham,BackgroundTransparency=1,TextColor3=Color3.fromRGB(168,185,255)})
local input=__new("TextBox",box,{Position=UDim2.fromOffset(16,76),Size=UDim2.new(1,-32,0,39),Text=__saved or "",PlaceholderText="DKG-XXXX-XXXX-XXXX-XXXX",ClearTextOnFocus=false,Font=Enum.Font.Code,TextSize=15,BackgroundColor3=Color3.fromRGB(40,43,52),TextColor3=Color3.new(1,1,1)})
__new("UICorner",input,{CornerRadius=UDim.new(0,6)})
local codeBtn=__new("TextButton",box,{Position=UDim2.fromOffset(16,121),Size=UDim2.new(1,-32,0,30),Text="Mã máy ("..__method.."): "..tostring(__code or "Unavailable"),BackgroundTransparency=1,Font=Enum.Font.Code,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=Color3.fromRGB(198,198,207),TextSize=12})
codeBtn.MouseButton1Click:Connect(function()if __code and type(setclipboard)=="function" then pcall(setclipboard,__code) end end)
local status=__new("TextLabel",box,{Position=UDim2.fromOffset(16,153),Size=UDim2.new(1,-32,0,30),Text="Nhấn mã máy để sao chép. Chỉ máy đã duyệt mới chạy.",TextWrapped=true,TextSize=12,Font=Enum.Font.Gotham,BackgroundTransparency=1,TextColor3=Color3.fromRGB(181,182,191)})
local activate=__new("TextButton",box,{Position=UDim2.fromOffset(16,195),Size=UDim2.new(1,-32,0,36),Text="KÍCH HOẠT",TextSize=15,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(77,109,210)})
__new("UICorner",activate,{CornerRadius=UDim.new(0,7)})
activate.MouseButton1Click:Connect(function()
    local ok,msg=__begin(input.Text,gui)
    if not ok then status.Text=msg;status.TextColor3=Color3.fromRGB(255,131,120) end
end)
local dragging,dragStart,startPos=false,nil,nil
header.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true;dragStart=i.Position;startPos=box.Position end
end)
header.InputEnded:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end
end)
local moving
moving=__UIS.InputChanged:Connect(function(i)
    if not gui.Parent then if moving then moving:Disconnect() end;return end
    if dragging and dragStart and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=i.Position-dragStart
        box.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
    end
end)
