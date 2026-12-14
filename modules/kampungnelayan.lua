-- ============================================================
--  DongHub Modul: Kehidupan Kampung Nelayan -- by Tiiezhu
--  PlaceId 129481103505596 (Native Southerner, Simulasi)
-- ============================================================
--  Dimuat Hub Loader SETELAH inti donghub.lua. Chunk terpisah:
--  tidak bisa mengakses tabel H/S inti, jadi panel kecil sendiri
--  di kanan layar (inti tetap di tengah, tidak tertutup).
--
--  JUJUR / BEST-EFFORT: internal game ini (nama RemoteEvent,
--  nama objek, struktur GUI) TIDAK diketahui dari luar. Modul
--  ini menebak dari nama objek / prompt / tool yang terlihat di
--  client (rod/pancing, pasar/market, fish/ikan, dst), semua
--  pcall. Bagian yang tidak ketemu akan bilang TIDAK KETEMU di
--  status panel -- laporkan teks status itu ke Mommy supaya
--  kata kuncinya bisa disesuaikan dari nama objek aslinya.
--  Jangan anggap fitur di sini pasti bekerja sebelum dites
--  langsung di dalam game.
--
--  Whitelist sama dengan inti: aysaradiluamrabka + tiiezhu.
--  Tanpa anti-deteksi/anti-kick. Pakai akun cadangan + server
--  privat bila bisa; teleport/farm bisa terdeteksi anti-cheat.
-- ============================================================

local Players = game:GetService("Players")
local LP = Players.LocalPlayer
while not LP do
    task.wait(0.1)
    LP = Players.LocalPlayer
end

-- ---------- whitelist (sama dengan inti) ----------
local WHITELIST = { ["aysaradiluamrabka"] = true, ["tiiezhu"] = true }
if not WHITELIST[string.lower(LP.Name)] then
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "DongHub",
            Text = "Kamu tidak ada di whitelist DongHub.",
            Duration = 5,
        })
    end)
    return
end

-- ---------- state + warna + kata kunci ----------
local S = {
    alive = true,
    autoFish = false, fishDelay = 1.0, fishRunning = false,
    autoSell = false, sellInterval = 15, sellRunning = false,
    esp = false, espRunning = false, espMarks = {},
    autoHarvest = false, harvestRadius = 60, harvestRunning = false,
    harvested = 0,
    descCache = nil, descCacheAt = 0,
    ui = {},
}
local C = {
    INK = Color3.fromRGB(18, 16, 20),
    PANEL = Color3.fromRGB(26, 22, 30),
    CRIMSON = Color3.fromRGB(160, 30, 40),
    GOLD = Color3.fromRGB(212, 175, 55),
    JADE = Color3.fromRGB(30, 120, 90),
    OFF = Color3.fromRGB(45, 40, 52),
    TEXT = Color3.fromRGB(240, 235, 225),
    MUTED = Color3.fromRGB(170, 162, 150),
}
-- Kata kunci tebakan nama objek (best-effort, lihat header).
local KW = {
    rod = { "rod", "pancing", "fishing" },
    sell = { "pasar", "market", "shop", "jual", "sell", "pedagang", "merchant", "npc" },
    place = { "spawn", "lobby", "pasar", "market", "toko", "shop", "pelabuhan",
        "dock", "perahu", "boat", "rakit", "raft", "kebun", "farm", "garden" },
    esp = { "fish", "ikan", "pasar", "market", "toko", "shop", "spawn" },
    harvest = { "crop", "tanaman", "sayur", "buah", "fruit", "egg", "telur", "coin" },
}
local F = {}

-- ---------- helper dasar ----------
function F.notify(text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "DongHub Kampung Nelayan",
            Text = text,
            Duration = 5,
        })
    end)
end

function F.setStatus(text)
    if S.ui.status then
        S.ui.status.Text = text
    end
    print("[DongHub KN] " .. text)
end

function F.getChar()
    return LP.Character
end

function F.getHRP()
    local char = LP.Character
    if char then
        return char:FindFirstChild("HumanoidRootPart")
    end
    return nil
end

