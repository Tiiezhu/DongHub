-- ============================================================
--  DongHub Modul: Blade Ball -- by Tiiezhu
--  PlaceId 13772394625
-- ============================================================
--  Dimuat Hub Loader SETELAH inti donghub.lua. Chunk terpisah:
--  tidak bisa mengakses tabel H/S inti, jadi panel kecil sendiri
--  di kanan layar (inti tetap di tengah, tidak tertutup).
--
--  JUJUR / BEST-EFFORT: internal game ini (nama RemoteEvent,
--  nama objek, struktur GUI) TIDAK diketahui dari luar. Modul
--  ini menebak dari nama objek / tool yang terlihat di client
--  (ball/bola, sword/blade/katana/parry), semua pcall. Auto
--  Parry membaca posisi + kecepatan bola di client lalu
--  mengaktivasi tool pedang; timing-nya tergantung ping dan
--  bisa meleset, apalagi bola cepat. Bagian yang tidak ketemu
--  akan bilang TIDAK KETEMU di status panel -- laporkan teks
--  status itu ke Mommy supaya kata kuncinya bisa disesuaikan
--  dari nama objek aslinya.
--
--  Whitelist sama dengan inti: aysaradiluamrabka + tiiezhu.
--  Tanpa anti-deteksi/anti-kick. Pakai akun cadangan + server
--  privat bila bisa; auto parry bisa terdeteksi anti-cheat.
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
    autoParry = false, parryDist = 25, parryCooldown = 0.4,
    parryRunning = false, lastParryAt = 0, parryCount = 0,
    esp = false, espRunning = false, espGui = nil, espLab = nil,
    warn = false, warnRadius = 60, warnRunning = false, warned = false,
    autoEquip = false, equipRunning = false,
    ball = nil, ballCheckedAt = 0,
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
    DANGER = Color3.fromRGB(255, 70, 60),
}
-- Kata kunci tebakan nama objek (best-effort, lihat header).
local KW = {
    ball = { "ball", "bola" },
    sword = { "sword", "blade", "katana", "parry" },
}
local F = {}

-- ---------- helper dasar ----------
function F.notify(text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "DongHub Blade Ball",
            Text = text,
            Duration = 5,
        })
    end)
end

function F.setStatus(text)
    if S.ui.status then
        S.ui.status.Text = text
    end
    print("[DongHub BB] " .. text)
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

-- ---------- bola ----------
-- Bola = BasePart bernama ball/bola terdekat, bukan bagian karakter,
-- ukuran wajar. Referensi disimpan dan divalidasi tiap pemakaian;
-- pindai ulang maks tiap 1 dtk bila referensi hilang.
function F.findBall()
    if S.ball and S.ball.Parent then
        return S.ball
    end
    local now = os.clock()
    if (now - S.ballCheckedAt) < 1 then
        return nil
    end
    S.ballCheckedAt = now
    S.descCache = nil
    local hrp = F.getHRP()
    local char = F.getChar()
    local best, bestDist = nil, 100000
    for _, d in ipairs(F.descendants()) do
        local ok, isPart = pcall(function() return d:IsA("BasePart") end)
        if ok and isPart and F.nameMatch(d.Name, KW.ball)
            and not (char and d:IsDescendantOf(char))
            and math.max(d.Size.X, d.Size.Y, d.Size.Z) <= 20 then
            local dist = hrp and (d.Position - hrp.Position).Magnitude or 0
            if dist < bestDist then
                best, bestDist = d, dist
            end
        end
    end
    S.ball = best
    return best
end

-- Jarak + kecepatan + apakah bola bergerak menuju pemain.
function F.ballInfo(ball)
    local hrp = F.getHRP()
    if not ball or not hrp then return nil end
    local ok, info = pcall(function()
        local toPlayer = hrp.Position - ball.Position
        local dist = toPlayer.Magnitude
        local vel = ball.AssemblyLinearVelocity
        local speed = vel.Magnitude
        local approaching = false
        if dist > 0.1 and speed > 1 then
            approaching = vel:Dot(toPlayer.Unit) > speed * 0.5
        end
        return { dist = dist, speed = speed, approaching = approaching }
    end)
    if ok then return info end
    return nil
end

