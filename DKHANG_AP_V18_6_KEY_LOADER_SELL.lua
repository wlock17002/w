-- DKHANG Anime Pixel V16.4.97 / KEY CLIENT
-- Khach chi can chay file nay va nhap key. Source game giu tren may chu seller.
-- 1 key/1 device: server binds the FIRST device that uses the key.
-- Update API_URL before distributing to customers.

local API_URL = 'https://REPLACE-WITH-YOUR-WORKER.workers.dev'
local KEY_FILE = 'DKHANG_APL_V16_4_97_KEY.txt'
local RUN_FLAG = '__DKHANG_APL_LICENSE_WINDOW_V16_4_97'

local ENV = _G
if type(getgenv) == 'function' then
    local ok, result = pcall(getgenv)
    if ok and type(result) == 'table' then ENV = result end
end
-- Re-running the loader will reopen the key window (no stale run lock).
ENV[RUN_FLAG] = true

local Players = game:GetService('Players')
local HttpService = game:GetService('HttpService')
local player = Players.LocalPlayer
local playerGui = player:WaitForChild('PlayerGui')

local function getDeviceId()
    -- Hardware identifier, if this executor provides one.
    for _, name in ipairs({'gethwid', 'get_hwid'}) do
        local fn = ENV[name] or _G[name]
        if type(fn) == 'function' then
            local ok, value = pcall(fn)
            if ok and type(value) == 'string' and #value >= 8 then
                return value, 'executor_hwid'
            end
        end
    end
    -- Fallback: Roblox client installation ID. Can change after reinstalling Roblox.
    local ok, value = pcall(function()
        return game:GetService('RbxAnalyticsService'):GetClientId()
    end)
    if ok and type(value) == 'string' and #value >= 8 then
        return value, 'roblox_client_id'
    end
    return nil, 'unavailable'
end

local function getRequest()
    if type(ENV.request) == 'function' then return ENV.request end
    if type(ENV.http_request) == 'function' then return ENV.http_request end
    if type(_G.request) == 'function' then return _G.request end
    if type(_G.http_request) == 'function' then return _G.http_request end
    if type(ENV.syn) == 'table' and type(ENV.syn.request) == 'function' then return ENV.syn.request end
    if type(ENV.http) == 'table' and type(ENV.http.request) == 'function' then return ENV.http.request end
    return nil
end

local existing = playerGui:FindFirstChild('DKHANG_APL_V16_4_97_LICENSE')
if existing then existing:Destroy() end

local gui = Instance.new('ScreenGui')
gui.Name = 'DKHANG_APL_V16_4_97_LICENSE'
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 1000000
gui.Parent = playerGui

local function rounded(parent, size)
    local corner = Instance.new('UICorner')
    corner.CornerRadius = UDim.new(0, size)
    corner.Parent = parent
end
local panel = Instance.new('Frame')
panel.Name = 'LicensePanel'
panel.Size = UDim2.fromOffset(440, 268)
panel.Position = UDim2.new(0.5, -220, 0.5, -134)
panel.BackgroundColor3 = Color3.fromRGB(23, 21, 35)
panel.BorderSizePixel = 0
panel.Parent = gui
rounded(panel, 10)
local stroke = Instance.new('UIStroke')
stroke.Color = Color3.fromRGB(115, 83, 194)
stroke.Thickness = 2
stroke.Parent = panel

local title = Instance.new('TextLabel')
title.Name = 'Title'
title.Text = 'DKHANG | APL V16.4.97 KEY'
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(238, 210, 90)
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -24, 0, 36)
title.Position = UDim2.fromOffset(12, 12)
title.Parent = panel

local note = Instance.new('TextLabel')
note.Name = 'Note'
note.Text = '1 key chi dung cho 1 thiet bi. Can ket noi Internet.'
note.Font = Enum.Font.Gotham
note.TextSize = 13
note.TextColor3 = Color3.fromRGB(182, 180, 202)
note.BackgroundTransparency = 1
note.Size = UDim2.new(1, -28, 0, 36)
note.Position = UDim2.fromOffset(14, 50)
note.TextWrapped = true
note.Parent = panel

local keyBox = Instance.new('TextBox')
keyBox.Name = 'LicenseKey'
keyBox.Size = UDim2.new(1, -38, 0, 45)
keyBox.Position = UDim2.fromOffset(19, 95)
keyBox.Text = ''
keyBox.PlaceholderText = 'DK-XXXXX-XXXXX-XXXXX-XXXXX'
keyBox.TextSize = 16
keyBox.Font = Enum.Font.Code
keyBox.TextColor3 = Color3.fromRGB(242, 242, 248)
keyBox.PlaceholderColor3 = Color3.fromRGB(132, 133, 154)
keyBox.BackgroundColor3 = Color3.fromRGB(43, 40, 62)
keyBox.BorderSizePixel = 0
keyBox.ClearTextOnFocus = false
keyBox.Parent = panel
rounded(keyBox, 7)

local activate = Instance.new('TextButton')
activate.Name = 'Activate'
activate.Text = 'KICH HOAT & CHAY'
activate.Size = UDim2.new(1, -38, 0, 44)
activate.Position = UDim2.fromOffset(19, 151)
activate.Font = Enum.Font.GothamBold
activate.TextSize = 16
activate.TextColor3 = Color3.fromRGB(255, 255, 255)
activate.BackgroundColor3 = Color3.fromRGB(58, 162, 103)
activate.BorderSizePixel = 0
activate.Parent = panel
rounded(activate, 7)