function F.getHum()
    local char = LP.Character
    if char then
        return char:FindFirstChildOfClass("Humanoid")
    end
    return nil
end

function F.nameMatch(name, keywords)
    local ln = string.lower(name)
    for _, kw in ipairs(keywords) do
        if string.find(ln, kw, 1, true) then
            return true
        end
    end
    return false
end

-- Posisi dunia sebuah instance (BasePart / Model), nil bila tidak ada.
function F.partPos(inst)
    local ok, pos = pcall(function()
        if inst:IsA("BasePart") then
            return inst.Position
        elseif inst:IsA("Model") then
            return inst:GetPivot().Position
        end
        return nil
    end)
    if ok then return pos end
    return nil
end

-- Cache keturunan workspace (maks segar 3 dtk) supaya scan berulang
-- tidak memindai seluruh map tiap siklus.
function F.descendants()
    local now = os.clock()
    if S.descCache and (now - S.descCacheAt) < 3 then
        return S.descCache
    end
    local list = {}
    pcall(function() list = workspace:GetDescendants() end)
    S.descCache = list
    S.descCacheAt = now
    return list
end

function F.teleportTo(pos)
    local hrp = F.getHRP()
    if not hrp or not pos then return false end
    local ok = pcall(function()
        hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
    end)
    return ok
end

-- Prompt aktif terdekat dalam radius; opsional saring kata kunci
-- pada nama prompt / ActionText / ObjectText / nama parent.
function F.nearestPrompt(radius, keywords)
    local hrp = F.getHRP()
    if not hrp then return nil, nil end
    local best, bestDist = nil, radius
    for _, d in ipairs(F.descendants()) do
        local ok, isPrompt = pcall(function() return d:IsA("ProximityPrompt") end)
        if ok and isPrompt and d.Enabled then
            local pos = d.Parent and F.partPos(d.Parent)
            if pos then
                local dist = (pos - hrp.Position).Magnitude
                if dist <= bestDist then
                    local match = true
                    if keywords then
                        local hay = d.Name .. " " .. tostring(d.ActionText)
                            .. " " .. tostring(d.ObjectText)
                            .. " " .. (d.Parent and d.Parent.Name or "")
                        match = F.nameMatch(hay, keywords)
                    end
                    if match then
                        best, bestDist = d, dist
                    end
                end
            end
        end
    end
    return best, bestDist
end

function F.firePrompt(prompt)
    if not prompt then return false end
    if type(fireproximityprompt) == "function" then
        return pcall(fireproximityprompt, prompt)
    end
    return false
end

-- Objek bernama cocok terdekat (BasePart/Model), lewati karakter sendiri.
function F.nearestNamed(keywords, maxDist)
    local hrp = F.getHRP()
    if not hrp then return nil, nil, nil end
    local char = F.getChar()
    local best, bestPos, bestDist = nil, nil, maxDist or 100000
    for _, d in ipairs(F.descendants()) do
        local ok, isObj = pcall(function()
            return d:IsA("BasePart") or d:IsA("Model")
        end)
        if ok and isObj and F.nameMatch(d.Name, keywords) then
            if not (char and d:IsDescendantOf(char)) then
                local pos = F.partPos(d)
                if pos then
                    local dist = (pos - hrp.Position).Magnitude
                    if dist < bestDist then
                        best, bestPos, bestDist = d, pos, dist
                    end
                end
            end
        end
    end
    return best, bestPos, bestDist
end

-- ---------- 1. Auto Mancing ----------
function F.findRod()
    local char = F.getChar()
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and F.nameMatch(t.Name, KW.rod) then
                return t, true
            end
        end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and F.nameMatch(t.Name, KW.rod) then
                return t, false
            end
        end
    end
    return nil, false
end

