-- ============================================================
--  DongHub Modul: Blox Fruits -- by Tiiezhu
--  PlaceId 2753915549 (Sea 1) / 4442272183 (Sea 2) /
--  7449423635 (Sea 3)
-- ============================================================
--  Dimuat Hub Loader SETELAH inti donghub.lua. Chunk terpisah:
--  tidak bisa mengakses tabel H/S inti, jadi panel kecil sendiri
--  di kanan layar (inti tetap di tengah, tidak tertutup).
--
--  JUJUR / BEST-EFFORT: internal game ini (nama RemoteEvent,
--  nama objek, struktur GUI) TIDAK diketahui dari luar. Modul
--  ini menebak dari nama objek / prompt / tool yang terlihat di
--  client (fruit/buah, island, quest/misi, dst), semua pcall.
--  Bagian yang tidak ketemu akan bilang TIDAK KETEMU di status
--  panel -- laporkan teks status itu ke Mommy supaya kata
--  kuncinya bisa disesuaikan dari nama objek aslinya.
--  Uang / buah / level itu server-side, TIDAK bisa dibuat dari
--  client. Jangan anggap fitur di sini pasti bekerja sebelum
--  dites langsung di dalam game.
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
    esp = false, espRunning = false, espMarks = {},
    autoFarm = false, farmRadius = 200, farmDelay = 0.5,
    farmRunning = false, farmTarget = nil,
    autoQuest = false, questRunning = false,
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
    fruit = { "fruit", "buah" },
    quest = { "quest", "misi" },
    place = { "island", "jungle", "desert", "snow", "marine", "pirate",
        "town", "castle", "mansion", "cafe", "spawn", "dock", "port" },
}
local SEA = {
    [2753915549] = "Sea 1",
    [4442272183] = "Sea 2",
    [7449423635] = "Sea 3",
}
local F = {}

-- ---------- helper dasar ----------
function F.notify(text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "DongHub Blox Fruits",
            Text = text,
            Duration = 5,
        })
    end)
end

function F.setStatus(text)
    if S.ui.status then
        S.ui.status.Text = text
    end
    print("[DongHub BF] " .. text)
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

-- ---------- 1. ESP Buah ----------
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
        if ok and isObj and F.nameMatch(d.Name, KW.fruit)
            and not (char and d:IsDescendantOf(char)) then
            -- Lewati bagian dalam Model buah yang sudah ditandai:
            -- hanya tandai yang paling luar supaya tidak dobel.
            local parentModel = d.Parent
            local nested = parentModel and parentModel:IsA("Model")
                and F.nameMatch(parentModel.Name, KW.fruit)
            if not nested then
                local pos = F.partPos(d)
                if pos then
                    local gui = Instance.new("BillboardGui")
                    gui.Name = "DongHubBF_ESP"
                    gui.Size = UDim2.new(0, 160, 0, 36)
                    gui.StudsOffset = Vector3.new(0, 3, 0)
                    gui.AlwaysOnTop = true
                    local lab = Instance.new("TextLabel")
                    lab.Size = UDim2.new(1, 0, 1, 0)
                    lab.BackgroundTransparency = 1
                    lab.Font = Enum.Font.SourceSansBold
                    lab.TextSize = 14
                    lab.TextColor3 = C.JADE
                    lab.TextStrokeTransparency = 0.4
                    lab.Text = d.Name
                    lab.Parent = gui
                    local parentOk = pcall(function() gui.Parent = d end)
                    if parentOk then
                        count = count + 1
                        table.insert(S.espMarks,
                            { gui = gui, lab = lab, inst = d, name = d.Name })
                    else
                        gui:Destroy()
                    end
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
                    F.setStatus("ESP Buah: tidak ada buah ketemu "
                        .. "(cari nama fruit/buah; mungkin belum spawn).")
                else
                    F.setStatus("ESP Buah: " .. n .. " buah ditandai.")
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

-- ---------- 2. Teleport ke Buah Terdekat ----------
function F.teleportFruit()
    S.descCache = nil
    local obj, pos, dist = F.nearestNamed(KW.fruit)
    if not obj then
        F.setStatus("Teleport Buah: buah TIDAK KETEMU "
            .. "(tidak ada objek fruit/buah; mungkin belum spawn).")
        return
    end
    if F.teleportTo(pos) then
        F.setStatus("Teleport ke " .. obj.Name .. " ("
            .. math.floor(dist) .. " stud). Ambil manual ya.")
    else
        F.setStatus("Teleport Buah gagal: karakter belum siap.")
    end
end

-- ---------- 3. Auto Farm NPC / Mob ----------
-- NPC = Model ber-Humanoid hidup, bukan karakter pemain mana pun.
function F.findMob()
    local hrp = F.getHRP()
    if not hrp then return nil, nil, nil end
    local char = F.getChar()
    local playerChars = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then playerChars[p.Character] = true end
    end
    local best, bestPos, bestDist = nil, nil, S.farmRadius
    for _, d in ipairs(F.descendants()) do
        local ok, isModel = pcall(function() return d:IsA("Model") end)
        if ok and isModel and d ~= char and not playerChars[d] then
            local hum = d:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local root = d:FindFirstChild("HumanoidRootPart")
                    or d.PrimaryPart
                local pos = root and root.Position or F.partPos(d)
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

-- Tool terpasang; bila tidak ada, pasang tool pertama dari backpack.
function F.equippedTool()
    local char = F.getChar()
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") then return t end
        end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    local hum = F.getHum()
    if bp and hum then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") then
                pcall(function() hum:EquipTool(t) end)
                return t
            end
        end
    end
    return nil