local status = Instance.new('TextLabel')
status.Name = 'Status'
status.Text = 'Nhap key duoc cap khi mua script.'
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.TextWrapped = true
status.TextColor3 = Color3.fromRGB(203, 208, 223)
status.BackgroundTransparency = 1
status.Size = UDim2.new(1, -40, 0, 51)
status.Position = UDim2.fromOffset(20, 204)
status.Parent = panel

local deviceId, deviceSource = getDeviceId()
local requestFn = getRequest()
local busy = false
local errors = {
    INVALID_KEY = 'Key sai dinh dang.',
    INVALID_OR_REVOKED_KEY = 'Key khong hop le hoac da bi khoa.',
    DEVICE_MISMATCH = 'Key nay da lien ket thiet bi khac. Lien he nguoi ban.',
    DEVICE_MISMATCH_OR_INACTIVE = 'Key da dung tren may khac hoac da bi khoa.',
    DEVICE_ID_UNAVAILABLE = 'Khong doc duoc ma thiet bi.',
    KEY_EXPIRED = 'Key da het han.',
    SOURCE_NOT_UPLOADED = 'Nguoi ban chua tai source len may chu.',
    SERVER_NOT_CONFIGURED = 'May chu chua cau hinh.',
    SERVER_ERROR = 'May chu gap loi. Hay thu lai.',
}
local function show(message, good)
    status.Text = message
    status.TextColor3 = good and Color3.fromRGB(105, 224, 140) or Color3.fromRGB(244, 158, 158)
end
local function closePanel()
    ENV[RUN_FLAG] = nil
    if gui.Parent then gui:Destroy() end
end
local close = Instance.new('TextButton')
close.Name = 'Close'
close.Text = 'X'
close.Font = Enum.Font.GothamBold
close.TextSize = 15
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(100,51,65)
close.BorderSizePixel = 0
close.Size = UDim2.fromOffset(28,28)
close.Position = UDim2.new(1,-35,0,8)
close.Parent = panel
rounded(close, 6)
close.MouseButton1Click:Connect(closePanel)

-- Important: show a diagnostic even when the server hasn't been deployed.
if API_URL:find('REPLACE%-WITH', 1) then
    show('CHUA CAI SERVER KEY. Bang nhap hoat dong, nhung khong the kich hoat.', false)
end

local function verifyAndRun()
    if busy then return end
    if API_URL:find('REPLACE%-WITH', 1) then
        show('Nguoi ban chua cai URL may chu vao loader.', false)
        return
    end
    if not requestFn then
        show('Potassium can ho tro request/http_request de xac minh key.', false)
        return
    end
    if not deviceId then
        show('Khong co HWID/ClientId de khoa 1 key theo 1 may.', false)
        return
    end
    if type(loadstring) ~= 'function' then
        show('Executor khong ho tro loadstring.', false)
        return
    end
    local key = tostring(keyBox.Text or ''):upper():gsub('%s+', '')
    if not key:match('^DK%-[%w%-]+$') then
        show('Nhap key co dang DK-XXXXX-XXXXX-XXXXX-XXXXX.', false)
        return
    end
    busy = true
    activate.Active = false
    activate.Text = 'DANG KIEM TRA...'
    show('Dang ket noi may chu...', true)
    task.spawn(function()
        local payload = HttpService:JSONEncode({key = key, device_id = deviceId, device_source = deviceSource})
        local ok, result = pcall(function()
            return requestFn({
                Url = API_URL .. '/api/activate',
                Method = 'POST',
                Headers = {['Content-Type'] = 'application/json'},
                Body = payload,
            })
        end)
        local data
        if ok and type(result) == 'table' then
            local decodedOK, decoded = pcall(function()
                return HttpService:JSONDecode(tostring(result.Body or result.body or ''))
            end)
            if decodedOK and type(decoded) == 'table' then data = decoded end
        end
        if not ok or not data then
            show('Khong nhan duoc phan hoi. Kiem tra Internet va URL may chu.', false)
        elseif data.ok and type(data.script) == 'string' then
            local compiled, compileError = loadstring(data.script)
            if not compiled then
                show('Source loi: ' .. tostring(compileError):sub(1, 80), false)
            else
                if type(writefile) == 'function' then
                    pcall(function() writefile(KEY_FILE, key) end)
                end
                closePanel()
                local started, startupError = pcall(compiled)
                if not started then warn('[DKHANG] Start failed: ' .. tostring(startupError)) end
                return
            end
        else
            show(errors[data.error] or ('Xac minh that bai: ' .. tostring(data.error)), false)
        end
        busy = false
        activate.Active = true
        activate.Text = 'KICH HOAT & CHAY'
    end)
end
activate.MouseButton1Click:Connect(verifyAndRun)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then verifyAndRun() end
end)

if type(readfile) == 'function' and type(isfile) == 'function' then
    local ok, saved = pcall(function()
        if isfile(KEY_FILE) then return readfile(KEY_FILE) end
    end)
    if ok and type(saved) == 'string' and #saved > 0 then
        keyBox.Text = saved
        task.defer(verifyAndRun)
    end
end