function F.fishLoop()
    if S.fishRunning then return end
    S.fishRunning = true
    task.spawn(function()
        while S.alive and S.autoFish do
            local rod, equipped = F.findRod()
            if not rod then
                F.setStatus("Auto Mancing: tool pancing TIDAK KETEMU "
                    .. "(cari nama rod/pancing/fishing di backpack).")
            else
                if not equipped then
                    local hum = F.getHum()
                    if hum then pcall(function() hum:EquipTool(rod) end) end
                    task.wait(0.3)
                end
                pcall(function() rod:Activate() end)
                -- Prompt tarik/reel bila muncul di dekat pemain.
                local prompt = F.nearestPrompt(15,
                    { "reel", "tarik", "catch", "tangkap", "fish", "ikan" })
                if prompt then
                    F.firePrompt(prompt)
                    F.setStatus("Auto Mancing: " .. rod.Name
                        .. " aktif + prompt tarik dipicu.")
                else
                    F.setStatus("Auto Mancing: " .. rod.Name
                        .. " diaktivasi tiap " .. string.format("%.1f", S.fishDelay)
                        .. " dtk. Dekat air + hadap air ya.")
                end
            end
            task.wait(S.fishDelay)
        end
        S.fishRunning = false
    end)
end

-- ---------- 2. Auto Jual ----------
function F.sellOnce()
    local obj, pos, dist = F.nearestNamed(KW.sell)
    if not obj then
        F.setStatus("Auto Jual: titik jual TIDAK KETEMU "
            .. "(cari nama pasar/market/shop/jual/sell/pedagang/merchant/npc).")
        return false
    end
    F.teleportTo(pos)
    F.setStatus("Auto Jual: ke " .. obj.Name .. " ("
        .. math.floor(dist) .. " stud), cari prompt jual...")
    task.wait(0.6)
    S.descCache = nil -- posisi berubah, paksa scan segar untuk prompt
    local prompt = F.nearestPrompt(20,
        { "jual", "sell", "pasar", "market", "shop", "toko", "dagang", "trade" })
    if not prompt then
        prompt = F.nearestPrompt(20) -- prompt apa pun di dekat titik jual
    end
    if prompt then
        if F.firePrompt(prompt) then
            F.setStatus("Auto Jual: prompt di " .. obj.Name .. " dipicu. "
                .. "Kalau GUI jual terbuka, selesaikan manual dulu ya.")
            return true
        end
        F.setStatus("Auto Jual: prompt ketemu di " .. obj.Name
            .. " tapi fireproximityprompt tidak tersedia di executor.")
        return false
    end
    F.setStatus("Auto Jual: sampai di " .. obj.Name
        .. " tapi tidak ada prompt di dekatnya. Coba interaksi manual.")
    return false
end

function F.sellLoop()
    if S.sellRunning then return end
    S.sellRunning = true
    task.spawn(function()
        while S.alive and S.autoSell do
            F.sellOnce()
            local waited = 0
            while S.alive and S.autoSell and waited < S.sellInterval do
                task.wait(0.5)
                waited = waited + 0.5
            end
        end
        S.sellRunning = false
    end)
end

-- ---------- 3. Teleport Lokasi (hasil pindai nyata) ----------
function F.scanLocations()
    local hrp = F.getHRP()
    local found, seen = {}, {}
    for _, d in ipairs(F.descendants()) do
        local ok, isObj = pcall(function()
            return d:IsA("BasePart") or d:IsA("Model")
        end)
        if ok and isObj and F.nameMatch(d.Name, KW.place) then
            local pos = F.partPos(d)
            if pos then
                local key = string.lower(d.Name) .. "|"
                    .. math.floor(pos.X / 10) .. "," .. math.floor(pos.Z / 10)
                if not seen[key] then
                    seen[key] = true
                    local dist = hrp and (pos - hrp.Position).Magnitude or 0
                    table.insert(found, { name = d.Name, pos = pos, dist = dist })
                end
            end
        end
    end
    table.sort(found, function(a, b) return a.dist < b.dist end)
    while #found > 20 do table.remove(found) end
    return found
end

-- ---------- 4. ESP Ikan & Titik Penting ----------
function F.espClear()
    for _, mark in ipairs(S.espMarks) do
        pcall(function() mark.gui:Destroy() end)
    end
    S.espMarks = {}
end