-- ---------- pedang ----------
function F.findSword()
    local char = F.getChar()
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and F.nameMatch(t.Name, KW.sword) then
                return t, true
            end
        end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and F.nameMatch(t.Name, KW.sword) then
                return t, false
            end
        end
    end
    return nil, false
end

function F.equipSword()
    local sword, equipped = F.findSword()
    if sword and not equipped then
        local hum = F.getHum()
        if hum then pcall(function() hum:EquipTool(sword) end) end
    end
    return sword
end

-- ---------- 1. Auto Parry ----------
function F.doParry()
    local sword = F.equipSword()
    local acted = false
    if sword then
        acted = pcall(function() sword:Activate() end)
    end
    if type(mouse1click) == "function" then
        pcall(mouse1click)
        acted = true
    end
    return acted, sword
end

function F.parryLoop()
    if S.parryRunning then return end
    S.parryRunning = true
    task.spawn(function()
        local lastStatus = ""
        while S.alive and S.autoParry do
            local ball = F.findBall()
            local info = ball and F.ballInfo(ball)
            local status
            if not ball or not info then
                status = "Auto Parry: bola TIDAK KETEMU "
                    .. "(cari BasePart ball/bola). Menunggu ronde..."
            elseif info.dist < S.parryDist and info.approaching then
                local now = os.clock()
                if (now - S.lastParryAt) >= S.parryCooldown then
                    S.lastParryAt = now
                    local acted, sword = F.doParry()
                    if acted then
                        S.parryCount = S.parryCount + 1
                        status = "PARRY! Bola " .. math.floor(info.dist)
                            .. " stud, kecepatan " .. math.floor(info.speed)
                            .. " (total parry " .. S.parryCount .. ")."
                    else
                        status = "Auto Parry: bola dekat tapi pedang "
                            .. "TIDAK KETEMU (sword/blade/katana/parry) "
                            .. "dan executor tanpa klik simulasi."
                    end
                else
                    status = "Auto Parry: bola dekat, jeda antar parry..."
                end
            else
                status = "Auto Parry: bola " .. math.floor(info.dist)
                    .. " stud, kecepatan " .. math.floor(info.speed)
                    .. (info.approaching and ", MENUJU kamu." or ", menjauh.")
                    .. " Parry terakhir: "
                    .. (S.parryCount > 0 and (S.parryCount .. "x") or "belum")
                    .. "."
            end
            if status ~= lastStatus then
                lastStatus = status
                F.setStatus(status)
            end
            task.wait(0.03)
        end
        S.parryRunning = false
    end)
end

-- ---------- 2. ESP Bola ----------
function F.espClear()
    if S.espGui then
        pcall(function() S.espGui:Destroy() end)
    end
    S.espGui, S.espLab = nil, nil
end

function F.espLoop()
    if S.espRunning then return end
    S.espRunning = true
    task.spawn(function()
        while S.alive and S.esp do
            local ball = F.findBall()
            local info = ball and F.ballInfo(ball)
            if ball and info then
                if not S.espGui or S.espGui.Parent ~= ball then
                    F.espClear()
                    local gui = Instance.new("BillboardGui")
                    gui.Name = "DongHubBB_ESP"
                    gui.Size = UDim2.new(0, 180, 0, 40)
                    gui.StudsOffset = Vector3.new(0, 3, 0)
                    gui.AlwaysOnTop = true
                    local lab = Instance.new("TextLabel")
                    lab.Size = UDim2.new(1, 0, 1, 0)
                    lab.BackgroundTransparency = 1
                    lab.Font = Enum.Font.SourceSansBold
                    lab.TextSize = 15
                    lab.TextStrokeTransparency = 0.4
                    lab.Parent = gui
                    if pcall(function() gui.Parent = ball end) then
                        S.espGui, S.espLab = gui, lab
                    else
                        gui:Destroy()
                    end
                end
                if S.espLab then
                    local danger = info.dist < S.warnRadius
                    S.espLab.TextColor3 = danger and C.DANGER or C.GOLD
                    S.espLab.Text = ball.Name .. " ["
                        .. math.floor(info.dist) .. "m] "
                        .. math.floor(info.speed) .. " stud/dtk"
                        .. (info.approaching and " MENUJU" or "")
                end
            else
                F.espClear()
            end
            task.wait(0.1)
        end
        F.espClear()
        S.espRunning = false
    end)
end