end

function F.farmLoop()
    if S.farmRunning then return end
    S.farmRunning = true
    task.spawn(function()
        while S.alive and S.autoFarm do
            local mob, pos, dist = F.findMob()
            if not mob then
                if S.farmTarget then
                    S.farmTarget = nil
                    F.setStatus("Auto Farm: target hilang/mati, cari lagi...")
                else
                    F.setStatus("Auto Farm: NPC TIDAK KETEMU dalam radius "
                        .. S.farmRadius .. ". Naikkan radius / pindah pulau.")
                end
                task.wait(1)
            else
                local hrp = F.getHRP()
                if hrp then
                    -- Melayang di atas target, hadap ke target, supaya
                    -- tidak masuk badan NPC.
                    pcall(function()
                        local above = pos + Vector3.new(0, 7, 0)
                        hrp.CFrame = CFrame.lookAt(above, pos)
                        hrp.AssemblyLinearVelocity = Vector3.zero
                    end)
                end
                local tool = F.equippedTool()
                if tool then
                    pcall(function() tool:Activate() end)
                end
                if S.farmTarget ~= mob then
                    S.farmTarget = mob
                    F.setStatus("Auto Farm: serang " .. mob.Name .. " ("
                        .. math.floor(dist) .. " stud)"
                        .. (tool and (", tool " .. tool.Name) or ", TANPA tool")
                        .. ".")
                end
                task.wait(S.farmDelay)
            end
        end
        S.farmTarget = nil
        S.farmRunning = false
    end)
end

-- ---------- 4. Auto Quest Prompt ----------
function F.questOnce()
    S.descCache = nil
    local prompt, dist = F.nearestPrompt(25, KW.quest)
    if not prompt then
        F.setStatus("Quest: prompt quest/misi TIDAK KETEMU dalam 25 stud. "
            .. "Dekati NPC quest dulu.")
        return false
    end
    if F.firePrompt(prompt) then
        F.setStatus("Quest: prompt dipicu (" .. math.floor(dist)
            .. " stud). Kalau GUI quest terbuka, selesaikan manual.")
        return true
    end
    F.setStatus("Quest: prompt ketemu tapi fireproximityprompt "
        .. "tidak tersedia di executor. Tekan prompt manual.")
    return false
end

function F.questLoop()
    if S.questRunning then return end
    S.questRunning = true
    task.spawn(function()
        while S.alive and S.autoQuest do
            F.questOnce()
            task.wait(3)
        end
        S.questRunning = false
    end)
end

-- ---------- 5. Teleport Lokasi (hasil pindai nyata) ----------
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
    gui.Name = "DongHubBloxFruits"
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
    title.Text = "Blox Fruits"
    title.Parent = header

    local floatBtn = Instance.new("TextButton")
    floatBtn.Size = UDim2.new(0, 48, 0, 48)
    floatBtn.Position = UDim2.new(1, -60, 1, -110)
    floatBtn.BackgroundColor3 = C.CRIMSON
    floatBtn.BorderSizePixel = 0
    floatBtn.Font = Enum.Font.SourceSansBold
    floatBtn.TextSize = 16
    floatBtn.TextColor3 = C.GOLD
    floatBtn.Text = "BF"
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
        S.esp, S.autoFarm, S.autoQuest = false, false, false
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
F.makeLabel(content, "-- Buah --", C.GOLD)
F.makeToggle(content, "ESP Buah",
    function() return S.esp end,
    function(v)
        S.esp = v
        if v then
            S.descCache = nil
            F.espLoop()
        else
            F.espClear()
            F.setStatus("ESP Buah OFF.")
        end
    end)
F.makeButton(content, "Teleport ke Buah Terdekat", function()
    task.spawn(F.teleportFruit)
end)

F.makeLabel(content, "-- Farm & Quest --", C.GOLD)
F.makeToggle(content, "Auto Farm NPC / Mob",
    function() return S.autoFarm end,
    function(v)
        S.autoFarm = v
        if v then F.farmLoop() else F.setStatus("Auto Farm OFF.") end
    end)
F.makeSlider(content, "Radius Farm (stud)", 20, 500,
    function() return S.farmRadius end,
    function(v) S.farmRadius = math.floor(v) end, "%d")
F.makeSlider(content, "Jeda Serang (dtk)", 0.2, 2,
    function() return S.farmDelay end,
    function(v) S.farmDelay = v end, "%.1f")
F.makeButton(content, "Picu Prompt Quest Terdekat", function()
    task.spawn(F.questOnce)
end)
F.makeToggle(content, "Auto Quest Prompt (tiap 3 dtk)",
    function() return S.autoQuest end,
    function(v)
        S.autoQuest = v
        if v then F.questLoop() else F.setStatus("Auto Quest OFF.") end
    end)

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
            "Pindai: lokasi TIDAK KETEMU (cari nama island/jungle/"
            .. "desert/snow/marine/pirate/town/castle/spawn).", C.MUTED)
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
            S.ui.info.Text = (SEA[game.PlaceId] or "PlaceId " .. game.PlaceId)
                .. " | Pemain " .. #Players:GetPlayers()
                .. " | Ping " .. ping .. "ms | FPS " .. fps
        end
        task.wait(1)
    end
end)

F.notify("Modul Blox Fruits aktif (best-effort). Panel di kanan layar.")
print("[DongHub BF] Modul Blox Fruits aktif, PlaceId " .. game.PlaceId)