function F.espRefresh()
    F.espClear()
    local char = F.getChar()
    local count = 0
    for _, d in ipairs(F.descendants()) do
        if count >= 60 then break end
        local ok, isObj = pcall(function()
            return d:IsA("BasePart") or d:IsA("Model")
        end)
        if ok and isObj and F.nameMatch(d.Name, KW.esp)
            and not (char and d:IsDescendantOf(char)) then
            local pos = F.partPos(d)
            if pos then
                local gui = Instance.new("BillboardGui")
                gui.Name = "DongHubKN_ESP"
                gui.Size = UDim2.new(0, 140, 0, 36)
                gui.StudsOffset = Vector3.new(0, 3, 0)
                gui.AlwaysOnTop = true
                local lab = Instance.new("TextLabel")
                lab.Size = UDim2.new(1, 0, 1, 0)
                lab.BackgroundTransparency = 1
                lab.Font = Enum.Font.SourceSansBold
                lab.TextSize = 14
                lab.TextColor3 = F.nameMatch(d.Name, { "fish", "ikan" })
                    and C.JADE or C.GOLD
                lab.TextStrokeTransparency = 0.4
                lab.Text = d.Name
                lab.Parent = gui
                local parentOk = pcall(function() gui.Parent = d end)
                if parentOk then
                    count = count + 1
                    table.insert(S.espMarks, { gui = gui, lab = lab, inst = d, name = d.Name })
                else
                    gui:Destroy()
                end
            end
        end
    end
    return count
end

function F.espLoop()
    if S.espRunning then return end
    S.espRunning = true
    task.spawn(function()
        local sinceRefresh = 99
        while S.alive and S.esp do
            if sinceRefresh >= 5 then
                local n = F.espRefresh()
                if n == 0 then
                    F.setStatus("ESP: tidak ada ikan/titik penting ketemu "
                        .. "(cari nama fish/ikan/pasar/market/toko/shop/spawn).")
                else
                    F.setStatus("ESP: " .. n .. " titik ditandai.")
                end
                sinceRefresh = 0
            end
            local hrp = F.getHRP()
            if hrp then
                for _, mark in ipairs(S.espMarks) do
                    local pos = F.partPos(mark.inst)
                    if pos then
                        mark.lab.Text = mark.name .. " ["
                            .. math.floor((pos - hrp.Position).Magnitude) .. "m]"
                    end
                end
            end
            task.wait(0.5)
            sinceRefresh = sinceRefresh + 0.5
        end
        F.espClear()
        S.espRunning = false
    end)
end

-- ---------- 5. Auto Panen / Kumpul ----------
function F.harvestOnce()
    local hrp = F.getHRP()
    if not hrp then return false end
    local char = F.getChar()
    local best, bestPos, bestDist = nil, nil, S.harvestRadius
    for _, d in ipairs(F.descendants()) do
        local ok, isPart = pcall(function() return d:IsA("BasePart") end)
        if ok and isPart and d.CanTouch
            and not (char and d:IsDescendantOf(char)) then
            local big = math.max(d.Size.X, d.Size.Y, d.Size.Z) > 30
            local inBody = false
            local model = d:FindFirstAncestorOfClass("Model")
            if model and model:FindFirstChildOfClass("Humanoid") then
                inBody = true
            end
            if not big and not inBody then
                local named = F.nameMatch(d.Name, KW.harvest)
                    or (model and F.nameMatch(model.Name, KW.harvest))
                local touch = d:FindFirstChildOfClass("TouchTransmitter") ~= nil
                if named or touch then
                    local dist = (d.Position - hrp.Position).Magnitude
                    if dist < bestDist then
                        best, bestPos, bestDist = d, d.Position, dist
                    end
                end
            end
        end
    end
    if not best then
        F.setStatus("Auto Panen: tidak ada collectible dalam radius "
            .. S.harvestRadius .. " (total terkumpul " .. S.harvested
            .. "). Naikkan radius / pindah ke kebun.")
        return false
    end
    F.teleportTo(bestPos)
    task.wait(0.25)
    if type(firetouchinterest) == "function" then
        local myHrp = F.getHRP()
        if myHrp then
            pcall(firetouchinterest, myHrp, best, 0)
            task.wait(0.05)
            pcall(firetouchinterest, myHrp, best, 1)
        end
    end
    S.harvested = S.harvested + 1
    F.setStatus("Auto Panen: sentuh " .. best.Name
        .. " (total " .. S.harvested .. ").")
    S.descCache = nil
    return true