-- ---------- 3. Peringatan Bola Dekat ----------
function F.warnLoop()
    if S.warnRunning then return end
    S.warnRunning = true
    task.spawn(function()
        while S.alive and S.warn do
            local ball = F.findBall()
            local info = ball and F.ballInfo(ball)
            if info and info.dist < S.warnRadius and info.approaching then
                if not S.warned then
                    S.warned = true
                    F.notify("Bola dekat! " .. math.floor(info.dist)
                        .. " stud dan menuju kamu.")
                    F.setStatus("Peringatan: bola " .. math.floor(info.dist)
                        .. " stud menuju kamu, kecepatan "
                        .. math.floor(info.speed) .. ".")
                end
            else
                S.warned = false
            end
            task.wait(0.1)
        end
        S.warned = false
        S.warnRunning = false
    end)
end

-- ---------- 4. Auto Equip Pedang ----------
function F.equipLoop()
    if S.equipRunning then return end
    S.equipRunning = true
    task.spawn(function()
        local lastStatus = ""
        while S.alive and S.autoEquip do
            local sword, equipped = F.findSword()
            local status
            if not sword then
                status = "Auto Equip: pedang TIDAK KETEMU "
                    .. "(cari tool sword/blade/katana/parry)."
            elseif not equipped then
                F.equipSword()
                status = "Auto Equip: " .. sword.Name .. " dipasang."
            else
                status = "Auto Equip: " .. sword.Name .. " sudah terpasang."
            end
            if status ~= lastStatus then
                lastStatus = status
                F.setStatus(status)
            end
            task.wait(0.5)
        end
        S.equipRunning = false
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
    gui.Name = "DongHubBladeBall"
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
    title.Text = "Blade Ball"
    title.Parent = header

    local floatBtn = Instance.new("TextButton")
    floatBtn.Size = UDim2.new(0, 48, 0, 48)
    floatBtn.Position = UDim2.new(1, -60, 1, -110)
    floatBtn.BackgroundColor3 = C.CRIMSON
    floatBtn.BorderSizePixel = 0
    floatBtn.Font = Enum.Font.SourceSansBold
    floatBtn.TextSize = 16
    floatBtn.TextColor3 = C.GOLD
    floatBtn.Text = "BB"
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
        S.autoParry, S.esp, S.warn, S.autoEquip = false, false, false, false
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
F.makeLabel(content, "-- Parry --", C.GOLD)
F.makeToggle(content, "Auto Parry",
    function() return S.autoParry end,
    function(v)
        S.autoParry = v
        if v then F.parryLoop() else F.setStatus("Auto Parry OFF.") end
    end)
F.makeSlider(content, "Jarak Parry (stud)", 8, 80,
    function() return S.parryDist end,
    function(v) S.parryDist = math.floor(v) end, "%d")
F.makeSlider(content, "Jeda Antar Parry (dtk)", 0.1, 1.5,
    function() return S.parryCooldown end,
    function(v) S.parryCooldown = v end, "%.1f")
F.makeToggle(content, "Auto Equip Pedang",
    function() return S.autoEquip end,
    function(v)
        S.autoEquip = v
        if v then F.equipLoop() else F.setStatus("Auto Equip OFF.") end
    end)

F.makeLabel(content, "-- Bola --", C.GOLD)
F.makeToggle(content, "ESP Bola",
    function() return S.esp end,
    function(v)
        S.esp = v
        if v then
            F.espLoop()
        else
            F.espClear()
            F.setStatus("ESP Bola OFF.")
        end
    end)
F.makeToggle(content, "Peringatan Bola Dekat",
    function() return S.warn end,
    function(v)
        S.warn = v
        if v then F.warnLoop() else F.setStatus("Peringatan OFF.") end
    end)
F.makeSlider(content, "Radius Peringatan (stud)", 20, 200,
    function() return S.warnRadius end,
    function(v) S.warnRadius = math.floor(v) end, "%d")
F.makeLabel(content,
    "Catatan: timing parry tergantung ping, bisa meleset. "
    .. "Bila status bilang TIDAK KETEMU, laporkan teksnya.", C.MUTED)

-- ---------- 5. Info hidup ----------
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

F.notify("Modul Blade Ball aktif (best-effort). Panel di kanan layar.")
print("[DongHub BB] Modul Blade Ball aktif, PlaceId " .. game.PlaceId)