end

function F.harvestLoop()
    if S.harvestRunning then return end
    S.harvestRunning = true
    task.spawn(function()
        while S.alive and S.autoHarvest do
            local got = F.harvestOnce()
            task.wait(got and 0.4 or 1.5)
        end
        S.harvestRunning = false
    end)
end

-- ---------- UI builder kecil (gaya DongHub) ----------
function F.makeLabel(parent, text, color)
    local lab = Instance.new("TextLabel")
    lab.Size = UDim2.new(1, -8, 0, 30)
    lab.BackgroundTransparency = 1
    lab.Font = Enum.Font.SourceSansBold
    lab.TextSize = 14
    lab.TextColor3 = color or C.TEXT
    lab.TextXAlignment = Enum.TextXAlignment.Left
    lab.TextWrapped = true
    lab.Text = text
    lab.Parent = parent
    return lab
end

function F.makeButton(parent, text, onClick)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 34)
    btn.BackgroundColor3 = C.OFF
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 15
    btn.TextColor3 = C.TEXT
    btn.Text = text
    btn.AutoButtonColor = true
    btn.Parent = parent
    btn.MouseButton1Click:Connect(function()
        pcall(onClick)
    end)
    return btn
end

function F.makeToggle(parent, label, get, set)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 34)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 15
    btn.TextColor3 = C.TEXT
    btn.AutoButtonColor = true
    btn.Parent = parent
    local function refresh()
        local on = get()
        btn.Text = (on and "[ON] " or "[OFF] ") .. label
        btn.BackgroundColor3 = on and C.JADE or C.OFF
    end
    btn.MouseButton1Click:Connect(function()
        set(not get())
        refresh()
    end)
    refresh()
    return btn
end

function F.makeSlider(parent, label, minV, maxV, get, set, fmt)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, -8, 0, 48)
    wrap.BackgroundTransparency = 1
    wrap.Parent = parent
    local lab = Instance.new("TextLabel")
    lab.Size = UDim2.new(1, 0, 0, 20)
    lab.BackgroundTransparency = 1
    lab.Font = Enum.Font.SourceSansBold
    lab.TextSize = 14
    lab.TextColor3 = C.TEXT
    lab.TextXAlignment = Enum.TextXAlignment.Left
    lab.Parent = wrap
    local bar = Instance.new("TextButton")
    bar.Position = UDim2.new(0, 0, 0, 24)
    bar.Size = UDim2.new(1, 0, 0, 18)
    bar.BackgroundColor3 = C.OFF
    bar.BorderSizePixel = 0
    bar.Text = ""
    bar.AutoButtonColor = false
    bar.Parent = wrap
    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = C.GOLD
    fill.BorderSizePixel = 0
    fill.Parent = bar
    local function refresh()
        local v = get()
        lab.Text = label .. ": " .. string.format(fmt, v)
        fill.Size = UDim2.new((v - minV) / (maxV - minV), 0, 1, 0)
    end
    local function setFromX(x)
        local rel = (x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X
        rel = math.clamp(rel, 0, 1)
        set(minV + rel * (maxV - minV))
        refresh()
    end
    local dragging = false
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    bar.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    bar.InputEnded:Connect(function()
        dragging = false
    end)
    refresh()
    return wrap
end

-- ---------- panel modul (kanan layar, 300x360) ----------
local function buildPanel()
    local gui = Instance.new("ScreenGui")
    gui.Name = "DongHubKampungNelayan"
    gui.DisplayOrder = 998
    gui.ResetOnSpawn = false
    local parentOk = false
    if type(gethui) == "function" then
        parentOk = pcall(function() gui.Parent = gethui() end)
    end
    if not parentOk then
        gui.Parent = LP:WaitForChild("PlayerGui")
    end
    S.ui.gui = gui

    local frame = Instance.new("Frame")
    frame.Name = "Panel"
    frame.Size = UDim2.new(0, 300, 0, 360)
    frame.Position = UDim2.new(1, -312, 0.5, -180)
    frame.BackgroundColor3 = C.PANEL
    frame.BorderSizePixel = 0
    frame.Parent = gui
    S.ui.frame = frame

    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 36)
    header.BackgroundColor3 = C.CRIMSON
    header.BorderSizePixel = 0
    header.Parent = frame
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -80, 1, 0)
    title.Position = UDim2.new(0, 10, 0, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 16
    title.TextColor3 = C.GOLD
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Text = "Kampung Nelayan"
    title.Parent = header

    local floatBtn = Instance.new("TextButton")
    floatBtn.Size = UDim2.new(0, 48, 0, 48)
    floatBtn.Position = UDim2.new(1, -60, 1, -110)
    floatBtn.BackgroundColor3 = C.CRIMSON
    floatBtn.BorderSizePixel = 0
    floatBtn.Font = Enum.Font.SourceSansBold
    floatBtn.TextSize = 16
    floatBtn.TextColor3 = C.GOLD
    floatBtn.Text = "KN"
    floatBtn.Visible = false
    floatBtn.Parent = gui
    S.ui.floatBtn = floatBtn
    floatBtn.MouseButton1Click:Connect(function()
        frame.Visible = true
        floatBtn.Visible = false
    end)

    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, 34, 0, 34)
    minBtn.Position = UDim2.new(1, -72, 0, 1)
    minBtn.BackgroundTransparency = 1
    minBtn.Font = Enum.Font.SourceSansBold
    minBtn.TextSize = 18
    minBtn.TextColor3 = C.TEXT
    minBtn.Text = "-"
    minBtn.Parent = header
    minBtn.MouseButton1Click:Connect(function()
        frame.Visible = false
        floatBtn.Visible = true
    end)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 34, 0, 34)
    closeBtn.Position = UDim2.new(1, -36, 0, 1)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Font = Enum.Font.SourceSansBold
    closeBtn.TextSize = 16
    closeBtn.TextColor3 = C.TEXT
    closeBtn.Text = "X"
    closeBtn.Parent = header
    closeBtn.MouseButton1Click:Connect(function()
        S.alive = false
        S.autoFish, S.autoSell, S.esp, S.autoHarvest = false, false, false, false
        F.espClear()
        gui:Destroy()
    end)

    -- geser panel lewat header
    local dragStart, frameStart, dragging = nil, nil, false
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            frameStart = frame.Position
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and S.alive and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(frameStart.X.Scale,
                frameStart.X.Offset + delta.X,
                frameStart.Y.Scale, frameStart.Y.Offset + delta.Y)
        end
    end)
    game:GetService("UserInputService").InputEnded:Connect(function()
        dragging = false
    end)

    -- status di bawah panel
    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, -12, 0, 46)
    status.Position = UDim2.new(0, 6, 1, -50)
    status.BackgroundColor3 = C.INK
    status.BorderSizePixel = 0
    status.Font = Enum.Font.SourceSansBold
    status.TextSize = 13
    status.TextColor3 = C.GOLD
    status.TextWrapped = true
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextYAlignment = Enum.TextYAlignment.Top
    status.Text = "Modul best-effort: nama objek game ditebak. "
        .. "Status di sini jujur bila tidak ketemu."
    status.Parent = frame
    S.ui.status = status

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 1, -92)
    content.Position = UDim2.new(0, 0, 0, 40)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 4
    content.ScrollBarImageColor3 = C.GOLD
    content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.Parent = frame
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.Parent = content
    S.ui.content = content
    return content
end

-- ---------- isi panel ----------
local content = buildPanel()

S.ui.info = F.makeLabel(content, "Info: memuat...", C.MUTED)
F.makeLabel(content, "-- Mancing & Jual --", C.GOLD)
F.makeToggle(content, "Auto Mancing",
    function() return S.autoFish end,
    function(v)
        S.autoFish = v
        if v then F.fishLoop() else F.setStatus("Auto Mancing OFF.") end
    end)
F.makeSlider(content, "Jeda Aktivasi (dtk)", 0.3, 5,
    function() return S.fishDelay end,
    function(v) S.fishDelay = v end, "%.1f")
F.makeButton(content, "Auto Jual Sekarang", function()
    task.spawn(F.sellOnce)
end)
F.makeToggle(content, "Auto Jual Berkala",
    function() return S.autoSell end,
    function(v)
        S.autoSell = v
        if v then F.sellLoop() else F.setStatus("Auto Jual berkala OFF.") end
    end)
F.makeSlider(content, "Interval Jual (dtk)", 5, 120,
    function() return S.sellInterval end,
    function(v) S.sellInterval = math.floor(v) end, "%d")

F.makeLabel(content, "-- Teleport Lokasi --", C.GOLD)
local tpHolder = Instance.new("Frame")
tpHolder.Size = UDim2.new(1, 0, 0, 0)
tpHolder.AutomaticSize = Enum.AutomaticSize.Y
tpHolder.BackgroundTransparency = 1
tpHolder.Parent = content
local tpLayout = Instance.new("UIListLayout")
tpLayout.Padding = UDim.new(0, 6)
tpLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tpLayout.Parent = tpHolder

local function rebuildTeleports()
    for _, child in ipairs(tpHolder:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then
            child:Destroy()
        end
    end
    S.descCache = nil
    local places = F.scanLocations()
    if #places == 0 then
        F.makeLabel(tpHolder,
            "Pindai: lokasi TIDAK KETEMU (cari nama spawn/pasar/toko/"
            .. "pelabuhan/perahu/rakit/kebun).", C.MUTED)
        F.setStatus("Teleport Lokasi: hasil pindai kosong.")
        return
    end
    for _, place in ipairs(places) do
        local label = place.name .. " (" .. math.floor(place.dist) .. " stud)"
        F.makeButton(tpHolder, label, function()
            if F.teleportTo(place.pos) then
                F.setStatus("Teleport ke " .. place.name .. ".")
            else
                F.setStatus("Teleport gagal: karakter belum siap.")
            end
        end)
    end
    F.setStatus("Teleport Lokasi: " .. #places .. " lokasi ketemu.")
end
F.makeButton(content, "Pindai Ulang Lokasi", rebuildTeleports)
task.spawn(rebuildTeleports)

F.makeLabel(content, "-- ESP & Panen --", C.GOLD)
F.makeToggle(content, "ESP Ikan & Titik Penting",
    function() return S.esp end,
    function(v)
        S.esp = v
        if v then
            S.descCache = nil
            F.espLoop()
        else
            F.espClear()
            F.setStatus("ESP OFF.")
        end
    end)
F.makeToggle(content, "Auto Panen / Kumpul",
    function() return S.autoHarvest end,
    function(v)
        S.autoHarvest = v
        if v then F.harvestLoop() else F.setStatus("Auto Panen OFF.") end
    end)
F.makeSlider(content, "Radius Panen (stud)", 20, 300,
    function() return S.harvestRadius end,
    function(v) S.harvestRadius = math.floor(v) end, "%d")
F.makeLabel(content,
    "Catatan: semua fitur menebak nama objek. Bila status bilang "
    .. "TIDAK KETEMU, laporkan teksnya ke Mommy.", C.MUTED)

-- ---------- 6. Info hidup ----------
task.spawn(function()
    while S.alive do
        local ping = "?"
        pcall(function()
            ping = math.floor(game:GetService("Stats").Network
                .ServerStatsItem["Data Ping"]:GetValue())
        end)
        local fps = "?"
        pcall(function()
            fps = math.floor(workspace:GetRealPhysicsFPS())
        end)
        if S.ui.info then
            S.ui.info.Text = "PlaceId " .. game.PlaceId
                .. " | Pemain " .. #Players:GetPlayers()
                .. " | Ping " .. ping .. "ms | FPS " .. fps
        end
        task.wait(1)
    end
end)

F.notify("Modul Kampung Nelayan aktif (best-effort). Panel di kanan layar.")
print("[DongHub KN] Modul Kehidupan Kampung Nelayan aktif, PlaceId " .. game.PlaceId)
