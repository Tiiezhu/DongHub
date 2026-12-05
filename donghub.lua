-- ============================================================
--  DongHub v1.5.2 Private -- by Tiiezhu
--  (dari Donghua Hub)
--  Universal Roblox Script -- Delta (Android) -- Luau
--  UI custom buatan sendiri, TANPA library eksternal
--  (tanpa Rayfield, tanpa loadstring URL, tanpa key system)
-- ============================================================
--  TEMA DONGHUA:
--  Hitam tinta, merah crimson (#C62828 / #E53935),
--  emas imperial (#D4AF37 / #FFD700), hijau giok (#2E7D6B).
--
--  UKURAN PANEL (persis):
--  Main panel 560 x 380 px, tengah layar | Header 42 px
--  Minimize 560 x 42 px | Sidebar 140 x 338 px
--  Konten 420 x 338 px, scrollable | Tombol float 56 x 56 px
--  Tombol konten minimal 34 px | Background image (opsional):
--  560 x 380 px (atau 1120 x 760 untuk 2x tajam)
--
--  DURASI ANIMASI (TweenInfo, semua Quad + Out):
--  Buka/tutup panel 0.35 dtk | Minimize 0.25 dtk
--  Pindah tab 0.20 dtk | Tombol/toggle ditekan 0.15 dtk
--  Splash v1.1 total 3.5 dtk (Video 2): fade logo 0.5 dtk,
--  progress bar 3.0 dtk, lalu panel muncul 0.35 dtk.
--  Mode cepat (toggle Settings): 1.5 dtk (fade 0.5 + bar 1.0).
--  Denyut emas header: loop 2.0 dtk per siklus
--
--  v1.4 PRIVATE (perbaikan audit v1.3, TANPA fitur baru):
--  M1 Panic tidak lagi menghancurkan FOV, M2 6 loop berhenti saat
--  Close, M3 satu fungsi reset untuk SEMUA kunci, M4 preset aktifkan
--  Speed/Jump Hack, M5 scan workspace di-throttle/cache, M6 Profil
--  Config menyimpan semua kunci. R1-R12 ringan juga diperbaiki;
--  kode duplikat/mati dihapus (lihat README seksi v1.4).
--
--  v1.5 PRIVATE (tab baru Audit / Map Guard, TANPA ubah fitur lama):
--  Tab ke-8 "Audit": Scan Script, Deteksi Backdoor, Remote Scanner,
--  Laporan (salin ke clipboard). Alat audit defensif, HANYA untuk
--  map dengan izin developer-nya, hanya Tiiezhu + orang pilihannya.
--  Scan sekali per klik (throttle 2 dtk, cache dipakai bila klik
--  berulang dalam 2 dtk, bukan tiap frame). Source server TIDAK
--  bisa dibaca dari client — ditulis jujur di panel. TIDAK memasang
--  backdoor, TIDAK ada loadstring/HttpGet baru.
--
--  v1.5.1 PRIVATE (proteksi whitelist, TANPA ubah fitur lain):
--  Hanya 2 username boleh jalan: Aysaradiluamrabka, tiiezhu.
--  Cek case-insensitive di baris paling atas, sebelum GUI dibuat;
--  bila bukan keduanya: notifikasi + return, GUI tidak dibuat.
--  Batas jujur: proteksi ringan di client — pemegang file bisa
--  menghapusnya ~1 menit. Bukan proteksi mutlak; proteksi kuat
--  butuh Luraph + hosting privat (lihat README seksi v1.5.1).
--
--  v1.5.2 PRIVATE (rapikan grup, TANPA fitur baru):
--  Reset WalkSpeed/JumpPower pindah ke Movement/Kecepatan,
--  Click Teleport pindah ke Teleport/Pemain, Waktu Dunia
--  pindah ke grup World baru "Lingkungan Dunia", Settings/Info
--  dipecah (Config ke Panel & Config, Deteksi Game ke grup
--  Settings baru "Deteksi Game"), label di Teleport/Pemain +
--  tombol Hapus Riwayat di Teleport/Riwayat, grup Keamanan
--  (Player) yang kosong dihapus, nasihatnya pindah ke Info.
--
--  v1.3 PRIVATE (29 fitur pilihan Tiiezhu, semua premium):
--  Combat: No Recoil/No Spread, Rapid Fire, Auto Reload, Bentuk
--  FOV Aimbot, Filter Kill Aura, Lingkaran Kill Aura, Hitbox
--  Visualizer. Movement: Auto Sprint+Jump, Mode Fly Ganda, Walk
--  on Water+Swim Speed, Speed/Jump Preset, Dash/Blink, Stamina,
--  Anti Ragdoll. Player: Auto Farm Universal. World: Follow
--  dengan Jarak, Zoom Unlock. Settings: Tema Warna, Gelap/Terang,
--  Font, Preset Grafik, Low Poly, Hemat Baterai, Volume, Emote,
--  Kunci Panel, Auto Save Config, Reset Semua Setting.
--  Best-effort ditandai di README; TANPA anti-deteksi/anti-kick/
--  bypass tambahan.
--
--  v1.2 PRIVATE (milik Tiiezhu saja, 1 slot, di atas Premium):
--  Grup per fitur (header grup bisa dilipat, tersimpan di
--  config) + kotak pencarian fitur di atas panel (cari
--  lintas tab, klik hasil = lompat ke tabnya).
--  11 fitur baru: 1 Radar Minimap, 2 ESP Item/Peti/NPC/Boss,
--  3 Bagian Target Aimbot, 4 Crosshair + Hitmarker,
--  5 Profil Config PvP/Santai/Farming, 6 Auto Rejoin (maks 3x),
--  7 Game Detector (Blox Fruits / Blade Ball, best-effort),
--  8 Keybind Custom, 9 Auto Clicker, 10 Notifikasi Musuh
--  Dekat, 11 FPS+Ping di Watermark. PLUS Anti-Deteksi:
--  Stealth Mode, Gerakan Manusiawi, Panic Button, Sembunyikan
--  Watermark. JUJUR: Stealth mengurangi risiko, bukan anti-ban
--  100%. Tidak ada klaim 'undetected' / 'bypass Byfron'.
--
--  BACKGROUND & SPLASH v1.1 (gambar = dekorasi, OPSIONAL):
--  BG_PANEL_ID  = asset ID Decal donghub-bg-560x380.png (Video 1)
--  BG_SPLASH_ID = asset ID Decal donghub-bg2-560x380.png (Video 2)
--  Masih "rbxassetid://0" = belum di-upload -> panel tetap jalan
--  penuh dengan warna Donghua + animasi huruf jatuh di Lua.
--  Cara upload ada di README.md ("Background & Splash v1.1").
--
--  JUJUR DULU -- yang TIDAK ADA di script ini, dan TIDAK BISA
--  dibuat script client mana pun:
--  - Robux, koin, dan item inventaris: disimpan di SERVER
--    (DataStore). Tidak ada script yang bisa mengubahnya.
--  - God mode / damage hack / kebal: dicek server, tidak bisa
--    dipaksa dari client.
--  - Gamepass gratis: itu mengakali pembayaran, tidak dibuat.
--  Yang DongHub lakukan: semua yang MUNGKIN dari client --
--  aim, ESP, movement, teleport, kamera, dan utilitas server.
--
--  ANTI-CHEAT (Byfron): bypass = executor itu sendiri (Delta).
--  Tidak ada bypass permanen. Pakai AKUN CADANGAN, bukan akun
--  utama. Risiko ban selalu ada di game apa pun.
--
--  CARA PAKAI (Delta, Android):
--  1. Pasang Delta dari situs resminya, buka Roblox.
--  2. Masuk ke game apa saja, tunggu loading selesai.
--  3. Buka Delta, tempel seluruh isi file ini, tekan Execute.
--  4. Panel DongHub muncul. Tombol mengambang "DH" di layar
--     untuk buka/tutup panel. Tombol X menutup total + bersih.
--  5. Tes dulu Fly + ESP + Aimbot, lalu laporkan hasil/error.
-- ============================================================

-- ============================================================
--  PROTEKSI WHITELIST (v1.5.1) — PALING ATAS, SEBELUM GUI
--  Hanya 2 username yang boleh menjalankan DongHub:
--  Aysaradiluamrabka, tiiezhu (case-insensitive).
--  Bila bukan keduanya: notifikasi + return, GUI tidak dibuat,
--  tidak ada loop yang jalan. Tambah username baru: tambah satu
--  baris ["nama"] = true di tabel WHITELIST di bawah ini.
--  Batas jujur: proteksi ringan di client — pemegang file bisa
--  menghapus blok ini ~1 menit. Bukan proteksi mutlak.
-- ============================================================
local WHITELIST = {
    ["aysaradiluamrabka"] = true,
    ["tiiezhu"] = true,
}

do
    local _players = game:GetService("Players")
    local _me = _players.LocalPlayer
    if not _me then
        -- LocalPlayer belum siap: tunggu sebentar (maks ~10 dtk)
        local _t = 0
        while not _me and _t < 100 do
            task.wait(0.1)
            _t = _t + 1
            _me = _players.LocalPlayer
        end
    end
    local _name = _me and _me.Name and string.lower(_me.Name) or ""
    if not WHITELIST[_name] then
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "DongHub",
                Text = "Kamu tidak ada di whitelist DongHub.",
                Duration = 5,
            })
        end)
        return
    end
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ---------- tema Donghua ----------
local C = {
    BG = Color3.fromRGB(12, 10, 12),        -- hitam tinta
    PANEL = Color3.fromRGB(22, 18, 20),
    PANEL2 = Color3.fromRGB(32, 26, 28),
    RED = Color3.fromRGB(198, 40, 40),      -- crimson #C62828
    RED2 = Color3.fromRGB(229, 57, 53),     -- #E53935
    GOLD = Color3.fromRGB(212, 175, 55),    -- emas #D4AF37
    GOLD2 = Color3.fromRGB(255, 215, 0),    -- #FFD700
    JADE = Color3.fromRGB(46, 125, 107),    -- giok #2E7D6B
    TEXT = Color3.fromRGB(240, 230, 210),
    MUTED = Color3.fromRGB(170, 160, 150),
    OFF = Color3.fromRGB(48, 40, 42),
    ON = Color3.fromRGB(150, 28, 28),
}

-- ---------- durasi animasi (persis, Quad + Out semua) ----------
local ANIM = {
    PANEL = 0.35,       -- buka / tutup panel
    MINIMIZE = 0.25,    -- minimize / maximize
    TAB = 0.20,         -- pindah tab
    PRESS = 0.15,       -- tombol ditekan / toggle ON-OFF
    INTRO_FADE = 0.5,   -- splash: fade logo
    INTRO_BAR = 3.0,    -- splash: progress bar (total splash 3.5 dtk)
    QUICK_BAR = 1.0,    -- splash cepat: progress bar (total 1.5 dtk)
    GOLD_PULSE = 2.0,   -- denyut emas header, per siklus
}
local function TI(dur)
    return TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end
local function tween(inst, dur, props)
    if not inst then return nil end
    local ok, tw = pcall(function()
        local t = TweenService:Create(inst, TI(dur), props)
        t:Play()
        return t
    end)
    if ok and tw then return tw end
    pcall(function()
        for k, v in pairs(props) do inst[k] = v end
    end)
    return nil
end

-- ---------- background & splash v1.1 (gambar = dekorasi, opsional) ----------
-- GANTI "rbxassetid://0" dengan ID angka Decal dari Roblox setelah
-- upload donghub-bg-560x380.png / donghub-bg2-560x380.png.
-- Selama masih 0, gambar dilewati (pcall) dan DongHub tetap jalan
-- penuh dengan warna Donghua + animasi huruf jatuh di Lua.
local BG_PANEL_ID = "rbxassetid://0" -- Video 1: pendekar tinta + huruf jatuh
local BG_SPLASH_ID = "rbxassetid://0" -- Video 2: pasangan api & es
local function hasBg(id)
    return type(id) == "string" and id ~= "" and id ~= "rbxassetid://0"
end

-- ---------- state ----------
local S = {
    -- Combat
    silentAim = false, aimbot = false, aimSmooth = 0.35,
    fovSize = 120, fovVisible = true, aimPriority = 1, -- 1 crosshair, 2 lowest HP, 3 closest
    hitbox = false, hitboxSize = 5,
    triggerbot = false, killAura = false, auraRange = 15,
    -- ESP
    espBox = false, espSkeleton = false, espName = false,
    espHealth = false, espDistance = false, espTracer = false,
    espChams = false, espArrow = false, espTeamCheck = true,
    -- Movement
    fly = false, flySpeed = 50,
    walkSpeed = 16, jumpPower = 50, speedOn = false, jumpOn = false,
    infJump = false, noclip = false, bhop = false,
    antiVoid = false, antiFall = false, clickTP = false,
    -- Player
    fullbright = false, noFog = false, camFOV = 70,
    antiAFK = false, fpsBoost = false, autoRespawn = false,
    -- World
    freeCam = false, spectate = false, follow = false,
    timeCycle = 14,
    -- Settings
    watermark = true,
    bgAnim = true,     -- animasi background: huruf Cina jatuh (v1.1)
    splashLong = true,  -- splash 3.5 dtk (Video 2); false = cepat 1.5 dtk
    -- v1.2 Private: 11 fitur + anti-deteksi + grup/pencarian
    radar = false, radarRange = 150, radarZoom = 1,
    espItem = false, espChest = false, espNPC = false, espBoss = false,
    aimPart = 1, aimMaxDist = 500,
    crosshair = false, crosshairColor = 1, hitmarker = false,
    autoRejoin = false,
    autoClick = false, autoCPS = 8,
    enemyAlert = false, alertDist = 50,
    watermarkStats = false,
    openKey = 1,
    stealth = false, humanMove = false, hideWatermark = false,
    bladeParry = false,
    -- v1.3: 29 fitur pilihan
    noRecoil = false, rapidFire = false, autoReload = false,
    fovShape = 1, auraFilter = 1, auraCircle = false, hitboxViz = false,
    autoSprint = false, autoJump = false, flyMode = 1,
    walkWater = false, swimSpeed = 50,
    speedPreset = 1, jumpPreset = 1,
    staminaMode = false, antiRagdoll = false,
    autoFarm = false, farmRadius = 30,
    followDist = 10, zoomUnlock = false, zoomMax = 500,
    themeColor = 1, themeMode = 1, fontSize = 2,
    graphicsPreset = 2, lowPoly = false, batteryMode = false,
    volume = 50, emoteId = 1,
    panelLock = false, autoSave = false,
    collapsed = {},
}

-- v1.4 (M3): DEFAULTS = nilai awal SEMUA kunci S (kecuali lipatan grup).
-- Satu-satunya sumber untuk resetAllSettings() — tambah fitur baru =
-- tambah 1 baris di sini + 1 baris di S, reset ikut otomatis.
local DEFAULTS = {
    silentAim = false, aimbot = false, aimSmooth = 0.35,
    fovSize = 120, fovVisible = true, aimPriority = 1,
    hitbox = false, hitboxSize = 5,
    triggerbot = false, killAura = false, auraRange = 15,
    espBox = false, espSkeleton = false, espName = false,
    espHealth = false, espDistance = false, espTracer = false,
    espChams = false, espArrow = false, espTeamCheck = true,
    fly = false, flySpeed = 50,
    walkSpeed = 16, jumpPower = 50, speedOn = false, jumpOn = false,
    infJump = false, noclip = false, bhop = false,
    antiVoid = false, antiFall = false, clickTP = false,
    fullbright = false, noFog = false, camFOV = 70,
    antiAFK = false, fpsBoost = false, autoRespawn = false,
    freeCam = false, spectate = false, follow = false,
    timeCycle = 14,
    watermark = true,
    bgAnim = true, splashLong = true,
    radar = false, radarRange = 150, radarZoom = 1,
    espItem = false, espChest = false, espNPC = false, espBoss = false,
    aimPart = 1, aimMaxDist = 500,
    crosshair = false, crosshairColor = 1, hitmarker = false,
    autoRejoin = false,
    autoClick = false, autoCPS = 8,
    enemyAlert = false, alertDist = 50,
    watermarkStats = false,
    openKey = 1,
    stealth = false, humanMove = false, hideWatermark = false,
    bladeParry = false,
    noRecoil = false, rapidFire = false, autoReload = false,
    fovShape = 1, auraFilter = 1, auraCircle = false, hitboxViz = false,
    autoSprint = false, autoJump = false, flyMode = 1,
    walkWater = false, swimSpeed = 50,
    speedPreset = 1, jumpPreset = 1,
    staminaMode = false, antiRagdoll = false,
    autoFarm = false, farmRadius = 30,
    followDist = 10, zoomUnlock = false, zoomMax = 500,
    themeColor = 1, themeMode = 1, fontSize = 2,
    graphicsPreset = 2, lowPoly = false, batteryMode = false,
    volume = 50, emoteId = 1,
    panelLock = false, autoSave = false,
}

local PRIORITIES = { "Terdekat Crosshair", "HP Terendah", "Jarak Terdekat" }
local AIM_PARTS = { "Kepala", "Dada", "Acak" }
local CROSSHAIR_COLORS = { "Emas", "Merah", "Giok" }
local KEYBINDS = { "RightShift", "LeftAlt", "F" }
local KEYCODES = { Enum.KeyCode.RightShift, Enum.KeyCode.LeftAlt, Enum.KeyCode.F }
local FOV_SHAPES = { "Lingkaran", "Kotak" }
local AURA_FILTERS = { "Semua", "Musuh saja", "Bukan NPC" }
local FLY_MODES = { "CFrame", "Velocity" }
local SPEED_PRESETS = { "Jalan", "Lari", "Super" }
local SPEED_VALUES = { 16, 50, 120 }
local JUMP_PRESETS = { "Normal", "Tinggi", "Super" }
local JUMP_VALUES = { 50, 100, 200 }
local THEME_NAMES = { "Donghua Emas", "Merah Crimson", "Hijau Jade", "Biru Es" }
local THEME_MODES = { "Gelap", "Terang" }
local FONT_SIZES = { "Kecil", "Sedang", "Besar" }
local GRAPHICS_PRESETS = { "Low", "Medium", "High" }
local EMOTE_NAMES = { "Wave", "Dance", "Point", "Laugh", "Cheer" }
local EMOTE_IDS = { 591745936, 591745945, 591745946, 591745957, 591745960 }
local PROFILE_NAMES = { "PvP", "Santai", "Farming" }
local PROFILE_FILE = "DongHub_profiles.json"

-- ---------- forward declarations (diisi di bawah) ----------
local refreshAll = nil
local setStatus = nil
local cleanupAll = nil
local updatePlayerList = nil
local stopBgAnim = nil
local setBgAnimEnabled = nil
local walkToPos = nil
local showHitmarker = nil
local panicMode = nil
local aimNextAt = 0
local scriptAlive = true -- v1.4 (M2): loop berhenti saat Close (tombol X)
local pushHistory = nil -- v1.4 (R11): dipanggil walkToPos saat sampai di tujuan
local applyTheme, applyThemeMode, applyFontSize, applyGraphics, applyVolume, applyLowPoly = nil, nil, nil, nil, nil, nil -- v1.4 (M6): forward decl supaya loadProfile bisa memakainya

-- ---------- helpers ----------
local function getCharacter()
    return LocalPlayer.Character
end

local function getHRP()
    local c = getCharacter()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local c = getCharacter()
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function getMouse()
    local ok, m = pcall(function() return LocalPlayer:GetMouse() end)
    if ok then return m end
    return nil
end

local function isAlive(char)
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

local function isTeammate(plr)
    if not S.espTeamCheck then return false end
    local ok, res = pcall(function()
        return plr.Team ~= nil and LocalPlayer.Team ~= nil and plr.Team == LocalPlayer.Team
    end)
    return ok and res
end

local function tpTo(pos, histName)
    if S.humanMove and walkToPos then
        local hrp0 = getHRP()
        if hrp0 and (Vector3.new(pos.X, hrp0.Position.Y, pos.Z) - hrp0.Position).Magnitude > 12 then
            walkToPos(pos, histName) -- v1.4 (R11): riwayat dicatat saat sampai, bukan saat berangkat
            return false
        end
    end
    local hrp = getHRP()
    if not hrp then return false end
    local ok = pcall(function()
        hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
    end)
    return ok
end

local function groundY(pos)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    local char = getCharacter()
    if char then params.FilterDescendantsInstances = { char } end
    local ray = workspace:Raycast(Vector3.new(pos.X, pos.Y + 200, pos.Z), Vector3.new(0, -400, 0), params)
    if ray then return ray.Position.Y end
    return pos.Y
end

local function clampNum(v, lo, hi)
    if v < lo then return lo end
    if v > hi then return hi end
    return v
end

-- semua koneksi disimpan di sini supaya Close bisa memutus semuanya
local Conns = {}
local function track(conn)
    if conn then table.insert(Conns, conn) end
    return conn
end

local function disconnectAll()
    for _, conn in ipairs(Conns) do
        pcall(function() conn:Disconnect() end)
    end
    Conns = {}
end

-- ---------- config save / load (Delta workspace, gagal = diam) ----------
local CONFIG_FILE = "DongHub_config.json"
local function canWrite()
    return typeof(writefile) == "function" and typeof(readfile) == "function"
end

local function saveConfig()
    if not canWrite() then
        if setStatus then setStatus("Simpan config: executor ini tidak dukung writefile.") end
        return false
    end
    local ok, err = pcall(function()
        writefile(CONFIG_FILE, HttpService:JSONEncode(S))
    end)
    if setStatus then
        setStatus(ok and "Config DongHub tersimpan." or "Gagal simpan config.")
    end
    return ok
end

local function loadConfig()
    if not canWrite() then return false end
    local ok, data = pcall(function() return readfile(CONFIG_FILE) end)
    if not ok or not data or data == "" then return false end
    local ok2, tbl = pcall(function() return HttpService:JSONDecode(data) end)
    if not ok2 or type(tbl) ~= "table" then return false end
    for k, v in pairs(tbl) do
        if S[k] ~= nil and type(v) == type(S[k]) then S[k] = v end
    end
    return true
end

-- v1.3: simpan config otomatis tiap ganti setting (kalau toggle ON)
-- v1.4 (R10): debounce 0,5 dtk — geser slider 20x tidak lagi = 20x writefile
local autoSaveLast = 0
local autoSaveQueued = false
local function maybeAutoSave()
    if not S.autoSave then return end
    local now = tick()
    if now - autoSaveLast < 0.5 then
        if autoSaveQueued then return end
        autoSaveQueued = true
        task.spawn(function()
            task.wait(0.5)
            autoSaveQueued = false
            autoSaveLast = tick()
            pcall(saveConfig)
        end)
        return
    end
    autoSaveLast = now
    pcall(saveConfig)
end

-- nilai asli (untuk restore saat Close)
local origLight = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
}
local origFOV = 70
pcall(function() origFOV = Camera.FieldOfView end)
local origQuality = nil
pcall(function() origQuality = settings().Rendering.QualityLevel end)

-- ============================================================
--  ESP (Drawing + Highlight + BillboardGui)
--  Drawing hanya dipakai kalau executor mendukungnya (Delta: ya).
--  Kalau Drawing tidak ada, ESP jatuh ke Highlight + Billboard.
-- ============================================================
local HasDrawing = false
pcall(function()
    HasDrawing = typeof(Drawing) == "table" and typeof(Drawing.new) == "function"
end)

local function espColorFor(plr)
    if plr == LocalPlayer then return C.GOLD end
    if isTeammate(plr) then return C.JADE end
    return C.RED2
end

-- ---------- FOV circle ----------
local fovCircle = nil
if HasDrawing then
    pcall(function()
        fovCircle = Drawing.new("Circle")
        fovCircle.Thickness = 2
        fovCircle.NumSides = 64
        fovCircle.Filled = false
        fovCircle.Color = C.GOLD
        fovCircle.Transparency = 1
    end)
end

-- ---------- v1.3: FOV kotak, lingkaran aura, hitbox visualizer ----------
local fovSquare = {}
local auraCircleDraw = nil
local vizLines = {}
if HasDrawing then
    pcall(function()
        for i = 1, 4 do
            local l = Drawing.new("Line")
            l.Thickness = 2
            l.Color = C.GOLD
            l.Transparency = 1
            l.Visible = false
            fovSquare[i] = l
        end
        auraCircleDraw = Drawing.new("Circle")
        auraCircleDraw.Thickness = 2
        auraCircleDraw.NumSides = 64
        auraCircleDraw.Filled = false
        auraCircleDraw.Color = C.RED2
        auraCircleDraw.Transparency = 1
        auraCircleDraw.Visible = false
        for i = 1, 4 do
            local l = Drawing.new("Line")
            l.Thickness = 2
            l.Color = C.GOLD2
            l.Transparency = 1
            l.Visible = false
            vizLines[i] = l
        end
    end)
end

local function setSquare(lines, cx, cy, half, visible)
    if not lines or not lines[1] then return end
    local pts = {
        Vector2.new(cx - half, cy - half), Vector2.new(cx + half, cy - half),
        Vector2.new(cx + half, cy + half), Vector2.new(cx - half, cy + half),
    }
    for i = 1, 4 do
        lines[i].From = pts[i]
        lines[i].To = pts[(i % 4) + 1]
        lines[i].Visible = visible
    end
end

local function updateFOVCircle()
    if not fovCircle and HasDrawing then -- v1.4 (M1): buat ulang bila pernah hilang
        pcall(function()
            fovCircle = Drawing.new("Circle")
            fovCircle.Thickness = 2
            fovCircle.NumSides = 64
            fovCircle.Filled = false
            fovCircle.Color = C.GOLD
            fovCircle.Transparency = 1
        end)
    end
    local show = S.fovVisible and (S.aimbot or S.silentAim or S.triggerbot)
    if fovCircle then
        fovCircle.Visible = show and S.fovShape == 1
        if show and S.fovShape == 1 then
            fovCircle.Position = Camera.ViewportSize / 2
            fovCircle.Radius = S.fovSize
        end
    end
    if show and S.fovShape == 2 then
        local c = Camera.ViewportSize / 2
        setSquare(fovSquare, c.X, c.Y, S.fovSize, true)
    else
        setSquare(fovSquare, 0, 0, 0, false)
    end
end

-- v1.3: lingkaran jangkauan kill aura di layar (pusat = posisi kamu)
local function updateAuraCircle()
    if not auraCircleDraw then return end
    auraCircleDraw.Visible = false
    if not (S.auraCircle and S.killAura) then return end
    local hrp = getHRP()
    if not hrp then return end
    local sp, onScreen = Camera:WorldToViewportPoint(hrp.Position)
    if not onScreen or sp.Z <= 0 then return end
    auraCircleDraw.Position = Vector2.new(sp.X, sp.Y)
    auraCircleDraw.Radius = math.max(10, math.min(300, S.auraRange * 6))
    auraCircleDraw.Visible = true
end

-- ---------- ESP per pemain ----------
local espData = {} -- [Player] = {lines={}, highlight=, billboard=, bar=, label=, arrow=}

local function newLine()
    if not HasDrawing then return nil end
    local l = nil
    pcall(function()
        l = Drawing.new("Line")
        l.Thickness = 1.5
        l.Transparency = 1
    end)
    return l
end

local function espCreate(plr)
    if espData[plr] then return espData[plr] end
    local e = { lines = {}, highlight = nil, billboard = nil, bar = nil, label = nil, arrow = nil }
    if HasDrawing then
        -- 4 garis box + 1 tracer + 5 garis skeleton = 10 garis
        for _ = 1, 10 do
            local l = newLine()
            if l then table.insert(e.lines, l) end
        end
        pcall(function()
            e.arrow = Drawing.new("Circle")
            e.arrow.Thickness = 2
            e.arrow.NumSides = 24
            e.arrow.Filled = true
            e.arrow.Radius = 6
            e.arrow.Transparency = 1
            e.arrow.Visible = false
        end)
    end
    espData[plr] = e
    return e
end

local function espDestroy(plr)
    local e = espData[plr]
    if not e then return end
    for _, l in ipairs(e.lines) do
        pcall(function() l:Remove() end)
    end
    if e.arrow then pcall(function() e.arrow:Remove() end) end
    if e.highlight then pcall(function() e.highlight:Destroy() end) end
    if e.billboard then pcall(function() e.billboard:Destroy() end) end
    espData[plr] = nil
end

local function espClearAll()
    for plr, _ in pairs(espData) do espDestroy(plr) end
    espData = {}
end

local function espAnyOn()
    return S.espBox or S.espSkeleton or S.espName or S.espHealth
        or S.espDistance or S.espTracer or S.espChams or S.espArrow
end

local function getPart(char, ...)
    for _, name in ipairs({...}) do
        local p = char:FindFirstChild(name)
        if p and p:IsA("BasePart") then return p end
    end
    return nil
end

-- pasang / lepas Highlight + BillboardGui sesuai toggle
local function espEnsureInstances(plr, char)
    local e = espCreate(plr)
    local color = espColorFor(plr)
    if S.espChams then
        if not e.highlight or not e.highlight.Parent then
            pcall(function()
                local hl = Instance.new("Highlight")
                hl.Name = "DongHubESP"
                hl.Adornee = char
                hl.FillColor = color
                hl.OutlineColor = C.GOLD
                hl.FillTransparency = 0.55
                hl.OutlineTransparency = 0
                hl.Parent = char
                e.highlight = hl
            end)
        elseif e.highlight then
            e.highlight.FillColor = color
        end
    elseif e.highlight then
        pcall(function() e.highlight:Destroy() end)
        e.highlight = nil
    end
    if S.espName or S.espHealth or S.espDistance then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp and (not e.billboard or not e.billboard.Parent) then
            pcall(function()
                local bb = Instance.new("BillboardGui")
                bb.Name = "DongHubESP"
                bb.Adornee = hrp
                bb.Size = UDim2.new(0, 120, 0, 42)
                bb.StudsOffset = Vector3.new(0, 3.4, 0)
                bb.AlwaysOnTop = true
                bb.Parent = char
                local tl = Instance.new("TextLabel")
                tl.Name = "Label"
                tl.Size = UDim2.new(1, 0, 0, 20)
                tl.BackgroundTransparency = 1
                tl.TextColor3 = color
                tl.TextStrokeTransparency = 0.5
                tl.TextScaled = true
                tl.Font = Enum.Font.SourceSansBold
                tl.Parent = bb
                local barBg = Instance.new("Frame")
                barBg.Name = "BarBg"
                barBg.Size = UDim2.new(1, 0, 0, 6)
                barBg.Position = UDim2.new(0, 0, 0, 22)
                barBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                barBg.BorderSizePixel = 0
                barBg.Parent = bb
                local bar = Instance.new("Frame")
                bar.Name = "Bar"
                bar.Size = UDim2.new(1, 0, 1, 0)
                bar.BackgroundColor3 = C.JADE
                bar.BorderSizePixel = 0
                bar.Parent = barBg
                e.billboard = bb
                e.label = tl
                e.bar = bar
            end)
        end
        if e.billboard and e.label then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp2 = char:FindFirstChild("HumanoidRootPart")
            local txt = ""
            if S.espName then txt = plr.DisplayName .. " (@" .. plr.Name .. ")" end
            if S.espDistance and hrp2 and getHRP() then
                local d = math.floor((hrp2.Position - getHRP().Position).Magnitude)
                if txt ~= "" then txt = txt .. "  " end
                txt = txt .. d .. "m"
            end
            e.label.Text = txt
            e.label.TextColor3 = color
            if e.bar and hum then
                local frac = clampNum(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                e.bar.Size = UDim2.new(frac, 0, 1, 0)
                e.bar.Visible = S.espHealth
                if frac > 0.5 then e.bar.BackgroundColor3 = C.JADE
                elseif frac > 0.25 then e.bar.BackgroundColor3 = C.GOLD
                else e.bar.BackgroundColor3 = C.RED2 end
                e.billboard.Enabled = true
            end
        end
    elseif e.billboard then
        pcall(function() e.billboard:Destroy() end)
        e.billboard = nil
        e.label = nil
        e.bar = nil
    end
    return e
end

local function setLines(e, visible)
    for _, l in ipairs(e.lines) do
        pcall(function() l.Visible = visible end)
    end
end

local function hideLine(e, i)
    local l = e.lines[i]
    if l then l.Visible = false end
end

-- update ESP tiap frame (dipanggil dari RenderStepped)
-- v1.2: saat Stealth ON, ESP hanya untuk pemain dalam 150 stud
local function espInStealthRange(char)
    if not S.stealth then return true end
    local myHRP = getHRP()
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not myHRP or not hrp then return true end
    return (hrp.Position - myHRP.Position).Magnitude <= 150
end

local function updateESP()
    if not espAnyOn() then
        for _, e in pairs(espData) do
            setLines(e, false)
            if e.arrow then pcall(function() e.arrow.Visible = false end) end
            if e.highlight then pcall(function() e.highlight:Destroy() end) end
            if e.billboard then pcall(function() e.billboard:Destroy() end) end
            e.highlight = nil
            e.billboard = nil
            e.label = nil
            e.bar = nil
        end
        return
    end
    local myHRP = getHRP()
    local center = Camera.ViewportSize / 2
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local char = plr.Character
            if char and isAlive(char) and (not S.espTeamCheck or not isTeammate(plr)) and espInStealthRange(char) then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local e = espEnsureInstances(plr, char)
                    local color = espColorFor(plr)
                    local sp, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    local dist = myHRP and (hrp.Position - myHRP.Position).Magnitude or 100
                    local scale = clampNum(1200 / math.max(dist, 10), 12, 220)
                    -- Box: garis 1-4
                    if HasDrawing and S.espBox and onScreen and sp.Z > 0 then
                        local w = scale * 0.55
                        local h = scale
                        local x = sp.X
                        local y = sp.Y
                        local pts = {
                            { Vector2.new(x - w, y - h), Vector2.new(x + w, y - h) },
                            { Vector2.new(x + w, y - h), Vector2.new(x + w, y + h) },
                            { Vector2.new(x + w, y + h), Vector2.new(x - w, y + h) },
                            { Vector2.new(x - w, y + h), Vector2.new(x - w, y - h) },
                        }
                        for i = 1, 4 do
                            local l = e.lines[i]
                            if l then
                                l.From = pts[i][1]
                                l.To = pts[i][2]
                                l.Color = color
                                l.Visible = true
                            end
                        end
                    else
                        for i = 1, 4 do hideLine(e, i) end
                    end
                    -- Tracer: garis 5
                    if HasDrawing and S.espTracer and onScreen and sp.Z > 0 then
                        local l = e.lines[5]
                        if l then
                            l.From = Vector2.new(center.X, Camera.ViewportSize.Y)
                            l.To = Vector2.new(sp.X, sp.Y)
                            l.Color = color
                            l.Visible = true
                        end
                    else
                        hideLine(e, 5)
                    end
                    -- Skeleton: garis 6-10
                    if HasDrawing and S.espSkeleton and onScreen and sp.Z > 0 then
                        local head = getPart(char, "Head")
                        local torso = getPart(char, "UpperTorso", "Torso")
                        local lArm = getPart(char, "LeftUpperArm", "Left Arm")
                        local rArm = getPart(char, "RightUpperArm", "Right Arm")
                        local lLeg = getPart(char, "LeftUpperLeg", "Left Leg")
                        local rLeg = getPart(char, "RightUpperLeg", "Right Leg")
                        local function vp(part)
                            if not part then return nil end
                            local v, vis = Camera:WorldToViewportPoint(part.Position)
                            if vis and v.Z > 0 then return Vector2.new(v.X, v.Y) end
                            return nil
                        end
                        local pairs5 = {
                            { vp(head), vp(torso) },
                            { vp(torso), vp(lArm) },
                            { vp(torso), vp(rArm) },
                            { vp(torso), vp(lLeg) },
                            { vp(torso), vp(rLeg) },
                        }
                        for i = 1, 5 do
                            local l = e.lines[5 + i]
                            if l then
                                local a = pairs5[i][1]
                                local b = pairs5[i][2]
                                if a and b then
                                    l.From = a
                                    l.To = b
                                    l.Color = C.GOLD2
                                    l.Visible = true
                                else
                                    l.Visible = false
                                end
                            end
                        end
                    else
                        for i = 6, 10 do hideLine(e, i) end
                    end
                    -- Panah off-screen
                    if HasDrawing and S.espArrow and e.arrow then
                        if not onScreen or sp.Z <= 0 then
                            local dir = Vector2.new(sp.X, sp.Y) - center
                            if dir.Magnitude > 1 then dir = dir.Unit end
                            local edge = center + dir * (math.min(center.X, center.Y) - 30)
                            e.arrow.Position = edge
                            e.arrow.Color = color
                            e.arrow.Visible = true
                        else
                            e.arrow.Visible = false
                        end
                    elseif e.arrow then
                        e.arrow.Visible = false
                    end
                end
            else
                local e = espData[plr]
                if e then
                    setLines(e, false)
                    if e.arrow then pcall(function() e.arrow.Visible = false end) end
                end
            end
        end
    end
end

-- hapus ESP pemain yang keluar game
track(Players.PlayerRemoving:Connect(function(plr)
    espDestroy(plr)
end))

-- ============================================================
--  COMBAT: Aimbot / Silent Aim / Triggerbot / Kill Aura / Hitbox
-- ============================================================
local aimPartPick = "Head" -- v1.4 (R4): satu undian Acak, dipakai getAimTarget + predictedPos
local function getAimTarget()
    local center = Camera.ViewportSize / 2
    local best = nil
    local bestScore = nil
    local myHRP = getHRP()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local char = plr.Character
            if char and isAlive(char) and (not S.espTeamCheck or not isTeammate(plr)) then
                local head = char:FindFirstChild("Head")
                if S.aimPart == 2 then
                    aimPartPick = "Torso"
                    head = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or head
                elseif S.aimPart == 3 then
                    aimPartPick = (math.random() < 0.5) and "Torso" or "Head"
                    if aimPartPick == "Torso" then head = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or head end
                else
                    aimPartPick = "Head"
                end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if head and hrp and (not myHRP or (hrp.Position - myHRP.Position).Magnitude <= S.aimMaxDist) then
                    local sp, vis = Camera:WorldToViewportPoint(head.Position)
                    if vis and sp.Z > 0 then
                        local dScreen = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if dScreen <= S.fovSize then
                            local score
                            if S.aimPriority == 2 then
                                local hum = char:FindFirstChildOfClass("Humanoid")
                                if hum then score = hum.Health else score = 100 end
                            elseif S.aimPriority == 3 then
                                if myHRP then score = (hrp.Position - myHRP.Position).Magnitude
                                else score = 9999 end
                            else
                                score = dScreen
                            end
                            if bestScore == nil or score < bestScore then
                                best = plr
                                bestScore = score
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

local function predictedPos(plr)
    local char = plr.Character
    if not char then return nil end
    local head = char:FindFirstChild("Head")
    if S.aimPart == 2 or (S.aimPart == 3 and aimPartPick == "Torso") then head = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or head end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not head or not hrp then return nil end
    -- prediksi: posisi bagian target + kecepatan * 0.12 dtk --
    local vel = hrp.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
    return head.Position + vel * 0.12
end

local function aimStep()
    if not S.aimbot then return end
    if S.humanMove then
        local now = tick()
        if now < aimNextAt then return end
        aimNextAt = now + 0.03 + math.random() * 0.04
    end
    local target = getAimTarget()
    if not target then return end
    local pos = predictedPos(target)
    if not pos then return end
    local cur = Camera.CFrame
    local dir = (pos - cur.Position).Unit
    local smooth = clampNum(S.aimSmooth, 0.05, 1)
    local newLook = cur.LookVector:Lerp(dir, smooth)
    pcall(function()
        Camera.CFrame = CFrame.new(cur.Position, cur.Position + newLook)
    end)
end

-- Silent Aim: kaitkan Mouse.Hit / Mouse.Target supaya tembakan
-- game yang memakai mouse-ray mengarah ke target terprediksi.
-- Dijaga pcall: kalau executor tidak dukung hookmetamethod,
-- fitur ini diam-diam tidak aktif dan Aimbot biasa tetap jalan.
-- v1.3: kotak emas di sekitar kepala target aimbot (Drawing, kalau ada)
local function updateHitboxViz()
    if not S.hitboxViz or not S.aimbot then setSquare(vizLines, 0, 0, 0, false) return end
    local target = getAimTarget()
    if not target then setSquare(vizLines, 0, 0, 0, false) return end
    local char = target.Character
    local head = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
    if not head then setSquare(vizLines, 0, 0, 0, false) return end
    local sp, onScreen = Camera:WorldToViewportPoint(head.Position)
    if not onScreen or sp.Z <= 0 then setSquare(vizLines, 0, 0, 0, false) return end
    setSquare(vizLines, sp.X, sp.Y, 40, true)
end

pcall(function()
    if typeof(hookmetamethod) == "function" then
        local mouse = getMouse()
        if mouse then
            local oldIndex
            oldIndex = hookmetamethod(game, "__index", function(self, key)
                if S.silentAim and self == mouse and (key == "Hit" or key == "Target") then
                    local target = getAimTarget()
                    if target then
                        local pos = predictedPos(target)
                        if pos then
                            if key == "Hit" then return CFrame.new(pos) end
                            if key == "Target" then
                                local char = target.Character
                                if char then return char:FindFirstChild("Head") end
                            end
                        end
                    end
                end
                return oldIndex(self, key)
            end)
        end
    end
end)

-- Triggerbot: klik otomatis saat mouse menunjuk target
local lastTrigger = 0
local function triggerStep()
    if not S.triggerbot then return end
    local now = tick()
    if now - lastTrigger < 0.15 then return end
    local mouse = getMouse()
    if not mouse then return end
    local tgt = mouse.Target
    if not tgt then return end
    local model = tgt:FindFirstAncestorOfClass("Model")
    if not model then return end
    local plr = Players:GetPlayerFromCharacter(model)
    if plr and plr ~= LocalPlayer and isAlive(model) then
        if typeof(mouse1click) == "function" then
            lastTrigger = now
            pcall(function() mouse1click() end)
            pcall(function() if showHitmarker then showHitmarker() end end)
        end
    end
end

-- NPC cache (untuk Kill Aura)
local npcCache = {}
local npcCacheAt = 0 -- v1.4 (M5): cache NPC max 1x/detik, bukan tiap 0,25 dtk
local function refreshNPCs()
    if tick() - npcCacheAt < 1 then return end
    npcCacheAt = tick()
    local t = {}
    pcall(function()
        for _, m in ipairs(workspace:GetDescendants()) do
            if m:IsA("Model") and m:FindFirstChild("Humanoid")
                and m:FindFirstChild("HumanoidRootPart")
                and not Players:GetPlayerFromCharacter(m) then
                if m.Humanoid.Health > 0 then table.insert(t, m) end
            end
        end
    end)
    npcCache = t
end

local function nearestAuraTarget()
    local hrp = getHRP()
    if not hrp then return nil end
    local best = nil
    local bestD = S.auraRange
    local function consider(model, isNPC, plr)
        -- v1.3 filter: 1 Semua, 2 Musuh saja (pemain, bukan teman), 3 Bukan NPC
        if isNPC and S.auraFilter ~= 1 then return end
        if S.auraFilter == 2 and plr and isTeammate(plr) then return end
        local h = model:FindFirstChild("HumanoidRootPart")
        local hum = model:FindFirstChildOfClass("Humanoid")
        if h and hum and hum.Health > 0 then
            local d = (h.Position - hrp.Position).Magnitude
            if d < bestD then
                best = model
                bestD = d
            end
        end
    end
    for _, m in ipairs(npcCache) do consider(m, true) end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then consider(plr.Character, false, plr) end
    end
    return best
end

-- Kill Aura: sentuh target dengan firetouchinterest (kalau ada).
-- HANYA bekerja di game yang damage-nya berbasis sentuhan/tool.
-- Di game lain tombol ini tidak berpengaruh -- itu batas client.
local auraRunning = false
local function killAuraLoop()
    if auraRunning then return end
    auraRunning = true
    task.spawn(function()
        while scriptAlive do -- v1.4 (M2): berhenti saat Close
            if S.killAura then
                pcall(function()
                    refreshNPCs()
                    local target = nearestAuraTarget()
                    local myHRP = getHRP()
                    if target and myHRP and typeof(firetouchinterest) == "function" then
                        local th = target:FindFirstChild("HumanoidRootPart")
                        if th then
                            firetouchinterest(myHRP, th, 0)
                            task.wait(0.05)
                            firetouchinterest(myHRP, th, 1)
                        end
                    end
                end)
            end
            task.wait(S.humanMove and (0.05 + math.random() * 0.10) or 0.25)
        end
    end)
end

-- Hitbox Expander: perbesar Head target (client-side, restore saat off)
local hitboxOrig = {}
local function applyHitbox(on)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head and head:IsA("BasePart") then
                if on then
                    if not hitboxOrig[head] then
                        hitboxOrig[head] = { size = head.Size, trans = head.Transparency }
                    end
                    pcall(function()
                        head.Size = Vector3.new(S.hitboxSize, S.hitboxSize, S.hitboxSize)
                        head.Transparency = 0.7
                        head.CanCollide = false
                    end)
                elseif hitboxOrig[head] then
                    local o = hitboxOrig[head]
                    pcall(function()
                        head.Size = o.size
                        head.Transparency = o.trans
                    end)
                    hitboxOrig[head] = nil
                end
            end
        end
    end
end

local function restoreHitbox()
    for head, o in pairs(hitboxOrig) do
        pcall(function()
            head.Size = o.size
            head.Transparency = o.trans
        end)
    end
    hitboxOrig = {}
end

-- ============================================================
--  MOVEMENT
-- ============================================================
local flyBV, flyBG = nil, nil
local flyVel = Vector3.new(0, 0, 0)

local function applySpeedJump()
    local hum = getHumanoid()
    if not hum then return end
    pcall(function()
        if S.speedOn then hum.WalkSpeed = S.walkSpeed else hum.WalkSpeed = 16 end
        if S.jumpOn then hum.JumpPower = S.jumpPower else hum.JumpPower = 50 end
    end)
end

local function setFly(on)
    local hrp = getHRP()
    if on then
        if not hrp then return end
        if flyBV then pcall(function() flyBV:Destroy() end) end
        if flyBG then pcall(function() flyBG:Destroy() end) end
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        flyBV.Velocity = Vector3.new(0, 0, 0)
        flyBV.Parent = hrp
        flyBG = Instance.new("BodyGyro")
        flyBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        flyBG.CFrame = hrp.CFrame
        flyBG.Parent = hrp
        flyVel = Vector3.new(0, 0, 0)
    else
        if flyBV then
            pcall(function() flyBV:Destroy() end)
            flyBV = nil
        end
        if flyBG then
            pcall(function() flyBG:Destroy() end)
            flyBG = nil
        end
    end
end

local lastSafePos = nil
local staminaLast = 0 -- v1.3: throttle scan stamina (1x/detik)
local function movementStep(dt)
    local hrp = getHRP()
    local hum = getHumanoid()
    if hrp and hum then
        -- Fly halus (CFrame): kecepatan dilancarkan (lerp)
        if S.fly and flyBV and flyBG then
            local move = hum.MoveDirection
            local up = 0
            if hum.Jump then up = 1 end
            local camCF = Camera.CFrame
            local wish = (camCF.LookVector * move.Z + camCF.RightVector * move.X) * S.flySpeed
            wish = Vector3.new(wish.X, up * S.flySpeed, wish.Z)
            if S.flyMode == 2 then
                flyBV.Velocity = wish -- v1.3 Velocity: langsung, tanpa lerp
            else
                flyVel = flyVel:Lerp(wish, clampNum(dt * (S.humanMove and 3 or 8), 0, 1))
                flyBV.Velocity = flyVel
            end
            flyBG.CFrame = camCF
        end
        if S.speedOn or S.jumpOn then applySpeedJump() end
        -- v1.3: auto sprint / auto jump / jalan di air / stamina / ragdoll / no recoil
        if S.autoSprint then
            pcall(function() hum:Move(Vector3.new(0, 0, -1), true) end)
            pcall(function() hum.WalkSpeed = math.max(S.walkSpeed, 50) end)
        end
        if S.autoJump and hum.FloorMaterial ~= Enum.Material.Air then
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
        end
        if S.walkWater then
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Swimming, false) end)
            if hum:GetState() == Enum.HumanoidStateType.Swimming then
                local v = hrp.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
                pcall(function() hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end)
            end
        elseif hum:GetState() == Enum.HumanoidStateType.Swimming and not S.speedOn then
            -- v1.4 (R6): jangan timpa WalkSpeed Speed Hack / Preset saat berenang
            pcall(function() hum.WalkSpeed = S.swimSpeed end)
        end
        if S.staminaMode and tick() - staminaLast > 1 then
            staminaLast = tick()
            pcall(function()
                for _, d in ipairs(LocalPlayer:GetDescendants()) do
                    if (d:IsA("NumberValue") or d:IsA("IntValue")) and (d.Name == "Stamina" or d.Name == "Energy") then
                        d.Value = 100
                    end
                end
            end)
        end
        if S.antiRagdoll then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                if hum:GetState() == Enum.HumanoidStateType.Ragdoll then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
            end)
        end
        if S.noRecoil then
            pcall(function() hum.CameraOffset = Vector3.new(0, 0, 0) end)
        end
        -- Anti-Void: catat posisi aman, kembali kalau jatuh ke bawah
        if hrp.Position.Y > 0 then lastSafePos = hrp.Position end
        if S.antiVoid and hrp.Position.Y < -50 and lastSafePos then
            pcall(function() hrp.CFrame = CFrame.new(lastSafePos + Vector3.new(0, 3, 0)) end)
            pcall(function() hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) end)
        end
        -- Anti-Fall: rem kecepatan jatuh yang ekstrem
        if S.antiFall then
            local v = hrp.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
            if v.Y < -80 then
                pcall(function()
                    hrp.AssemblyLinearVelocity = Vector3.new(v.X, -10, v.Z)
                end)
            end
        end
    end
    -- NoClip
    if S.noclip then
        local c = getCharacter()
        if c then
            for _, part in ipairs(c:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end
end

track(UserInputService.JumpRequest:Connect(function()
    if S.infJump or S.bhop then
        local hum = getHumanoid()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

-- Bhop: lompat otomatis selama bergerak
track(RunService.Heartbeat:Connect(function()
    if S.bhop then
        local hum = getHumanoid()
        if hum and hum.MoveDirection.Magnitude > 0.1 and hum.FloorMaterial ~= Enum.Material.Air then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end))

-- Click Teleport: klik kiri -> teleport ke titik yang diklik
track(UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe or not S.clickTP then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local mouse = getMouse()
        if mouse and mouse.Hit then
            tpTo(mouse.Hit.Position)
            if setStatus then setStatus("Click Teleport: pindah.") end
        end
    end
end))

-- ============================================================
--  PLAYER: Fullbright / Fog / FOV / FPS Boost / Anti-AFK / Respawn
-- ============================================================
local function setFullbright(on)
    if on then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(178, 178, 178)
        Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
    else
        Lighting.Brightness = origLight.Brightness
        Lighting.ClockTime = origLight.ClockTime
        Lighting.FogEnd = origLight.FogEnd
        Lighting.GlobalShadows = origLight.GlobalShadows
        Lighting.Ambient = origLight.Ambient
        Lighting.OutdoorAmbient = origLight.OutdoorAmbient
    end
end

local function setNoFog(on)
    if on then
        Lighting.FogStart = 100000
        Lighting.FogEnd = 100000
    else
        Lighting.FogStart = origLight.FogStart
        Lighting.FogEnd = origLight.FogEnd
    end
end

local function applyCamFOV()
    pcall(function() Camera.FieldOfView = S.camFOV end)
    pcall(function()
        local hum = getHumanoid()
        if hum then
            hum.CameraMaxZoomDistance = S.zoomUnlock and S.zoomMax or 200
            hum.CameraMinZoomDistance = 0.5
        end
    end)
end

local function applyFPSBoost(on)
    if not on then return end
    pcall(function()
        Lighting.GlobalShadows = false
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    end)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 1
        end
    end)
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ParticleEmitter") or d:IsA("Trail") then
                d.Enabled = false
            elseif d:IsA("Decal") or d:IsA("Texture") then
                d.Transparency = 1
            end
        end
    end)
end

track(LocalPlayer.Idled:Connect(function()
    if S.antiAFK then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end))

local function setupAutoRespawn(char)
    if not S.autoRespawn then return end
    local hum = char:WaitForChild("Humanoid", 5)
    if not hum then return end
    track(hum.Died:Connect(function()
        task.wait(1)
        if S.autoRespawn then
            pcall(function() LocalPlayer:LoadCharacter() end)
        end
    end))
end

-- ============================================================
--  WORLD: Free Cam / Spectate / Follow / Server / Time
-- ============================================================
local freeCamPart = nil
local origCamSubject = nil
local spectateIdx = 0
local spectateTarget = nil
local followTarget = nil

local function setFreeCam(on)
    if on then
        local hrp = getHRP()
        if not hrp then return end
        origCamSubject = Camera.CameraSubject
        freeCamPart = Instance.new("Part")
        freeCamPart.Name = "DongHubFreeCam"
        freeCamPart.Anchored = true
        freeCamPart.CanCollide = false
        freeCamPart.Transparency = 1
        freeCamPart.Size = Vector3.new(1, 1, 1)
        freeCamPart.CFrame = Camera.CFrame
        freeCamPart.Parent = workspace
        Camera.CameraSubject = freeCamPart
        Camera.CameraType = Enum.CameraType.Custom
    else
        if freeCamPart then
            pcall(function() freeCamPart:Destroy() end)
            freeCamPart = nil
        end
        pcall(function()
            if origCamSubject then
                Camera.CameraSubject = origCamSubject
            else
                Camera.CameraSubject = getHumanoid()
            end
            Camera.CameraType = Enum.CameraType.Custom
        end)
    end
end

local function freeCamStep(dt)
    if not S.freeCam or not freeCamPart then return end
    local speed = 40
    local move = Vector3.new(0, 0, 0)
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + Camera.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - Camera.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - Camera.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + Camera.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.E) then move = move + Vector3.new(0, 1, 0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.Q) then move = move - Vector3.new(0, 1, 0) end
    if move.Magnitude > 0 then
        freeCamPart.CFrame = freeCamPart.CFrame + move.Unit * speed * dt
    end
end

local function spectateList()
    local list = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and isAlive(plr.Character) then
            table.insert(list, plr)
        end
    end
    return list
end

local function spectateApply()
    local list = spectateList()
    if #list == 0 then
        spectateTarget = nil
        if setStatus then setStatus("Spectate: tidak ada pemain lain.") end
        return
    end
    spectateIdx = ((spectateIdx - 1) % #list) + 1
    spectateTarget = list[spectateIdx]
    local hum = spectateTarget.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        Camera.CameraSubject = hum
        if setStatus then setStatus("Spectate: " .. spectateTarget.Name) end
    end
end

local function spectateStop()
    spectateTarget = nil
    pcall(function()
        Camera.CameraSubject = getHumanoid()
        Camera.CameraType = Enum.CameraType.Custom
    end)
end

-- v1.4 (R12): pilih pemain terdekat otomatis
local function pickNearestPlayer()
    local hrp = getHRP()
    local best, bestD = nil, math.huge
    if hrp then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local th = plr.Character:FindFirstChild("HumanoidRootPart")
                if th then
                    local d = (th.Position - hrp.Position).Magnitude
                    if d < bestD then best, bestD = plr, d end
                end
            end
        end
    end
    followTarget = best
    return best
end

local function followStep()
    if not S.follow then return end
    if not followTarget then pickNearestPlayer() end
    if not followTarget then return end
    local hrp = getHRP()
    local target = followTarget.Character
    local th = target and target:FindFirstChild("HumanoidRootPart")
    if hrp and th then
        pcall(function()
            hrp.CFrame = th.CFrame * CFrame.new(0, 0, S.followDist)
        end)
    end
end

local function serverHop()
    local ok, err = pcall(function()
        local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?limit=100"
        local body = HttpService:GetAsync(url)
        local data = HttpService:JSONDecode(body)
        local candidates = {}
        for _, s in ipairs(data.data or {}) do
            if s.playing and s.maxPlayers and s.playing < s.maxPlayers and s.id ~= game.JobId then
                table.insert(candidates, s.id)
            end
        end
        if #candidates > 0 then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, candidates[math.random(1, #candidates)])
        else
            TeleportService:Teleport(game.PlaceId)
        end
    end)
    if not ok then
        if setStatus then setStatus("Server Hop gagal, coba Rejoin.") end
        pcall(function() TeleportService:Teleport(game.PlaceId) end)
    end
end

local function rejoin()
    pcall(function() TeleportService:Teleport(game.PlaceId) end)
end

-- ============================================================
--  v1.2 PRIVATE: Radar / ESP Item / Crosshair / Auto Clicker /
--  Profil Config / Auto Rejoin / Game Detector / Enemy Alert /
--  Stealth & Gerakan Manusiawi
--  Semua pcall-protected. JUJUR: tidak ada yang mengklaim
--  "undetected" / "bypass Byfron". Byfron bypass = executor
--  (Delta) itu sendiri, dan anti-cheat server di map bisa
--  mendeteksi speed/fly/teleport dari posisi di server.
--  Stealth HANYA mengurangi risiko, bukan anti-ban 100%.
--  Pakai akun cadangan, tes dulu di private server / map sepi.
-- ============================================================
local VIM = nil
pcall(function() VIM = game:GetService("VirtualInputManager") end)

local function getGuiParent2()
    local ok, h = pcall(function() return gethui() end)
    if ok and h then return h end
    return LocalPlayer:WaitForChild("PlayerGui")
end

-- ---------- v1.2: jalan bertahap (Mode Jalan, 3 stud + raycast) ----------
-- Dipakai tpTo saat Gerakan Manusiawi ON: teleport besar diganti
-- jalan langkah kecil supaya jarak di server terakumulasi normal.
walkToPos = function(target, histName)
    local hrp = getHRP()
    local hum = getHumanoid()
    if not hrp or not hum then return false end
    local dest = Vector3.new(target.X, groundY(target), target.Z)
    task.spawn(function()
        local guard = 0
        while guard < 600 do
            guard = guard + 1
            if not S.humanMove then break end
            local cur = getHRP()
            local h2 = getHumanoid()
            if not cur or not h2 then break end
            local flat = Vector3.new(dest.X, cur.Position.Y, dest.Z)
            local d = (flat - cur.Position).Magnitude
            if d < 4 then
                pcall(function() cur.CFrame = CFrame.new(dest + Vector3.new(0, 3, 0)) end)
                if histName and pushHistory then pcall(function() pushHistory(histName, dest) end) end -- v1.4 (R11): riwayat dicatat saat sampai
                break
            end
            local step = (flat - cur.Position).Unit * 3
            local nextPos = cur.Position + step
            nextPos = Vector3.new(nextPos.X, groundY(nextPos) + 3, nextPos.Z)
            pcall(function() h2:MoveTo(nextPos) end)
            local waited = 0
            while waited < 1 do
                task.wait(0.1)
                waited = waited + 0.1
                local c2 = getHRP()
                if not c2 then break end
                if (Vector3.new(nextPos.X, c2.Position.Y, nextPos.Z) - c2.Position).Magnitude < 2 then break end
            end
        end
        if setStatus then setStatus("Jalan bertahap: sampai di tujuan.") end
    end)
    return true
end

-- ---------- v1.2: Stealth Mode ----------
local stealthPrev = nil
local function setStealth(on)
    S.stealth = on
    if on then
        stealthPrev = {
            walkSpeed = S.walkSpeed, flySpeed = S.flySpeed, aimSmooth = S.aimSmooth,
            killAura = S.killAura, triggerbot = S.triggerbot, hitbox = S.hitbox,
        }
        S.walkSpeed = math.min(S.walkSpeed, 20)
        S.flySpeed = math.min(S.flySpeed, 25)
        S.aimSmooth = math.max(S.aimSmooth, 0.7)
        S.killAura = false
        S.triggerbot = false
        if S.hitbox then applyHitbox(false) end
        S.hitbox = false
        applySpeedJump()
        if setStatus then setStatus("Stealth ON: speed/aim dibatasi, aura+trigger+hitbox mati, ESP max 150 stud.") end
    else
        if stealthPrev then
            S.walkSpeed = stealthPrev.walkSpeed
            S.flySpeed = stealthPrev.flySpeed
            S.aimSmooth = stealthPrev.aimSmooth
            S.killAura = stealthPrev.killAura
            S.triggerbot = stealthPrev.triggerbot
            if stealthPrev.hitbox then
                S.hitbox = true
                applyHitbox(true)
            end
            stealthPrev = nil
        end
        applySpeedJump()
        if setStatus then setStatus("Stealth OFF: setting kamu dikembalikan.") end
    end
    pcall(refreshAll)
end

-- ---------- v1.2 (1): Radar Minimap 360 ----------
local radarGui = nil
local radarFrame = nil
local radarDots = {}
local radarLastUpdate = 0
local function setRadarEnabled(on)
    S.radar = on
    if on then
        pcall(function()
            if not radarGui then
                radarGui = Instance.new("ScreenGui")
                radarGui.Name = "DongHubRadar"
                radarGui.ResetOnSpawn = false
                radarGui.IgnoreGuiInset = true
                radarGui.DisplayOrder = 998
                radarGui.Parent = getGuiParent2()
                radarFrame = Instance.new("Frame")
                radarFrame.Name = "Radar"
                radarFrame.Size = UDim2.new(0, 120, 0, 120)
                radarFrame.Position = UDim2.new(1, -140, 1, -200)
                radarFrame.BackgroundColor3 = Color3.fromRGB(10, 8, 10)
                radarFrame.BackgroundTransparency = 0.25
                radarFrame.BorderSizePixel = 0
                radarFrame.Active = true
                radarFrame.Draggable = true
                radarFrame.Parent = radarGui
                local cc = Instance.new("UICorner")
                cc.CornerRadius = UDim.new(1, 0)
                cc.Parent = radarFrame
                local st = Instance.new("UIStroke")
                st.Color = C.GOLD
                st.Thickness = 2
                st.Parent = radarFrame
                local lab = Instance.new("TextLabel")
                lab.Size = UDim2.new(1, 0, 0, 16)
                lab.Position = UDim2.new(0, 0, 0, 2)
                lab.BackgroundTransparency = 1
                lab.Text = "RADAR"
                lab.TextColor3 = C.GOLD
                lab.TextSize = 11
                lab.Font = Enum.Font.SourceSansBold
                lab.Parent = radarFrame
                local me = Instance.new("Frame")
                me.Size = UDim2.new(0, 6, 0, 6)
                me.Position = UDim2.new(0.5, -3, 0.5, -3)
                me.BackgroundColor3 = C.GOLD2
                me.BorderSizePixel = 0
                me.Parent = radarFrame
                local mc = Instance.new("UICorner")
                mc.CornerRadius = UDim.new(1, 0)
                mc.Parent = me
            end
            radarGui.Enabled = true
        end)
    else
        pcall(function() if radarGui then radarGui.Enabled = false end end)
    end
end
local function stopRadar()
    S.radar = false
    pcall(function() if radarGui then radarGui:Destroy() end end)
    radarGui = nil
    radarFrame = nil
    radarDots = {}
end
local function updateRadar()
    if not S.radar or not radarFrame then return end
    local now = tick()
    if now - radarLastUpdate < 0.1 then return end
    radarLastUpdate = now
    pcall(function()
        local myHRP = getHRP()
        if not myHRP then return end
        local used = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local rel = hrp.Position - myHRP.Position
                    local d = Vector2.new(rel.X, rel.Z).Magnitude
                    if d <= S.radarRange then
                        local dot = radarDots[plr]
                        if not dot then
                            dot = Instance.new("Frame")
                            dot.Size = UDim2.new(0, 7, 0, 7)
                            dot.BorderSizePixel = 0
                            dot.Parent = radarFrame
                            local c = Instance.new("UICorner")
                            c.CornerRadius = UDim.new(1, 0)
                            c.Parent = dot
                            radarDots[plr] = dot
                        end
                        local scale = (60 * S.radarZoom) / math.max(S.radarRange, 1)
                        dot.Position = UDim2.new(0, 60 + rel.X * scale - 3, 0, 60 + rel.Z * scale - 3)
                        dot.BackgroundColor3 = isTeammate(plr) and C.JADE or C.RED2
                        dot.Visible = true
                        used[plr] = true
                    end
                end
            end
        end
        for plr, dot in pairs(radarDots) do
            if not used[plr] then pcall(function() dot.Visible = false end) end
        end
    end)
end
-- v1.4 (R8): hapus dot radar pemain yang keluar, jangan cuma disembunyikan
track(Players.PlayerRemoving:Connect(function(plr)
    local dot = radarDots[plr]
    if dot then pcall(function() dot:Destroy() end) radarDots[plr] = nil end
end))

-- ---------- v1.2 (2): ESP Item / Peti / NPC / Boss ----------
local function itemEspColor(name)
    local n = string.lower(name)
    if string.find(n, "boss", 1, true) then return C.RED2 end
    if string.find(n, "fruit", 1, true) or string.find(n, "buah", 1, true) then return Color3.fromRGB(255, 80, 200) end
    if string.find(n, "chest", 1, true) or string.find(n, "peti", 1, true) or string.find(n, "crate", 1, true) then return Color3.fromRGB(255, 200, 0) end
    return C.GOLD
end
local itemEspGuis = {}
local itemEspLast = 0
local function itemEspEnabled()
    return S.espItem or S.espChest or S.espNPC or S.espBoss
end
local function clearItemESP()
    for _, g in pairs(itemEspGuis) do pcall(function() g:Destroy() end) end
    itemEspGuis = {}
end
local function stopItemESP()
    S.espItem = false
    S.espChest = false
    S.espNPC = false
    S.espBoss = false
    clearItemESP()
end
local function setItemESPEnabled()
    if not itemEspEnabled() then clearItemESP() end
end
local function updateItemESP()
    if not itemEspEnabled() then return end
    local now = tick()
    if now - itemEspLast < 1 then return end
    itemEspLast = now
    pcall(function()
        local myHRP = getHRP()
        local found = {}
        local count = 0
        for _, desc in ipairs(workspace:GetDescendants()) do
            if count >= 50 then break end
            local okName, name = pcall(function() return desc.Name end)
            if okName and name and (desc:IsA("BasePart") or desc:IsA("Model")) then
                local ln = string.lower(name)
                local want = false
                local kind = ""
                if S.espChest and (string.find(ln, "chest", 1, true) or string.find(ln, "peti", 1, true) or string.find(ln, "crate", 1, true)) then want = true kind = "Peti" end
                if S.espItem and (string.find(ln, "fruit", 1, true) or string.find(ln, "buah", 1, true) or string.find(ln, "item", 1, true) or string.find(ln, "coin", 1, true) or string.find(ln, "gem", 1, true)) then want = true kind = "Item" end
                if S.espNPC and string.find(ln, "npc", 1, true) then want = true kind = "NPC" end
                if S.espBoss and string.find(ln, "boss", 1, true) then want = true kind = "BOSS" end
                if want then
                    count = count + 1
                    local part = nil
                    if desc:IsA("Model") then
                        part = desc:FindFirstChild("HumanoidRootPart") or desc:FindFirstChild("Head") or desc.PrimaryPart
                    else
                        part = desc
                    end
                    if part and part:IsA("BasePart") then
                        local dist = myHRP and math.floor((part.Position - myHRP.Position).Magnitude) or 0
                        local g = itemEspGuis[desc]
                        if not g then
                            g = Instance.new("BillboardGui")
                            g.Name = "DongHubItemESP"
                            g.Size = UDim2.new(0, 140, 0, 24)
                            g.AlwaysOnTop = true
                            g.Parent = part
                            local t = Instance.new("TextLabel")
                            t.Size = UDim2.new(1, 0, 1, 0)
                            t.BackgroundTransparency = 1
                            t.TextColor3 = itemEspColor(name)
                            t.TextSize = 13
                            t.Font = Enum.Font.SourceSansBold
                            t.Parent = g
                            itemEspGuis[desc] = g
                        end
                        local t = g:FindFirstChildOfClass("TextLabel")
                        if t then t.Text = kind .. ": " .. name .. " (" .. tostring(dist) .. "m)" end
                        found[desc] = true
                    end
                end
            end
        end
        for inst, g in pairs(itemEspGuis) do
            if not found[inst] then
                pcall(function() g:Destroy() end)
                itemEspGuis[inst] = nil
            end
        end
    end)
end

-- ---------- v1.2 (4): Crosshair custom + Hitmarker ----------
local crossLines = {}
local hitLines = {}
local hitUntil = 0
local function crossColor()
    if S.crosshairColor == 2 then return C.RED2 end
    if S.crosshairColor == 3 then return C.JADE end
    return C.GOLD2
end
local function setCrosshairEnabled(on)
    S.crosshair = on
    if not on then
        for _, l in ipairs(crossLines) do pcall(function() l.Visible = false end) end
        for _, l in ipairs(hitLines) do pcall(function() l.Visible = false end) end
    end
end
local function removeCrosshair()
    for _, l in ipairs(crossLines) do pcall(function() l:Remove() end) end
    for _, l in ipairs(hitLines) do pcall(function() l:Remove() end) end
    crossLines = {}
    hitLines = {}
end
showHitmarker = function()
    if not S.hitmarker then return end
    hitUntil = tick() + 0.15
end
local function updateCrosshair()
    if not HasDrawing then return end
    if #crossLines == 0 then
        pcall(function()
            for i = 1, 4 do
                local l = Drawing.new("Line")
                l.Thickness = 2
                l.Visible = false
                table.insert(crossLines, l)
            end
            for i = 1, 4 do
                local l = Drawing.new("Line")
                l.Thickness = 2
                l.Color = Color3.new(1, 1, 1)
                l.Visible = false
                table.insert(hitLines, l)
            end
        end)
    end
    local c = Camera.ViewportSize / 2
    if S.crosshair then
        local gap, len = 8, 12
        local col = crossColor()
        local segs = {
            { Vector2.new(c.X, c.Y - gap - len), Vector2.new(c.X, c.Y - gap) },
            { Vector2.new(c.X, c.Y + gap), Vector2.new(c.X, c.Y + gap + len) },
            { Vector2.new(c.X - gap - len, c.Y), Vector2.new(c.X - gap, c.Y) },
            { Vector2.new(c.X + gap, c.Y), Vector2.new(c.X + gap + len, c.Y) },
        }
        for i = 1, 4 do
            local l = crossLines[i]
            if l then l.From = segs[i][1] l.To = segs[i][2] l.Color = col l.Visible = true end
        end
    else
        for _, l in ipairs(crossLines) do pcall(function() l.Visible = false end) end
    end
    if S.hitmarker and tick() < hitUntil then
        local g2, l2 = 6, 8
        local segs = {
            { Vector2.new(c.X - g2 - l2, c.Y - g2 - l2), Vector2.new(c.X - g2, c.Y - g2) },
            { Vector2.new(c.X + g2, c.Y - g2), Vector2.new(c.X + g2 + l2, c.Y - g2 - l2) },
            { Vector2.new(c.X - g2 - l2, c.Y + g2 + l2), Vector2.new(c.X - g2, c.Y + g2) },
            { Vector2.new(c.X + g2, c.Y + g2), Vector2.new(c.X + g2 + l2, c.Y + g2 + l2) },
        }
        for i = 1, 4 do
            local l = hitLines[i]
            if l then l.From = segs[i][1] l.To = segs[i][2] l.Visible = true end
        end
    else
        for _, l in ipairs(hitLines) do pcall(function() l.Visible = false end) end
    end
end

-- ---------- v1.2 (5): Profil Config PvP / Santai / Farming ----------
local PROFILE_KEYS = { "silentAim", "aimbot", "aimSmooth", "fovSize", "aimPriority", "hitbox", "triggerbot", "killAura", "auraRange", "espBox", "espSkeleton", "espName", "espHealth", "espDistance", "espTracer", "espChams", "espArrow", "fly", "flySpeed", "walkSpeed", "jumpPower", "speedOn", "jumpOn", "fullbright", "noFog", "camFOV", "fpsBoost", "radar", "espItem", "espChest", "espNPC", "espBoss", "aimPart", "aimMaxDist", "crosshair", "autoClick", "autoCPS", "enemyAlert", "alertDist", "stealth", "humanMove", "bladeParry", "noRecoil", "rapidFire", "autoReload", "fovShape", "auraFilter", "auraCircle", "hitboxViz", "autoSprint", "autoJump", "flyMode", "walkWater", "swimSpeed", "speedPreset", "jumpPreset", "staminaMode", "antiRagdoll", "autoFarm", "farmRadius", "followDist", "zoomUnlock", "zoomMax", "themeColor", "themeMode", "fontSize", "graphicsPreset", "lowPoly", "batteryMode", "volume", "emoteId", "panelLock", "autoSave", "radarRange", "radarZoom", "fovVisible", "espTeamCheck", "hitmarker", "crosshairColor", "timeCycle", "autoRejoin", "watermark", "bgAnim", "splashLong", "spectate", "follow", "freeCam", "hideWatermark", "hitboxSize", "infJump", "noclip", "antiAFK", "antiFall", "antiVoid", "autoRespawn", "bhop", "clickTP", "openKey", "watermarkStats" }
local function loadProfiles()
    if not canWrite() then return {} end
    local ok, data = pcall(function() return readfile(PROFILE_FILE) end)
    if not ok or not data or data == "" then return {} end
    local ok2, tbl = pcall(function() return HttpService:JSONDecode(data) end)
    if ok2 and type(tbl) == "table" then return tbl end
    return {}
end
local function saveProfile(slot)
    local name = PROFILE_NAMES[slot] or ("Slot " .. tostring(slot))
    local profs = loadProfiles()
    local snap = {}
    for _, k in ipairs(PROFILE_KEYS) do snap[k] = S[k] end
    profs[name] = snap
    local ok = false
    if canWrite() then ok = pcall(function() writefile(PROFILE_FILE, HttpService:JSONEncode(profs)) end) end
    if setStatus then setStatus(ok and ("Profil " .. name .. " tersimpan.") or "Gagal simpan profil (executor tidak dukung writefile).") end
    return ok
end
local function loadProfile(slot)
    local name = PROFILE_NAMES[slot] or ("Slot " .. tostring(slot))
    local profs = loadProfiles()
    local snap = profs[name]
    if type(snap) ~= "table" then
        if setStatus then setStatus("Profil " .. name .. " belum ada. Simpan dulu.") end
        return false
    end
    for k, v in pairs(snap) do
        if S[k] ~= nil and type(v) == type(S[k]) then S[k] = v end
    end
    pcall(applySpeedJump)
    pcall(applyCamFOV)
    pcall(applyTheme) -- v1.4 (M6): profil ikut memulihkan tema/font/grafik/volume
    pcall(applyThemeMode)
    pcall(applyFontSize)
    pcall(applyGraphics)
    pcall(applyVolume)
    if S.lowPoly then pcall(function() applyLowPoly(true) end) end
    pcall(setItemESPEnabled)
    if S.hitbox then pcall(function() applyHitbox(true) end) end
    if S.radar then setRadarEnabled(true) else setRadarEnabled(false) end
    if S.crosshair then setCrosshairEnabled(true) else setCrosshairEnabled(false) end
    pcall(refreshAll)
    if setStatus then setStatus("Profil " .. name .. " dimuat.") end
    return true
end
local function deleteProfile(slot)
    local name = PROFILE_NAMES[slot] or ("Slot " .. tostring(slot))
    local profs = loadProfiles()
    profs[name] = nil
    if canWrite() then pcall(function() writefile(PROFILE_FILE, HttpService:JSONEncode(profs)) end) end
    if setStatus then setStatus("Profil " .. name .. " dihapus.") end
end

-- ---------- v1.2 (6): Auto Rejoin (maks 3x, tidak loop selamanya) ----------
local rejoinAttempts = 0
local rejoinArmed = false -- v1.4 (R7): jangan pasang handler 2x
local function armAutoRejoin()
    if rejoinArmed then return end
    rejoinArmed = true
    pcall(function()
        track(TeleportService.TeleportInitFailed:Connect(function(plr, result, msg)
            if not S.autoRejoin then return end
            if rejoinAttempts >= 3 then
                if setStatus then setStatus("Auto Rejoin: sudah 3x gagal, berhenti.") end
                return
            end
            rejoinAttempts = rejoinAttempts + 1
            if setStatus then setStatus("Auto Rejoin: coba lagi (" .. tostring(rejoinAttempts) .. "/3) dalam 5 detik...") end
            task.wait(5)
            if S.autoRejoin then pcall(function() TeleportService:Teleport(game.PlaceId) end) end
        end))
    end)
end

-- ---------- v1.2 (7): Game Detector (best-effort, jujur) ----------
local KNOWN_GAMES = {
    [2753915549] = "Blox Fruits",
    [6403373529] = "Blade Ball",
}
local gameInfoText = "Game: belum dideteksi"
local gameModuleStatus = "Belum dideteksi"
local function detectGame()
    local pid = game.PlaceId
    local name = KNOWN_GAMES[pid] or ("Game PlaceId " .. tostring(pid))
    gameInfoText = "Game: " .. name .. " (PlaceId " .. tostring(pid) .. ")"
    if name == "Blox Fruits" then
        gameModuleStatus = "Saran: Profil Farming. Modul: Fruit ESP (ESP Item & Dunia)."
    elseif name == "Blade Ball" then
        gameModuleStatus = "Saran: Profil PvP. Modul: Auto Parry (Combat / Kill Aura & Auto)."
    else
        gameModuleStatus = "Saran: Profil Santai. Tidak ada modul khusus untuk game ini."
    end
    if setStatus then setStatus("Game Detector: " .. gameInfoText .. ". " .. gameModuleStatus) end
    return name
end
local function activateGameModule()
    local name = detectGame()
    if name == "Blox Fruits" then
        S.espItem = true
        setItemESPEnabled()
        pcall(refreshAll)
        if setStatus then setStatus("Modul Blox Fruits: Fruit ESP diaktifkan (cari objek 'Fruit' di dunia).") end
    elseif name == "Blade Ball" then
        S.bladeParry = true
        pcall(refreshAll)
        if setStatus then setStatus("Modul Blade Ball: Auto Parry diaktifkan. Tes di game, kalau bola tidak di-parry berarti nama objeknya beda.") end
    else
        if setStatus then setStatus("Tidak ada modul khusus untuk game ini. DongHub tetap jalan universal.") end
    end
end
local parryRunning = false
local function bladeBallParryLoop()
    if parryRunning then return end
    parryRunning = true
    task.spawn(function()
        while scriptAlive do -- v1.4 (M2): berhenti saat Close
            if S.bladeParry then
                pcall(function()
                    local hrp = getHRP()
                    if hrp then
                        for _, d in ipairs(workspace:GetDescendants()) do
                            if d:IsA("BasePart") and (d.Name == "Ball" or d.Name == "BlastBall") then
                                local dist = (d.Position - hrp.Position).Magnitude
                                local vel = d.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
                                local approaching = false
                                if vel.Magnitude > 5 then
                                    approaching = (hrp.Position - d.Position).Unit:Dot(vel.Unit) > 0.5
                                end
                                if dist < 20 and approaching then
                                    if VIM then
                                        VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                                        VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                                    end
                                    if typeof(mouse1click) == "function" then pcall(mouse1click) end
                                    task.wait(0.5)
                                    break -- v1.4 (M5): berhenti scan setelah parry
                                end
                            end
                        end
                    end
                end)
            end
            task.wait(0.25) -- v1.4 (M5): scan bola 4x/detik, bukan 10x/detik
        end
    end)
end

-- ---------- v1.2 (9): Auto Clicker / Auto Fire ----------
local autoClickRunning = false
local function autoClickLoop()
    if autoClickRunning then return end
    autoClickRunning = true
    task.spawn(function()
        while scriptAlive do -- v1.4 (M2): berhenti saat Close
            if S.autoClick and VIM then
                pcall(function()
                    VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                    VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                end)
                local interval = 1 / math.max(S.autoCPS, 1)
                if S.humanMove then interval = interval + math.random() * 0.10 end
                task.wait(interval)
            else
                task.wait(0.2)
            end
        end
    end)
end
local function stopAutoClick()
    S.autoClick = false
end

-- ---------- v1.2 (10): Notifikasi Musuh Dekat ----------
local lastAlertAt = 0
local alertText = nil
local function removeAlertText()
    pcall(function() if alertText then alertText:Remove() end end)
    alertText = nil
end
local function checkEnemyAlert()
    if not S.enemyAlert then return end
    local now = tick()
    if now - lastAlertAt < 5 then return end
    local myHRP = getHRP()
    if not myHRP then return end
    local nearest, nearestD = nil, S.alertDist
    pcall(function()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and isAlive(plr.Character) and not isTeammate(plr) then
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local d = (hrp.Position - myHRP.Position).Magnitude
                    if d < nearestD then nearest, nearestD = plr, d end
                end
            end
        end
    end)
    if nearest then
        lastAlertAt = now
        if setStatus then setStatus("PERINGATAN: " .. nearest.Name .. " dekat! (" .. tostring(math.floor(nearestD)) .. " stud)") end
        if HasDrawing then
            pcall(function()
                if not alertText then
                    alertText = Drawing.new("Text")
                    alertText.Size = 20
                    alertText.Center = true
                    alertText.Color = C.RED2
                    alertText.Outline = true
                end
                alertText.Position = Vector2.new(Camera.ViewportSize.X / 2, 40)
                alertText.Text = "MUSUH DEKAT: " .. nearest.Name .. " (" .. tostring(math.floor(nearestD)) .. "m)"
                alertText.Visible = true
            end)
            task.spawn(function()
                task.wait(3)
                pcall(function() if alertText then alertText.Visible = false end end)
            end)
        end
    end
end

-- ============================================================
--  TELEPORT: save slots + history (client-side saja)
-- ============================================================
-- ============================================================
--  v1.3: Dash / Rapid Fire / Auto Reload / Auto Farm / Emote
--  Semua best-effort (pcall): kalau game tidak menyediakan
--  tool/ammo/item yang dicari, fitur diam saja, bukan error.
-- ============================================================
local dashLast = 0
local function doDash()
    local hrp = getHRP()
    if not hrp then return end
    if tick() - dashLast < 2 then
        if setStatus then setStatus("Dash: cooldown, tunggu sebentar.") end
        return
    end
    dashLast = tick()
    pcall(function()
        local cf = Camera.CFrame
        hrp.CFrame = hrp.CFrame + cf.LookVector * 12 + Vector3.new(0, 2, 0)
        hrp.AssemblyLinearVelocity = cf.LookVector * 60
    end)
    if setStatus then setStatus("Dash!") end
end

local rapidFireRunning = false -- v1.4 (M2): cegah loop ganda
local function rapidFireLoop()
    if rapidFireRunning then return end
    rapidFireRunning = true
    task.spawn(function()
        while scriptAlive do -- v1.4 (M2): berhenti saat Close
            if S.rapidFire then
                pcall(function()
                    local char = getCharacter()
                    local tool = char and char:FindFirstChildOfClass("Tool")
                    if tool then tool:Activate() end
                end)
            end
            task.wait(0.12)
        end
    end)
end

local autoReloadRunning = false -- v1.4 (M2): cegah loop ganda
local function autoReloadLoop()
    if autoReloadRunning then return end
    autoReloadRunning = true
    task.spawn(function()
        while scriptAlive do -- v1.4 (M2): berhenti saat Close
            if S.autoReload then
                pcall(function()
                    local char = getCharacter()
                    local tool = char and char:FindFirstChildOfClass("Tool")
                    if tool then
                        for _, v in ipairs(tool:GetDescendants()) do
                            if (v:IsA("IntValue") or v:IsA("NumberValue"))
                                and (v.Name == "Ammo" or v.Name == "Mag" or v.Name == "AmmoInMag")
                                and v.Value <= 0 then
                                if VIM then
                                    VIM:SendKeyEvent(true, Enum.KeyCode.R, false, game)
                                    task.wait(0.1)
                                    VIM:SendKeyEvent(false, Enum.KeyCode.R, false, game)
                                end
                            end
                        end
                    end
                end)
            end
            task.wait(1)
        end
    end)
end

local autoFarmRunning = false -- v1.4 (M2): cegah loop ganda
local function autoFarmLoop()
    if autoFarmRunning then return end
    autoFarmRunning = true
    task.spawn(function()
        while scriptAlive do -- v1.4 (M2): berhenti saat Close
            if S.autoFarm then
                pcall(function()
                    local hrp = getHRP()
                    if hrp then
                        local count = 0
                        for _, d in ipairs(workspace:GetDescendants()) do
                            if count >= 20 then break end
                            if d:IsA("BasePart") then
                                local ln = string.lower(d.Name)
                                if string.find(ln, "coin", 1, true) or string.find(ln, "gem", 1, true)
                                    or string.find(ln, "item", 1, true) or string.find(ln, "fruit", 1, true)
                                    or string.find(ln, "buah", 1, true) then
                                    if (d.Position - hrp.Position).Magnitude <= S.farmRadius then
                                        count = count + 1
                                        if typeof(firetouchinterest) == "function" then
                                            firetouchinterest(hrp, d, 0)
                                            task.wait(0.05)
                                            firetouchinterest(hrp, d, 1)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            end
            task.wait(1) -- v1.4 (M5): scan farm 1x/detik, bukan 2x/detik
        end
    end)
end

local function playEmote()
    local hum = getHumanoid()
    if not hum then return end
    local id = EMOTE_IDS[S.emoteId] or EMOTE_IDS[1]
    pcall(function()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://" .. tostring(id)
        local track = hum:LoadAnimation(anim)
        track:Play()
    end)
    if setStatus then setStatus("Emote: " .. (EMOTE_NAMES[S.emoteId] or "?") .. " (best-effort).") end
end

local tpSlots = { nil, nil, nil, nil, nil }
local tpHistory = {} -- {name=, pos=} max 5, terbaru dulu

pushHistory = function(name, pos)
    table.insert(tpHistory, 1, { name = name, pos = pos })
    while #tpHistory > 5 do table.remove(tpHistory) end
    if updatePlayerList then updatePlayerList() end
end

local function saveSlot(i)
    local hrp = getHRP()
    if not hrp then return end
    tpSlots[i] = hrp.Position
    if setStatus then setStatus("Slot " .. tostring(i) .. " tersimpan.") end
    if updatePlayerList then updatePlayerList() end
end

local function loadSlot(i)
    local pos = tpSlots[i]
    if not pos then
        if setStatus then setStatus("Slot " .. tostring(i) .. " masih kosong.") end
        return
    end
    if tpTo(pos) then pushHistory("Slot " .. tostring(i), pos) end
end

local function tpToPlayer(plr)
    local char = plr and plr.Character
    local th = char and char:FindFirstChild("HumanoidRootPart")
    if not th then
        if setStatus then setStatus("Teleport gagal: pemain belum spawn.") end
        return
    end
    if tpTo(th.Position, plr.Name) then pushHistory(plr.Name, th.Position) end
end

-- ============================================================
--  UI -- DongHub -- UKURAN PANEL (persis, jangan diubah):
--  Main panel   : 560 x 380 px, posisi tengah layar
--  Header       : tinggi 42 px, lebar penuh 560 px
--  Minimize     : 560 x 42 px (hanya header terlihat)
--  Sidebar tab  : lebar 140 px, tinggi 338 px (380 - 42)
--  Area konten  : lebar 420 px (560 - 140), tinggi 338 px, scrollable
--  Tombol float : 56 x 56 px
--  Tombol konten: tinggi minimal 34 px (mudah dipencet di HP)
--  Background image (opsional, kalau mau dipakai):
--  560 x 380 px (atau 1120 x 760 untuk versi tajam 2x)
--  Animasi: lihat tabel ANIM di atas (0.35 / 0.25 / 0.20 /
--  0.15 / splash 3.5 (cepat 1.5) / denyut emas 2.0 -- Quad, Out)
-- ============================================================
local PANEL_W, PANEL_H = 560, 380
local HEADER_H = 42
local SIDEBAR_W = 140
local CONTENT_W = PANEL_W - SIDEBAR_W -- 420
local SEARCH_H = 34  -- v1.2: tinggi kotak pencarian fitur
local CONTENT_H = PANEL_H - HEADER_H - SEARCH_H  -- 304

local guiParent
do
    local ok, hui = pcall(function() return gethui() end)
    if ok and hui then guiParent = hui
    else guiParent = LocalPlayer:WaitForChild("PlayerGui") end
end

local gui = Instance.new("ScreenGui")
gui.Name = "DongHubGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = guiParent

-- ---------- watermark ----------
local watermark = Instance.new("TextLabel")
watermark.Name = "DongHubWatermark"
watermark.Size = UDim2.new(0, 330, 0, 24)
watermark.Position = UDim2.new(1, -340, 0, 8)
watermark.BackgroundColor3 = C.PANEL
watermark.BackgroundTransparency = 0.25
watermark.Text = "DongHub v1.5.2 Private -- by Tiiezhu"
watermark.TextColor3 = C.GOLD
watermark.TextSize = 13
watermark.Font = Enum.Font.SourceSansBold
watermark.Parent = gui
do
    local wc = Instance.new("UICorner")
    wc.CornerRadius = UDim.new(0, 6)
    wc.Parent = watermark
end

-- ---------- floating button 56 x 56 ----------
local floatBtn = Instance.new("TextButton")
floatBtn.Name = "DongHubFloat"
floatBtn.Size = UDim2.new(0, 56, 0, 56)
floatBtn.Position = UDim2.new(1, -66, 1, -66)
floatBtn.BackgroundColor3 = C.RED
floatBtn.TextColor3 = C.GOLD2
floatBtn.Text = "DH"
floatBtn.TextSize = 20
floatBtn.Font = Enum.Font.SourceSansBold
floatBtn.Active = true
floatBtn.Draggable = true
floatBtn.Parent = gui
do
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(0, 28)
    fc.Parent = floatBtn
    local fs = Instance.new("UIStroke")
    fs.Color = C.GOLD
    fs.Thickness = 2
    fs.Parent = floatBtn
end

-- ---------- main panel 560 x 380, tengah layar ----------
local frame = Instance.new("Frame")
frame.Name = "DongHubPanel"
frame.Size = UDim2.new(0, PANEL_W, 0, 0)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.BackgroundColor3 = C.BG
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Visible = false
frame.ClipsDescendants = true
frame.Parent = gui
do
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 12)
    c.Parent = frame
    local s = Instance.new("UIStroke")
    s.Color = C.GOLD
    s.Thickness = 2
    s.Parent = frame
end

-- ---------- background panel v1.1 (Video 1, opsional) ----------
-- ImageLabel 560x380 di belakang konten. Kalau BG_PANEL_ID masih 0
-- atau gambar gagal dimuat, pcall menelan error dan panel tetap
-- tampil dengan warna Donghua seperti v1.0.
local bgImage = nil
pcall(function()
    if hasBg(BG_PANEL_ID) then
        local img = Instance.new("ImageLabel")
        img.Name = "DongHubBg"
        img.Size = UDim2.new(1, 0, 1, 0)
        img.BackgroundTransparency = 1
        img.Image = BG_PANEL_ID
        img.ScaleType = Enum.ScaleType.Crop
        img.Parent = frame
        bgImage = img
    end
end)
-- overlay gelap 0.55 di atas background supaya tombol/teks terbaca
local bgOverlay = Instance.new("Frame")
bgOverlay.Name = "DongHubBgOverlay"
bgOverlay.Size = UDim2.new(1, 0, 1, 0)
bgOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bgOverlay.BackgroundTransparency = 0.55
bgOverlay.BorderSizePixel = 0
bgOverlay.Parent = frame

-- ---------- huruf Cina jatuh v1.1 (tiruan Video 1, murni Lua) ----------
-- Loop ~3.8 dtk: 10 huruf jatuh dari atas ke bawah panel, memudar
-- di dekat bawah, lalu muncul lagi di atas. Berhenti rapi di Close.
local BG_CHARS = { "剑", "道", "魂", "炎", "冰", "风", "月", "龙", "凤", "侠" }
local bgCharLayer = Instance.new("Frame")
bgCharLayer.Name = "DongHubBgChars"
bgCharLayer.Size = UDim2.new(1, 0, 1, 0)
bgCharLayer.BackgroundTransparency = 1
bgCharLayer.ClipsDescendants = true
bgCharLayer.Parent = frame
local bgChars = {}
for i = 1, 10 do
    local lab = Instance.new("TextLabel")
    lab.Size = UDim2.new(0, 30, 0, 30)
    lab.BackgroundTransparency = 1
    lab.Text = BG_CHARS[((i - 1) % #BG_CHARS) + 1]
    lab.TextColor3 = (i % 2 == 0) and C.RED2 or C.GOLD2
    lab.TextSize = math.random(16, 26)
    lab.Font = Enum.Font.SourceSansBold
    lab.TextTransparency = 0.2
    lab.Visible = false
    lab.Parent = bgCharLayer
    table.insert(bgChars, {
        label = lab,
        x = math.random(0, PANEL_W - 30),
        y = math.random(-PANEL_H, 0),
        speed = math.random(90, 120), -- px/dtk: 380 px jatuh dlm ~3.8 dtk
    })
end
local bgAnimActive = false
local function bgCharReset(ch, randomY)
    ch.x = math.random(0, PANEL_W - 30)
    if randomY then
        ch.y = math.random(-PANEL_H, 0)
    else
        ch.y = -30
    end
    ch.speed = math.random(90, 120)
    ch.label.Position = UDim2.new(0, ch.x, 0, ch.y)
    ch.label.TextTransparency = 0.2
end
local function startBgAnim()
    if bgAnimActive then return end
    bgAnimActive = true
    task.spawn(function()
        while bgAnimActive and gui.Parent do
            if S.bgAnim then
                for _, ch in ipairs(bgChars) do
                    ch.label.Visible = true
                    ch.y = ch.y + ch.speed * 0.05
                    if ch.y > PANEL_H then bgCharReset(ch, false) end
                    local fade = 0
                    if ch.y > PANEL_H - 80 then
                        fade = (ch.y - (PANEL_H - 80)) / 80
                    end
                    ch.label.Position = UDim2.new(0, ch.x, 0, ch.y)
                    ch.label.TextTransparency = 0.15 + fade * 0.8
                end
            else
                for _, ch in ipairs(bgChars) do
                    ch.label.Visible = false
                end
            end
            task.wait(0.05)
        end
    end)
end
stopBgAnim = function()
    bgAnimActive = false
    for _, ch in ipairs(bgChars) do
        pcall(function() ch.label.Visible = false end)
    end
end
setBgAnimEnabled = function(on)
    if on then startBgAnim() else stopBgAnim() end
end

-- ---------- header 42 px ----------
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, HEADER_H)
header.Position = UDim2.new(0, 0, 0, 0)
header.BackgroundColor3 = C.RED
header.BorderSizePixel = 0
header.Parent = frame
do
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 12)
    c.Parent = header
end
-- garis emas di bawah header (berdenyut, siklus 2.0 dtk)
local goldLine = Instance.new("Frame")
goldLine.Size = UDim2.new(1, 0, 0, 3)
goldLine.Position = UDim2.new(0, 0, 0, HEADER_H - 3)
goldLine.BackgroundColor3 = C.GOLD
goldLine.BorderSizePixel = 0
goldLine.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 0, HEADER_H)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "DongHub  v1.5.2 Private  --  by Tiiezhu"
title.TextColor3 = C.GOLD2
title.TextSize = 18
title.Font = Enum.Font.SourceSansBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 34, 0, 34)
minBtn.Position = UDim2.new(1, -76, 0, 4)
minBtn.BackgroundColor3 = C.PANEL2
minBtn.TextColor3 = C.TEXT
minBtn.Text = "--"
minBtn.TextSize = 16
minBtn.Font = Enum.Font.SourceSansBold
minBtn.Parent = header
do local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = minBtn end

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 34, 0, 34)
closeBtn.Position = UDim2.new(1, -38, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(120, 20, 20)
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Text = "X"
closeBtn.TextSize = 16
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = header
do local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = closeBtn end

-- v1.2: tombol Panic (!) di header, sebelah tombol minimize
local panicBtn = Instance.new("TextButton")
panicBtn.Name = "PanicBtn"
panicBtn.Size = UDim2.new(0, 34, 0, 34)
panicBtn.Position = UDim2.new(1, -114, 0, 4)
panicBtn.BackgroundColor3 = Color3.fromRGB(180, 20, 20)
panicBtn.TextColor3 = Color3.new(1, 1, 1)
panicBtn.Text = "!"
panicBtn.TextSize = 18
panicBtn.Font = Enum.Font.SourceSansBold
panicBtn.Parent = header
do local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = panicBtn end

-- ---------- sidebar 140 x 338 ----------
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, SIDEBAR_W, 0, CONTENT_H)
sidebar.Position = UDim2.new(0, 0, 0, HEADER_H + SEARCH_H)
sidebar.BackgroundColor3 = C.PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = frame

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 4)
sideLayout.Parent = sidebar
do
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.Parent = sidebar
end

-- ---------- area konten 420 x 338 (satu ScrollingFrame per tab) ----------
local TABS = { "Combat", "ESP", "Movement", "Player", "Teleport", "World", "Audit", "Settings" }
local contentFrames = {}
local tabButtons = {}
local currentTab = "Combat"
local minimized = false
local panelVisible = false
-- v1.2: registry fitur + kotak pencarian (dideklarasi awal supaya
-- showTab & tombol sidebar bisa memakainya)
local FeatureRegistry = {}
local REG_CTX = nil
local searchBox = nil
local searchResults = nil

local function panelTargetSize()
    if minimized then return UDim2.new(0, PANEL_W, 0, HEADER_H) end
    return UDim2.new(0, PANEL_W, 0, PANEL_H)
end

for _, tabName in ipairs(TABS) do
    local sc = Instance.new("ScrollingFrame")
    sc.Name = "Tab_" .. tabName
    sc.Size = UDim2.new(0, CONTENT_W, 0, CONTENT_H)
    sc.Position = UDim2.new(0, SIDEBAR_W, 0, HEADER_H + SEARCH_H)
    sc.BackgroundTransparency = 1
    sc.BorderSizePixel = 0
    sc.ScrollBarThickness = 4
    sc.ScrollBarImageColor3 = C.GOLD
    sc.CanvasSize = UDim2.new(0, 0, 0, 0)
    sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sc.Visible = false
    sc.Parent = frame
    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 6)
    lay.Parent = sc
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.Parent = sc
    contentFrames[tabName] = sc
end

-- ---------- status bar ----------
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "Status"
statusLabel.Size = UDim2.new(1, -16, 0, 22)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "DongHub siap. Tes Fly + ESP + Aimbot dulu."
statusLabel.TextColor3 = C.MUTED
statusLabel.TextSize = 13
statusLabel.Font = Enum.Font.SourceSans
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextWrapped = true
statusLabel.Parent = contentFrames["Settings"]

setStatus = function(t)
    if statusLabel then statusLabel.Text = t end
end

-- ---------- tab switching (tween 0.20 dtk, Quad, Out) ----------
local function showTab(name)
    currentTab = name
    if searchResults then searchResults.Visible = false end
    if sidebar then sidebar.Visible = not minimized end
    for tabName, sc in pairs(contentFrames) do
        local active = (tabName == name)
        sc.Visible = active and not minimized
        if active then
            sc.Position = UDim2.new(0, SIDEBAR_W + 12, 0, HEADER_H + SEARCH_H)
            tween(sc, ANIM.TAB, { Position = UDim2.new(0, SIDEBAR_W, 0, HEADER_H + SEARCH_H) })
        end
    end
    for tabName, btn in pairs(tabButtons) do
        if btn then
            if tabName == name then
                btn.BackgroundColor3 = C.RED
                btn.TextColor3 = C.GOLD2
            else
                btn.BackgroundColor3 = C.PANEL2
                btn.TextColor3 = C.TEXT
            end
        end
    end
end

for _, tabName in ipairs(TABS) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 36)
    b.BackgroundColor3 = C.PANEL2
    b.TextColor3 = C.TEXT
    b.Text = tabName
    b.TextSize = 15
    b.Font = Enum.Font.SourceSansBold
    b.Parent = sidebar
    do local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = b end
    tabButtons[tabName] = b
    b.MouseButton1Click:Connect(function()
        if searchBox then searchBox.Text = "" end
        showTab(tabName)
    end)
end
showTab("Combat")

-- ---------- buka / tutup panel (tween 0.35 dtk, Quad, Out) ----------
local function openPanel()
    if panelVisible then return end
    panelVisible = true
    frame.Visible = true
    sidebar.Visible = not minimized
    for tabName, sc in pairs(contentFrames) do
        sc.Visible = (not minimized) and (tabName == currentTab)
    end
    frame.Size = UDim2.new(0, PANEL_W, 0, 0)
    tween(frame, ANIM.PANEL, { Size = panelTargetSize() })
end

local function closePanel()
    if not panelVisible then return end
    panelVisible = false
    local tw = tween(frame, ANIM.PANEL, { Size = UDim2.new(0, PANEL_W, 0, 0) })
    if tw then
        tw.Completed:Connect(function()
            if not panelVisible then frame.Visible = false end
        end)
    else
        frame.Visible = false
    end
end

local function togglePanel()
    if panelVisible then closePanel() else openPanel() end
end

-- ---------- minimize / maximize (tween 0.25 dtk, Quad, Out) ----------
local function applyMinimize()
    sidebar.Visible = not minimized
    for tabName, sc in pairs(contentFrames) do
        sc.Visible = (not minimized) and (tabName == currentTab)
    end
    if panelVisible then
        tween(frame, ANIM.MINIMIZE, { Size = panelTargetSize() })
    end
end

minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    applyMinimize()
end)
floatBtn.MouseButton1Click:Connect(function()
    togglePanel()
end)

if panicBtn then
    panicBtn.MouseButton1Click:Connect(function()
        if panicMode then panicMode() end
        closePanel()
    end)
end

-- ---------- UI builders (tombol konten minimal 34 px) ----------
-- ---------- v1.3: tema warna, gelap/terang, font, grafik, volume ----------
local THEME_COLORS = {
    { gold = Color3.fromRGB(212, 175, 55), red = Color3.fromRGB(198, 40, 40), jade = Color3.fromRGB(46, 125, 107) },
    { gold = Color3.fromRGB(229, 57, 53), red = Color3.fromRGB(229, 57, 53), jade = Color3.fromRGB(255, 120, 120) },
    { gold = Color3.fromRGB(46, 125, 107), red = Color3.fromRGB(46, 125, 107), jade = Color3.fromRGB(120, 220, 190) },
    { gold = Color3.fromRGB(120, 180, 255), red = Color3.fromRGB(80, 140, 255), jade = Color3.fromRGB(160, 220, 255) },
}
applyTheme = function()
    local t = THEME_COLORS[S.themeColor] or THEME_COLORS[1]
    C.GOLD = t.gold
    C.GOLD2 = t.gold
    C.RED = t.red
    C.JADE = t.jade
    pcall(function() title.TextColor3 = t.gold end)
    pcall(function() goldLine.BackgroundColor3 = t.gold end)
    pcall(function() floatBtn.BackgroundColor3 = t.red end)
    pcall(function() watermark.TextColor3 = t.gold end)
end
applyThemeMode = function()
    if S.themeMode == 2 then
        pcall(function()
            frame.BackgroundColor3 = Color3.fromRGB(235, 230, 220)
            sidebar.BackgroundColor3 = Color3.fromRGB(220, 212, 200)
            header.BackgroundColor3 = Color3.fromRGB(245, 240, 230)
            for _, cf in pairs(contentFrames) do cf.BackgroundColor3 = Color3.fromRGB(235, 230, 220) end
            title.TextColor3 = Color3.fromRGB(120, 20, 20)
            statusLabel.TextColor3 = Color3.fromRGB(60, 50, 45)
        end)
    else
        pcall(function()
            frame.BackgroundColor3 = C.BG
            sidebar.BackgroundColor3 = C.PANEL
            header.BackgroundColor3 = Color3.fromRGB(198, 40, 40) -- v1.4 (R2): header tetap merah crimson
            for _, cf in pairs(contentFrames) do cf.BackgroundColor3 = C.BG end
            title.TextColor3 = C.GOLD2
            statusLabel.TextColor3 = C.MUTED
        end)
    end
    pcall(applyTheme)
    if S.themeMode == 2 then -- v1.4 (R2): judul emas tidak terbaca di latar terang
        pcall(function() title.TextColor3 = Color3.fromRGB(120, 20, 20) end)
    end
end
local origTextSizes = {} -- v1.4 (R3): ukuran asli dicatat sekali, supaya idempotent
applyFontSize = function()
    local sizes = { { 12, 11 }, { 14, 13 }, { 16, 15 } }
    local s = sizes[S.fontSize] or sizes[2]
    pcall(function()
        for _, d in ipairs(frame:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                if origTextSizes[d] == nil then origTextSizes[d] = d.TextSize end
                if origTextSizes[d] >= 14 then d.TextSize = s[1] else d.TextSize = s[2] end
            end
        end
    end)
end
applyGraphics = function()
    pcall(function()
        if S.graphicsPreset == 1 then
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            Lighting.GlobalShadows = false
        elseif S.graphicsPreset == 2 then
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level05
        else
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level10
            Lighting.GlobalShadows = true
        end
    end)
end
applyVolume = function()
    pcall(function()
        local gs = UserSettings():GetService("UserGameSettings")
        gs.MasterVolume = S.volume / 100
    end)
end
local lowPolyDisabled = {}
applyLowPoly = function(on)
    pcall(function()
        if on then
            lowPolyDisabled = {}
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("BasePart") then
                    d.Material = Enum.Material.SmoothPlastic
                elseif d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then
                    if d.Enabled then d.Enabled = false table.insert(lowPolyDisabled, d) end
                end
            end
        else
            for _, d in ipairs(lowPolyDisabled) do pcall(function() d.Enabled = true end) end
            lowPolyDisabled = {}
        end
    end)
end
-- v1.4 (M3): SATU fungsi reset untuk SEMUA kunci S (dari tabel DEFAULTS).
-- Dipakai tombol "Reset Config (default)" dan "Reset Semua Setting".
-- Lipatan grup (S.collapsed) sengaja dipertahankan.
local function resetAllSettings()
    pcall(panicMode) -- matikan semua cheat + kembalikan efek samping
    for k, v in pairs(DEFAULTS) do S[k] = v end -- semua kunci, kecuali lipatan grup
    pcall(applySpeedJump)
    pcall(applyCamFOV)
    pcall(applyTheme)
    pcall(applyThemeMode)
    pcall(applyFontSize)
    pcall(applyGraphics)
    pcall(applyVolume)
    pcall(function() setRadarEnabled(false) end)
    pcall(function() setCrosshairEnabled(false) end)
    pcall(setItemESPEnabled)
    if setBgAnimEnabled then pcall(function() setBgAnimEnabled(true) end) end
    pcall(refreshAll)
    if setStatus then setStatus("Semua setting DongHub direset ke default.") end
end

local refreshList = {}
local function registerRefresh(fn)
    table.insert(refreshList, fn)
    return fn
end
refreshAll = function()
    for _, fn in ipairs(refreshList) do pcall(fn) end
    if watermark then watermark.Visible = S.watermark and not S.hideWatermark end
    if fovCircle then updateFOVCircle() end
end

local function corner6(inst)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = inst
    return c
end

-- animasi tekan tombol: warna menggelap 0.15 dtk, lalu kembali 0.15 dtk
local function addPress(btn, baseColor)
    btn.MouseButton1Down:Connect(function()
        tween(btn, ANIM.PRESS, { BackgroundColor3 = Color3.fromRGB(60, 18, 18) })
    end)
    btn.MouseButton1Up:Connect(function()
        tween(btn, ANIM.PRESS, { BackgroundColor3 = baseColor })
    end)
end

local function addLabel(parent, text, color)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -8, 0, 24)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or C.GOLD
    l.TextSize = 14
    l.Font = Enum.Font.SourceSansBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function addToggle(parent, label, get, set, onChange, keywords)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 34)
    b.TextSize = 14
    b.Font = Enum.Font.SourceSansBold
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Parent = parent
    corner6(b)
    local function refresh()
        local on = get()
        b.Text = (on and "[ON]  " or "[OFF] ") .. label
        -- warna toggle beranimasi 0.15 dtk (Quad, Out)
        local target = on and C.ON or C.OFF
        if b.BackgroundColor3 ~= target then
            tween(b, ANIM.PRESS, { BackgroundColor3 = target })
        else
            b.BackgroundColor3 = target
        end
    end
    b.MouseButton1Click:Connect(function()
        set(not get())
        if onChange then pcall(onChange) end
        refresh()
        maybeAutoSave()
    end)
    if REG_CTX then table.insert(FeatureRegistry, {tab = REG_CTX.tab, group = REG_CTX.group, label = label, keys = keywords or "", inst = b}) end
    refresh()
    registerRefresh(refresh)
    return refresh
end

local function addButton(parent, label, fn, color, keywords)
    local base = color or Color3.fromRGB(90, 30, 30)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 34)
    b.TextSize = 14
    b.Font = Enum.Font.SourceSansBold
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = label
    b.BackgroundColor3 = base
    b.Parent = parent
    corner6(b)
    addPress(b, base)
    b.MouseButton1Click:Connect(function() pcall(fn) end)
    if REG_CTX then table.insert(FeatureRegistry, {tab = REG_CTX.tab, group = REG_CTX.group, label = label, keys = keywords or "", inst = b}) end
    return b
end

-- slider mobile-friendly: tombol [-] nilai [+]
local function addSlider(parent, label, min, max, step, get, set, fmt, keywords)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 34)
    row.BackgroundColor3 = C.PANEL2
    row.BorderSizePixel = 0
    row.Parent = parent
    corner6(row)
    local minus = Instance.new("TextButton")
    minus.Size = UDim2.new(0, 34, 0, 34)
    minus.Position = UDim2.new(0, 0, 0, 0)
    minus.BackgroundColor3 = C.RED
    minus.TextColor3 = Color3.new(1, 1, 1)
    minus.Text = "-"
    minus.TextSize = 18
    minus.Font = Enum.Font.SourceSansBold
    minus.Parent = row
    corner6(minus)
    local plus = Instance.new("TextButton")
    plus.Size = UDim2.new(0, 34, 0, 34)
    plus.Position = UDim2.new(1, -34, 0, 0)
    plus.BackgroundColor3 = C.RED
    plus.TextColor3 = Color3.new(1, 1, 1)
    plus.Text = "+"
    plus.TextSize = 18
    plus.Font = Enum.Font.SourceSansBold
    plus.Parent = row
    corner6(plus)
    addPress(minus, C.RED)
    addPress(plus, C.RED)
    local lab = Instance.new("TextLabel")
    lab.Size = UDim2.new(1, -68, 0, 34)
    lab.Position = UDim2.new(0, 34, 0, 0)
    lab.BackgroundTransparency = 1
    lab.TextColor3 = C.TEXT
    lab.TextSize = 13
    lab.Font = Enum.Font.SourceSansBold
    lab.Parent = row
    local function refresh()
        local v = get()
        if fmt then lab.Text = label .. ": " .. fmt(v)
        else lab.Text = label .. ": " .. tostring(v) end
    end
    minus.MouseButton1Click:Connect(function()
        set(clampNum(get() - step, min, max))
        refresh()
        maybeAutoSave()
    end)
    plus.MouseButton1Click:Connect(function()
        set(clampNum(get() + step, min, max))
        refresh()
        maybeAutoSave()
    end)
    if REG_CTX then table.insert(FeatureRegistry, {tab = REG_CTX.tab, group = REG_CTX.group, label = label, keys = keywords or "", inst = row}) end
    refresh()
    registerRefresh(refresh)
    return refresh
end

local function addCycle(parent, label, options, getIdx, setIdx, keywords)
    local base = Color3.fromRGB(90, 30, 30)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 34)
    b.TextSize = 14
    b.Font = Enum.Font.SourceSansBold
    b.TextColor3 = Color3.new(1, 1, 1)
    b.BackgroundColor3 = base
    b.Parent = parent
    corner6(b)
    addPress(b, base)
    local function refresh()
        b.Text = label .. ": " .. options[getIdx()]
    end
    b.MouseButton1Click:Connect(function()
        local n = getIdx() + 1
        if n > #options then n = 1 end
        setIdx(n)
        refresh()
        maybeAutoSave()
    end)
    if REG_CTX then table.insert(FeatureRegistry, {tab = REG_CTX.tab, group = REG_CTX.group, label = label, keys = keywords or "", inst = b}) end
    refresh()
    registerRefresh(refresh)
    return refresh
end

-- ---------- v1.2: Panic Button (darurat, 1 ketuk) ----------
-- Matikan SEMUA cheat + kembalikan setting normal + hapus ESP.
-- Panel disembunyikan oleh pemanggil (closePanel). Tombol DH tetap
-- ada supaya panel bisa dibuka lagi.
panicMode = function()
    S.silentAim = false
    S.aimbot = false
    S.triggerbot = false
    S.killAura = false
    S.hitbox = false
    pcall(restoreHitbox)
    S.espBox = false
    S.espSkeleton = false
    S.espName = false
    S.espHealth = false
    S.espDistance = false
    S.espTracer = false
    S.espChams = false
    S.espArrow = false
    pcall(espClearAll)
    S.fly = false
    pcall(function() setFly(false) end)
    S.speedOn = false
    S.jumpOn = false
    S.infJump = false
    S.noclip = false
    S.bhop = false
    S.antiVoid = false
    S.antiFall = false
    S.clickTP = false
    S.fullbright = false
    pcall(function() setFullbright(false) end)
    S.noFog = false
    pcall(function() setNoFog(false) end)
    S.fpsBoost = false
    S.autoRespawn = false
    S.spectate = false
    pcall(spectateStop)
    S.follow = false
    followTarget = nil
    S.radar = false
    pcall(stopRadar)
    S.espItem = false
    S.espChest = false
    S.espNPC = false
    S.espBoss = false
    pcall(clearItemESP)
    S.crosshair = false
    pcall(function() setCrosshairEnabled(false) end)
    pcall(removeCrosshair)
    pcall(removeAlertText)
    S.autoClick = false
    pcall(stopAutoClick)
    S.bladeParry = false
    S.noRecoil = false
    S.rapidFire = false
    S.autoReload = false
    S.auraCircle = false
    S.hitboxViz = false
    S.autoSprint = false
    S.autoJump = false
    S.walkWater = false
    S.staminaMode = false
    S.antiRagdoll = false
    S.autoFarm = false
    S.zoomUnlock = false
    S.lowPoly = false
    S.batteryMode = false
    S.stealth = false
    S.humanMove = false
    S.hideWatermark = true
    S.walkSpeed = 16
    S.jumpPower = 50
    S.camFOV = 70
    pcall(applySpeedJump)
    pcall(applyCamFOV)
    -- v1.4 (M1): JANGAN Remove() — sembunyikan saja, supaya FOV muncul lagi
    pcall(function() if fovCircle then fovCircle.Visible = false end end)
    if setStatus then setStatus("PANIC: semua cheat MATI, setting normal. Buka lagi via tombol DH.") end
    pcall(refreshAll)
    if watermark then watermark.Visible = false end
end

-- ---------- v1.2: grup lipat + kotak pencarian fitur ----------
local GroupWidgets = {} -- [groupName] = {container=, header=}
local function addGroup(tabFrame, tabName, groupName)
    local headerBtn = Instance.new("TextButton")
    headerBtn.Size = UDim2.new(1, -8, 0, 30)
    headerBtn.BackgroundColor3 = Color3.fromRGB(45, 20, 20)
    headerBtn.TextColor3 = C.GOLD2
    headerBtn.Text = "— " .. groupName .. " —   ▾"
    headerBtn.TextSize = 14
    headerBtn.Font = Enum.Font.SourceSansBold
    headerBtn.Parent = tabFrame
    corner6(headerBtn)
    local container = Instance.new("Frame")
    container.Name = "Group_" .. groupName
    container.Size = UDim2.new(1, 0, 0, 0)
    container.AutomaticSize = Enum.AutomaticSize.Y
    container.BackgroundTransparency = 1
    container.Parent = tabFrame
    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 6)
    lay.Parent = container
    local collapsed = false
    if S.collapsed and S.collapsed[groupName] then collapsed = true end
    container.Visible = not collapsed
    headerBtn.Text = "— " .. groupName .. " —   " .. (collapsed and "▸" or "▾")
    headerBtn.MouseButton1Click:Connect(function()
        local now = not (S.collapsed[groupName] or false)
        S.collapsed[groupName] = now
        container.Visible = not now
        headerBtn.Text = "— " .. groupName .. " —   " .. (now and "▸" or "▾")
        pcall(saveConfig)
    end)
    REG_CTX = { tab = tabName, group = groupName }
    GroupWidgets[groupName] = { container = container, header = headerBtn }
    return container
end

-- Terapkan status lipat dari config (dipanggil init setelah loadConfig,
-- karena grup dibangun sebelum config dimuat)
local function applyCollapsedStates()
    for name, w in pairs(GroupWidgets) do
        local collapsed = S.collapsed and S.collapsed[name] or false
        pcall(function()
            w.container.Visible = not collapsed
            w.header.Text = "— " .. name .. " —   " .. (collapsed and "▸" or "▾")
        end)
    end
end

-- kotak pencarian di atas konten (di bawah header, lebar penuh)
searchBox = Instance.new("TextBox")
searchBox.Name = "DongHubSearch"
searchBox.Size = UDim2.new(1, 0, 0, SEARCH_H)
searchBox.Position = UDim2.new(0, 0, 0, HEADER_H)
searchBox.BackgroundColor3 = C.PANEL2
searchBox.TextColor3 = C.TEXT
searchBox.PlaceholderText = "Cari fitur... (radar, esp, aim, fly, audit, scan)"
searchBox.PlaceholderColor3 = C.MUTED
searchBox.Text = ""
searchBox.TextSize = 14
searchBox.Font = Enum.Font.SourceSans
searchBox.ClearTextOnFocus = false
searchBox.Parent = frame
searchResults = Instance.new("ScrollingFrame")
searchResults.Name = "SearchResults"
searchResults.Size = UDim2.new(1, 0, 0, CONTENT_H)
searchResults.Position = UDim2.new(0, 0, 0, HEADER_H + SEARCH_H)
searchResults.BackgroundTransparency = 1
searchResults.BorderSizePixel = 0
searchResults.ScrollBarThickness = 4
searchResults.ScrollBarImageColor3 = C.GOLD
searchResults.CanvasSize = UDim2.new(0, 0, 0, 0)
searchResults.AutomaticCanvasSize = Enum.AutomaticSize.Y
searchResults.Visible = false
searchResults.Parent = frame
do
    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 6)
    lay.Parent = searchResults
    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.Parent = searchResults
end
local function runSearch(q)
    q = string.lower(q or "")
    q = q:gsub("^%s+", ""):gsub("%s+$", "")
    for _, child in ipairs(searchResults:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
    end
    if q == "" then
        searchResults.Visible = false
        sidebar.Visible = not minimized
        showTab(currentTab)
        return
    end
    sidebar.Visible = false
    for _, sc in pairs(contentFrames) do sc.Visible = false end
    searchResults.Visible = true
    local found = 0
    for _, item in ipairs(FeatureRegistry) do
        local hay = string.lower(item.label .. " " .. item.tab .. " " .. item.group .. " " .. (item.keys or ""))
        if string.find(hay, q, 1, true) then
            found = found + 1
            if found > 30 then break end
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, -8, 0, 34)
            b.BackgroundColor3 = C.PANEL2
            b.TextColor3 = C.TEXT
            b.Text = item.label .. "  —  " .. item.tab .. " / " .. item.group
            b.TextSize = 13
            b.Font = Enum.Font.SourceSansBold
            b.Parent = searchResults
            corner6(b)
            local itab, inst = item.tab, item.inst
            b.MouseButton1Click:Connect(function()
                searchBox.Text = ""
                runSearch("")
                showTab(itab)
                if inst then
                    pcall(function()
                        local orig = inst.BackgroundColor3
                        inst.BackgroundColor3 = C.GOLD
                        task.delay(0.8, function()
                            pcall(function() inst.BackgroundColor3 = orig end)
                            pcall(refreshAll)
                        end)
                    end)
                end
            end)
        end
    end
    if found == 0 then
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, -8, 0, 34)
        l.BackgroundTransparency = 1
        l.Text = "Tidak ada fitur yang cocok dengan '" .. q .. "'."
        l.TextColor3 = C.MUTED
        l.TextSize = 13
        l.Font = Enum.Font.SourceSans
        l.Parent = searchResults
    end
end
track(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    runSearch(searchBox.Text or "")
end))

-- ---------- cleanup total (tombol X) ----------
cleanupAll = function()
    scriptAlive = false -- v1.4 (M2): hentikan 6 loop (Kill Aura, Parry, Auto Clicker, Rapid Fire, Auto Reload, Auto Farm)
    pcall(function() if stopBgAnim then stopBgAnim() end end)
    pcall(function()
        S.fly = false
        setFly(false)
    end)
    pcall(function()
        S.freeCam = false
        setFreeCam(false)
    end)
    pcall(function() spectateStop() end)
    pcall(restoreHitbox)
    pcall(espClearAll)
    if fovCircle then
        pcall(function() fovCircle:Remove() end)
        fovCircle = nil
    end
    pcall(function() setFullbright(false) end)
    pcall(function() setNoFog(false) end)
    pcall(function()
        Camera.FieldOfView = origFOV
        local hum = getHumanoid()
        if hum then
            hum.WalkSpeed = 16
            hum.JumpPower = 50
        end
    end)
    pcall(function()
        if origQuality then settings().Rendering.QualityLevel = origQuality end
    end)
    pcall(function() if stopRadar then stopRadar() end end)
    pcall(function() if clearItemESP then clearItemESP() end end)
    pcall(function() if setCrosshairEnabled then setCrosshairEnabled(false) end end)
    pcall(function() if removeCrosshair then removeCrosshair() end end)
    pcall(function() if removeAlertText then removeAlertText() end end)
    pcall(function() if stopAutoClick then stopAutoClick() end end)
    pcall(function() S.stealth = false S.humanMove = false end)
    disconnectAll()
end

closeBtn.MouseButton1Click:Connect(function()
    cleanupAll()
    pcall(function() gui:Destroy() end)
end)

-- ---------- loading screen (splash DongHub, total intro 1.5 dtk) ----------
local splash = Instance.new("Frame")
splash.Name = "DongHubSplash"
splash.Size = UDim2.new(0, PANEL_W, 0, PANEL_H)
splash.AnchorPoint = Vector2.new(0.5, 0.5)
splash.Position = UDim2.new(0.5, 0, 0.5, 0)
splash.BackgroundColor3 = C.BG
splash.BorderSizePixel = 0
splash.Parent = gui
do
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 12)
    c.Parent = splash
    local s = Instance.new("UIStroke")
    s.Color = C.GOLD
    s.Thickness = 2
    s.Parent = splash
end
-- background splash v1.1 (Video 2, opsional) + glow api/es
local splashBg = nil
pcall(function()
    if hasBg(BG_SPLASH_ID) then
        local img = Instance.new("ImageLabel")
        img.Name = "DongHubSplashBg"
        img.Size = UDim2.new(1, 0, 1, 0)
        img.BackgroundTransparency = 1
        img.Image = BG_SPLASH_ID
        img.ScaleType = Enum.ScaleType.Crop
        img.Parent = splash
        splashBg = img
    end
end)
local splashOverlay = Instance.new("Frame")
splashOverlay.Name = "DongHubSplashOverlay"
splashOverlay.Size = UDim2.new(1, 0, 1, 0)
splashOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
splashOverlay.BackgroundTransparency = 0.35
splashOverlay.BorderSizePixel = 0
splashOverlay.Parent = splash
-- glow kiri merah (api) & kanan biru (es), berdenyut bergantian
local glowL = Instance.new("Frame")
glowL.Name = "GlowApi"
glowL.Size = UDim2.new(0, 280, 1, 0)
glowL.Position = UDim2.new(0, 0, 0, 0)
glowL.BackgroundColor3 = C.RED2
glowL.BackgroundTransparency = 0.75
glowL.BorderSizePixel = 0
glowL.Parent = splash
local glowR = Instance.new("Frame")
glowR.Name = "GlowEs"
glowR.Size = UDim2.new(0, 280, 1, 0)
glowR.Position = UDim2.new(1, -280, 0, 0)
glowR.BackgroundColor3 = Color3.fromRGB(80, 140, 255)
glowR.BackgroundTransparency = 0.75
glowR.BorderSizePixel = 0
glowR.Parent = splash
local logoLabel = Instance.new("TextLabel")
logoLabel.Size = UDim2.new(1, 0, 0, 56)
logoLabel.Position = UDim2.new(0, 0, 0, 120)
logoLabel.BackgroundTransparency = 1
logoLabel.Text = "DongHub"
logoLabel.TextColor3 = C.GOLD2
logoLabel.TextSize = 44
logoLabel.Font = Enum.Font.SourceSansBold
logoLabel.TextTransparency = 1
logoLabel.Parent = splash
local subLabel = Instance.new("TextLabel")
subLabel.Size = UDim2.new(1, 0, 0, 28)
subLabel.Position = UDim2.new(0, 0, 0, 182)
subLabel.BackgroundTransparency = 1
subLabel.Text = "v1.5.2 Private -- by Tiiezhu"
subLabel.TextColor3 = C.RED2
subLabel.TextSize = 16
subLabel.Font = Enum.Font.SourceSansBold
subLabel.TextTransparency = 1
subLabel.Parent = splash
local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 360, 0, 8)
barBg.Position = UDim2.new(0, 100, 0, 280)
barBg.BackgroundColor3 = C.PANEL2
barBg.BorderSizePixel = 0
barBg.Parent = splash
do local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 4) c.Parent = barBg end
local progressBar = Instance.new("Frame")
progressBar.Size = UDim2.new(0, 0, 0, 8)
progressBar.Position = UDim2.new(0, 0, 0, 0)
progressBar.BackgroundColor3 = C.GOLD
progressBar.BorderSizePixel = 0
progressBar.Parent = barBg
do local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 4) c.Parent = progressBar end
local loadLabel = Instance.new("TextLabel")
loadLabel.Size = UDim2.new(1, 0, 0, 20)
loadLabel.Position = UDim2.new(0, 0, 0, 300)
loadLabel.BackgroundTransparency = 1
loadLabel.Text = "Memuat DongHub... (Video 2: pasangan api & es)"
loadLabel.TextColor3 = C.MUTED
loadLabel.TextSize = 13
loadLabel.Font = Enum.Font.SourceSans
loadLabel.Parent = splash

-- splash v1.1: fade logo 0.5 dtk -> progress bar 3.0 dtk (total 3.5 dtk)
-- mode cepat (toggle Settings OFF): bar 1.0 dtk (total 1.5 dtk)
-- -> panel utama muncul dengan tween 0.35 dtk
task.spawn(function()
    tween(logoLabel, ANIM.INTRO_FADE, { TextTransparency = 0 })
    tween(subLabel, ANIM.INTRO_FADE, { TextTransparency = 0 })
    task.wait(ANIM.INTRO_FADE)
    local barDur = S.splashLong and ANIM.INTRO_BAR or ANIM.QUICK_BAR
    tween(progressBar, barDur, { Size = UDim2.new(0, 360, 0, 8) })
    task.wait(barDur)
    pcall(function() splash:Destroy() end)
    openPanel()
end)

-- glow api/es bergantian selama splash masih ada (murah: 2 tween)
task.spawn(function()
    while splash.Parent do
        local a = tween(glowL, 1, { BackgroundTransparency = 0.45 })
        tween(glowR, 1, { BackgroundTransparency = 0.8 })
        if a then pcall(function() a.Completed:Wait() end) else task.wait(1) end
        if not splash.Parent then break end
        local b = tween(glowR, 1, { BackgroundTransparency = 0.45 })
        tween(glowL, 1, { BackgroundTransparency = 0.8 })
        if b then pcall(function() b.Completed:Wait() end) else task.wait(1) end
    end
end)

-- denyut emas header: loop 2.0 dtk per siklus (1.0 redup + 1.0 terang)
task.spawn(function()
    while gui.Parent do
        local t1 = tween(goldLine, ANIM.GOLD_PULSE / 2, { BackgroundTransparency = 0.55 })
        if t1 then pcall(function() t1.Completed:Wait() end) else task.wait(1) end
        if not gui.Parent then break end
        local t2 = tween(goldLine, ANIM.GOLD_PULSE / 2, { BackgroundTransparency = 0 })
        if t2 then pcall(function() t2.Completed:Wait() end) else task.wait(1) end
    end
end)

-- ============================================================
--  ISI TAB (tombol konten minimal 34 px)
-- ============================================================
local COMBAT = contentFrames["Combat"]
local ESP = contentFrames["ESP"]
local MOVE = contentFrames["Movement"]
local PLAYER = contentFrames["Player"]
local TP = contentFrames["Teleport"]
local WORLD = contentFrames["World"]
local SETTING = contentFrames["Settings"]
local AUDIT = contentFrames["Audit"]

-- ---------- Combat ----------
local g1 = addGroup(COMBAT, "Combat", "Aimbot")
addToggle(g1, "Aimbot (kunci target)", function() return S.aimbot end, function(v) S.aimbot = v end, nil, "aimbot aim kunci target lock")
addSlider(g1, "Aim Smoothing", 0.05, 1, 0.05,
    function() return S.aimSmooth end,
    function(v) S.aimSmooth = v end,
    function(v) return string.format("%.2f", v) end, "aim smoothing halus manusiawi")
addSlider(g1, "FOV Aim", 40, 400, 20,
    function() return S.fovSize end, function(v) S.fovSize = v end, nil, "fov aim lingkaran")
addToggle(g1, "Tampilkan Lingkaran FOV", function() return S.fovVisible end, function(v) S.fovVisible = v end, nil, "fov lingkaran tampil")
addCycle(g1, "Bentuk FOV Aimbot", FOV_SHAPES,
    function() return S.fovShape end, function(v) S.fovShape = v end, "fov bentuk lingkaran kotak shape aim")
addToggle(g1, "No Recoil / No Spread", function() return S.noRecoil end, function(v) S.noRecoil = v end, nil, "no recoil spread tembakan lurus recoil")
addCycle(g1, "Prioritas Target", PRIORITIES,
    function() return S.aimPriority end, function(v) S.aimPriority = v end, "prioritas target crosshair hp jarak")
addCycle(g1, "Bagian Target Aimbot", AIM_PARTS,
    function() return S.aimPart end, function(v) S.aimPart = v end, "aim part kepala dada badan head torso random acak")
addSlider(g1, "Max Jarak Aim", 50, 1000, 50,
    function() return S.aimMaxDist end, function(v) S.aimMaxDist = v end, nil, "aim jarak maksimal max distance")

local g2 = addGroup(COMBAT, "Combat", "Silent Aim")
addToggle(g2, "Silent Aim (prediksi gerakan)", function() return S.silentAim end, function(v) S.silentAim = v end, nil, "silent aim prediksi tembak diam")
addLabel(g2, "Silent Aim mengarahkan tembakan", C.MUTED)
addLabel(g2, "game yang memakai mouse-ray.", C.MUTED)

local g3 = addGroup(COMBAT, "Combat", "Kill Aura & Auto")
addToggle(g3, "Hitbox Expander", function() return S.hitbox end, function(v) S.hitbox = v end,
    function() applyHitbox(S.hitbox) end, "hitbox expander besar kepala")
addSlider(g3, "Ukuran Hitbox", 2, 10, 1,
    function() return S.hitboxSize end,
    function(v)
        S.hitboxSize = v
        if S.hitbox then applyHitbox(true) end
    end, nil, "hitbox ukuran size")
addToggle(g3, "Triggerbot (klik otomatis)", function() return S.triggerbot end, function(v) S.triggerbot = v end, nil, "triggerbot klik otomatis auto fire")
addToggle(g3, "Kill Aura (sentuhan, game tertentu)", function() return S.killAura end, function(v) S.killAura = v end, nil, "kill aura sentuhan dekat")
addSlider(g3, "Jarak Kill Aura", 5, 30, 1,
    function() return S.auraRange end, function(v) S.auraRange = v end, nil, "kill aura jarak range")
addToggle(g3, "Auto Clicker / Auto Fire", function() return S.autoClick end, function(v) S.autoClick = v end, nil, "auto clicker click otomatis cps fire")
addSlider(g3, "Kecepatan Klik (CPS)", 1, 20, 1,
    function() return S.autoCPS end, function(v) S.autoCPS = v end, nil, "cps klik per detik click speed")
addToggle(g3, "Auto Parry (Blade Ball)", function() return S.bladeParry end, function(v) S.bladeParry = v end, nil, "auto parry blade ball bola")
addCycle(g3, "Filter Kill Aura", AURA_FILTERS,
    function() return S.auraFilter end, function(v) S.auraFilter = v end, "kill aura filter musuh npc semua")
addToggle(g3, "Lingkaran Kill Aura Terlihat", function() return S.auraCircle end, function(v) S.auraCircle = v end, nil, "kill aura lingkaran terlihat range")
addToggle(g3, "Hitbox Visualizer", function() return S.hitboxViz end, function(v) S.hitboxViz = v end, nil, "hitbox visualizer kotak target aimbot")
addToggle(g3, "Rapid Fire", function() return S.rapidFire end, function(v) S.rapidFire = v end, nil, "rapid fire tembak cepat fire rate")
addToggle(g3, "Auto Reload", function() return S.autoReload end, function(v) S.autoReload = v end, nil, "auto reload isi ulang peluru ammo otomatis")
addLabel(g3, "Catatan: Kill Aura hanya di game", C.MUTED)
addLabel(g3, "yang damage-nya dari sentuhan.", C.MUTED)
addLabel(g3, "Auto Parry hanya di Blade Ball;", C.MUTED)
addLabel(g3, "kalau tidak jalan, nama bola", C.MUTED)
addLabel(g3, "di game itu beda (best-effort).", C.MUTED)

local g4 = addGroup(COMBAT, "Combat", "Crosshair")
addToggle(g4, "Crosshair Custom (tengah layar)", function() return S.crosshair end, function(v) S.crosshair = v end,
    function() setCrosshairEnabled(S.crosshair) end, "crosshair bidikan tengah layar custom")
addCycle(g4, "Warna Crosshair", CROSSHAIR_COLORS,
    function() return S.crosshairColor end, function(v) S.crosshairColor = v end, "crosshair warna color emas merah giok")
addToggle(g4, "Hitmarker (tanda X saat kena)", function() return S.hitmarker end, function(v) S.hitmarker = v end, nil, "hitmarker tanda kena hit x")

-- ---------- ESP ----------
local g5 = addGroup(ESP, "ESP", "ESP Pemain")
addToggle(g5, "Box ESP", function() return S.espBox end, function(v) S.espBox = v end, nil, "esp box kotak pemain")
addToggle(g5, "Skeleton ESP (emas)", function() return S.espSkeleton end, function(v) S.espSkeleton = v end, nil, "esp skeleton tulang emas")
addToggle(g5, "Nama Pemain", function() return S.espName end, function(v) S.espName = v end, nil, "esp nama name pemain")
addToggle(g5, "Health Bar", function() return S.espHealth end, function(v) S.espHealth = v end, nil, "esp health bar darah hp")
addToggle(g5, "Jarak (meter)", function() return S.espDistance end, function(v) S.espDistance = v end, nil, "esp jarak distance meter")
addToggle(g5, "Tracer (garis dari bawah)", function() return S.espTracer end, function(v) S.espTracer = v end, nil, "esp tracer garis line")
addToggle(g5, "Chams / Highlight", function() return S.espChams end, function(v) S.espChams = v end, nil, "esp chams highlight glow")
addToggle(g5, "Panah Off-Screen", function() return S.espArrow end, function(v) S.espArrow = v end, nil, "esp panah offscreen arrow luar layar")
addToggle(g5, "Team Check (abaikan teman)", function() return S.espTeamCheck end, function(v) S.espTeamCheck = v end, nil, "esp team check teman tim")
addLabel(g5, "Warna: musuh merah, teman giok,", C.MUTED)
addLabel(g5, "skeleton & FOV emas DongHub.", C.MUTED)

local g6 = addGroup(ESP, "ESP", "ESP Item & Dunia")
addToggle(g6, "ESP Item (buah / koin / gem)", function() return S.espItem end, function(v) S.espItem = v end,
    function() setItemESPEnabled() end, "esp item buah fruit koin coin gem")
addToggle(g6, "ESP Peti (chest / crate)", function() return S.espChest end, function(v) S.espChest = v end,
    function() setItemESPEnabled() end, "esp peti chest crate kotak harta")
addToggle(g6, "ESP NPC", function() return S.espNPC end, function(v) S.espNPC = v end,
    function() setItemESPEnabled() end, "esp npc karakter non pemain")
addToggle(g6, "ESP Boss", function() return S.espBoss end, function(v) S.espBoss = v end,
    function() setItemESPEnabled() end, "esp boss bos besar")
addLabel(g6, "Scan nama objek di dunia (maks 50).", C.MUTED)
addLabel(g6, "Kalau game tidak punya objeknya,", C.MUTED)
addLabel(g6, "tidak ada yang muncul — normal.", C.MUTED)

local g7 = addGroup(ESP, "ESP", "Peringatan")
addToggle(g7, "Notifikasi Musuh Dekat", function() return S.enemyAlert end, function(v) S.enemyAlert = v end, nil, "peringatan musuh dekat alert enemy near notifikasi")
addSlider(g7, "Jarak Peringatan", 10, 200, 10,
    function() return S.alertDist end, function(v) S.alertDist = v end, nil, "peringatan jarak alert distance")
addLabel(g7, "Beri tahu saat musuh masuk jarak", C.MUTED)
addLabel(g7, "yang dipilih (maks 1x per 5 detik).", C.MUTED)

-- ---------- Movement ----------
local g8 = addGroup(MOVE, "Movement", "Terbang & Gerak")
addToggle(g8, "Fly (CFrame halus)", function() return S.fly end, function(v) S.fly = v end,
    function() setFly(S.fly) end, "fly terbang cframe")
addSlider(g8, "Kecepatan Fly", 10, 150, 10,
    function() return S.flySpeed end, function(v) S.flySpeed = v end, nil, "fly kecepatan speed terbang")
addCycle(g8, "Mode Fly", FLY_MODES,
    function() return S.flyMode end, function(v) S.flyMode = v end, "fly mode cframe velocity terbang")
addToggle(g8, "Walk on Water + Swim Speed", function() return S.walkWater end, function(v) S.walkWater = v end, nil, "walk on water jalan air berenang swim")
addSlider(g8, "Swim Speed", 16, 100, 4,
    function() return S.swimSpeed end, function(v) S.swimSpeed = v end, nil, "swim speed berenang cepat air")

local g9 = addGroup(MOVE, "Movement", "Kecepatan")
addToggle(g9, "Speed Hack", function() return S.speedOn end, function(v) S.speedOn = v end,
    function() applySpeedJump() end, "speed hack cepat lari walkspeed")
addSlider(g9, "WalkSpeed", 16, 200, 4,
    function() return S.walkSpeed end,
    function(v)
        S.walkSpeed = v
        applySpeedJump()
    end, nil, "walkspeed lari cepat speed")
addToggle(g9, "Jump Power", function() return S.jumpOn end, function(v) S.jumpOn = v end,
    function() applySpeedJump() end, "jump power lompat tinggi")
addSlider(g9, "JumpPower", 50, 300, 10,
    function() return S.jumpPower end,
    function(v)
        S.jumpPower = v
        applySpeedJump()
    end, nil, "jumppower lompat jump")
addToggle(g9, "Infinite Jump", function() return S.infJump end, function(v) S.infJump = v end, nil, "infinite jump lompat terus")
addToggle(g9, "Bhop (lompat otomatis)", function() return S.bhop end, function(v) S.bhop = v end, nil, "bhop bunny hop lompat otomatis")
addCycle(g9, "Speed Preset", SPEED_PRESETS,
    function() return S.speedPreset end,
    function(v) S.speedPreset = v S.walkSpeed = SPEED_VALUES[v] S.speedOn = true applySpeedJump() pcall(refreshAll) end, "speed preset jalan lari super cepat")
addCycle(g9, "Jump Preset", JUMP_PRESETS,
    function() return S.jumpPreset end,
    function(v) S.jumpPreset = v S.jumpPower = JUMP_VALUES[v] S.jumpOn = true applySpeedJump() pcall(refreshAll) end, "jump preset normal tinggi super lompat")
addButton(g9, "Reset WalkSpeed / JumpPower", function()
    S.walkSpeed = 16
    S.jumpPower = 50
    S.speedOn = false
    S.jumpOn = false
    applySpeedJump()
    refreshAll()
    setStatus("WalkSpeed & JumpPower direset ke normal.")
end, nil, "reset walkspeed jumppower normal")
addToggle(g9, "Auto Sprint", function() return S.autoSprint end, function(v) S.autoSprint = v end, nil, "auto sprint lari otomatis")
addToggle(g9, "Auto Jump", function() return S.autoJump end, function(v) S.autoJump = v end, nil, "auto jump lompat otomatis")
addButton(g9, "Dash / Blink (cooldown 2 dtk)", function() doDash() end, nil, "dash blink lompat cepat depan")
addToggle(g9, "Stamina Mode", function() return S.staminaMode end, function(v) S.staminaMode = v end, nil, "stamina mode lari terus capek energy")
addToggle(g9, "Anti Ragdoll", function() return S.antiRagdoll end, function(v) S.antiRagdoll = v end, nil, "anti ragdoll jatuh tergeletak ledakan")

local g10 = addGroup(MOVE, "Movement", "Anti-Jatuh")
addToggle(g10, "NoClip (tembus dinding)", function() return S.noclip end, function(v) S.noclip = v end, nil, "noclip tembus dinding wall")
addToggle(g10, "Anti-Void (Y < -50 kembali)", function() return S.antiVoid end, function(v) S.antiVoid = v end, nil, "anti void jatuh bawah")
addToggle(g10, "Anti-Fall Damage", function() return S.antiFall end, function(v) S.antiFall = v end, nil, "anti fall damage jatuh")

-- ---------- Player ----------
local g11 = addGroup(PLAYER, "Player", "Visual")
addToggle(g11, "Fullbright (terang)", function() return S.fullbright end, function(v) S.fullbright = v end,
    function() setFullbright(S.fullbright) end, "fullbright terang gelap visual")
addToggle(g11, "No Fog (hilangkan kabut)", function() return S.noFog end, function(v) S.noFog = v end,
    function() setNoFog(S.noFog) end, "no fog kabut hilang visual")
addSlider(g11, "Camera FOV", 50, 120, 5,
    function() return S.camFOV end,
    function(v)
        S.camFOV = v
        applyCamFOV()
    end, nil, "camera fov sudut pandang visual")

local g12 = addGroup(PLAYER, "Player", "Performa")
addToggle(g12, "Anti-AFK", function() return S.antiAFK end, function(v) S.antiAFK = v end, nil, "anti afk diam")
addToggle(g12, "FPS Boost (satu arah)", function() return S.fpsBoost end, function(v) S.fpsBoost = v end,
    function()
        if S.fpsBoost then applyFPSBoost(true) end
    end, "fps boost ringan grafis performa")
addToggle(g12, "Auto Respawn", function() return S.autoRespawn end, function(v) S.autoRespawn = v end, nil, "auto respawn hidup lagi")

local g12b = addGroup(PLAYER, "Player", "Auto")
addToggle(g12b, "Auto Farm Universal", function() return S.autoFarm end, function(v) S.autoFarm = v end, nil, "auto farm universal kumpul item koin otomatis")
addSlider(g12b, "Radius Farm", 10, 100, 5,
    function() return S.farmRadius end, function(v) S.farmRadius = v end, nil, "farm radius jarak kumpul")
addLabel(g12b, "Best-effort: hanya item yang", C.MUTED)
addLabel(g12b, "bisa disentuh client. Koin", C.MUTED)
addLabel(g12b, "server-side tidak bisa.", C.MUTED)

local g14 = addGroup(PLAYER, "Player", "Anti-Deteksi (Stealth)")
addLabel(g14, "Stealth MENGURANGI risiko,", C.GOLD)
addLabel(g14, "bukan anti-ban 100%. Tidak ada", C.GOLD)
addLabel(g14, "bypass permanen. Byfron = Delta.", C.GOLD)
addLabel(g14, "Jangan Fly/Speed/Teleport besar", C.MUTED)
addLabel(g14, "di map dengan anti-cheat ketat.", C.MUTED)
addToggle(g14, "Stealth Mode (mode aman)", function() return S.stealth end, function(v) S.stealth = v end,
    function() setStealth(S.stealth) end, "stealth mode aman anti deteksi sembunyi")
addToggle(g14, "Gerakan Manusiawi", function() return S.humanMove end, function(v) S.humanMove = v end, nil, "gerakan manusiawi human jalan bertahap natural")
addToggle(g14, "Sembunyikan Watermark", function() return S.hideWatermark end, function(v) S.hideWatermark = v end, nil, "sembunyikan watermark hide")
addButton(g14, "PANIC! Matikan Semua Cheat", function()
    if panicMode then panicMode() end
    closePanel()
    setStatus("PANIC: semua cheat MATI. Buka lagi via tombol DH.")
end, Color3.fromRGB(180, 20, 20), "panic darurat matikan semua off emergency")
addLabel(g14, "Panic: sembunyikan panel + mati-", C.MUTED)
addLabel(g14, "kan semua cheat + kembalikan", C.MUTED)
addLabel(g14, "setting ke normal (1 ketuk).", C.MUTED)
addLabel(g14, "Tombol darurat (!) juga ada di", C.MUTED)
addLabel(g14, "header panel, sebelah tombol X.", C.MUTED)

-- ---------- Teleport ----------
local g15 = addGroup(TP, "Teleport", "Pemain")
addLabel(g15, "Pilih pemain di daftar di bawah untuk teleport.", C.MUTED)
local playerSearchText = ""
local playerSearchBox = Instance.new("TextBox")
playerSearchBox.Size = UDim2.new(1, -8, 0, 34)
playerSearchBox.BackgroundColor3 = C.PANEL2
playerSearchBox.TextColor3 = C.TEXT
playerSearchBox.PlaceholderText = "Cari nama pemain..."
playerSearchBox.PlaceholderColor3 = C.MUTED
playerSearchBox.Text = ""
playerSearchBox.TextSize = 14
playerSearchBox.Font = Enum.Font.SourceSans
playerSearchBox.ClearTextOnFocus = false
playerSearchBox.Parent = g15
corner6(playerSearchBox)
track(playerSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    playerSearchText = playerSearchBox.Text or ""
    if updatePlayerList then updatePlayerList() end
end))

local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, -8, 0, 180)
playerListFrame.BackgroundTransparency = 1
playerListFrame.Parent = g15
do
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 4)
    l.Parent = playerListFrame
end

updatePlayerList = function()
    for _, child in ipairs(playerListFrame:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
    end
    local q = string.lower(playerSearchText or "")
    local count = 0
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and (q == "" or string.find(string.lower(plr.Name), q, 1, true)
            or string.find(string.lower(plr.DisplayName), q, 1, true)) then
            count = count + 1
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, 0, 0, 34)
            b.BackgroundColor3 = C.PANEL2
            b.TextColor3 = C.TEXT
            b.Text = "Teleport: " .. plr.DisplayName .. " (@" .. plr.Name .. ")"
            b.TextSize = 13
            b.Font = Enum.Font.SourceSansBold
            b.Parent = playerListFrame
            corner6(b)
            b.MouseButton1Click:Connect(function() tpToPlayer(plr) end)
        end
    end
    if count == 0 then
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, 0, 0, 34)
        l.BackgroundTransparency = 1
        l.Text = "Tidak ada pemain yang cocok."
        l.TextColor3 = C.MUTED
        l.TextSize = 13
        l.Font = Enum.Font.SourceSans
        l.Parent = playerListFrame
    end
end

addButton(g15, "Refresh Daftar Pemain", function()
    updatePlayerList()
    setStatus("Daftar pemain diperbarui.")
end, nil, "refresh daftar pemain teleport")
addToggle(g15, "Click Teleport (klik = pindah)", function() return S.clickTP end, function(v) S.clickTP = v end, nil, "click teleport klik pindah")

local g16 = addGroup(TP, "Teleport", "Lokasi Tersimpan")
for i = 1, 5 do
    local idx = i
    addButton(g16, "Simpan Slot " .. tostring(idx), function() saveSlot(idx) end, nil, "simpan slot lokasi save")
    addButton(g16, "Teleport ke Slot " .. tostring(idx), function() loadSlot(idx) end, nil, "teleport slot lokasi load")
end

local g17 = addGroup(TP, "Teleport", "Riwayat")
addLabel(g17, "Riwayat teleport terakhir (otomatis terisi).", C.MUTED)
local historyFrame = Instance.new("Frame")
historyFrame.Size = UDim2.new(1, -8, 0, 120)
historyFrame.BackgroundTransparency = 1
historyFrame.Parent = g17
do
    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 4)
    l.Parent = historyFrame
end
local function refreshHistory()
    for _, child in ipairs(historyFrame:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
    end
    local hTitle = Instance.new("TextLabel")
    hTitle.Size = UDim2.new(1, 0, 0, 24)
    hTitle.BackgroundTransparency = 1
    hTitle.Text = "Riwayat Teleport (5 terakhir):"
    hTitle.TextColor3 = C.GOLD
    hTitle.TextSize = 14
    hTitle.Font = Enum.Font.SourceSansBold
    hTitle.TextXAlignment = Enum.TextXAlignment.Left
    hTitle.Parent = historyFrame
    if #tpHistory == 0 then
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, 0, 0, 34)
        l.BackgroundTransparency = 1
        l.Text = "Belum ada teleport."
        l.TextColor3 = C.MUTED
        l.TextSize = 13
        l.Font = Enum.Font.SourceSans
        l.Parent = historyFrame
    end
    for _, h in ipairs(tpHistory) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 34)
        b.BackgroundColor3 = C.PANEL2
        b.TextColor3 = C.TEXT
        b.Text = "Kembali: " .. h.name
        b.TextSize = 13
        b.Font = Enum.Font.SourceSansBold
        b.Parent = historyFrame
        corner6(b)
        local pos = h.pos
        b.MouseButton1Click:Connect(function() tpTo(pos) end)
    end
end
addButton(g17, "Hapus Riwayat Teleport", function()
    for i = #tpHistory, 1, -1 do table.remove(tpHistory, i) end
    pcall(refreshHistory)
    setStatus("Riwayat teleport dihapus.")
end, nil, "hapus riwayat teleport hapus history")
-- riwayat diperbarui tiap kali daftar pemain diperbarui
local _oldUpdatePlayerList = updatePlayerList
updatePlayerList = function()
    _oldUpdatePlayerList()
    refreshHistory()
end

-- ---------- World ----------
local g18 = addGroup(WORLD, "World", "Kamera & Spectate")
addToggle(g18, "Free Cam (WASD + Q/E, PC)", function() return S.freeCam end, function(v) S.freeCam = v end,
    function() setFreeCam(S.freeCam) end, "free cam kamera bebas")
addToggle(g18, "Spectate Pemain", function() return S.spectate end, function(v) S.spectate = v end,
    function()
        if S.spectate then
            spectateIdx = 0
            spectateApply()
        else
            spectateStop()
        end
    end, "spectate lihat pemain")
addButton(g18, "Spectate: Pemain Berikutnya", function()
    if S.spectate then spectateApply() end
end, nil, "spectate berikutnya next pemain")
addButton(g18, "Follow: Pemain Terdekat", function()
    local best = pickNearestPlayer()
    if best then setStatus("Follow: " .. best.Name) else setStatus("Follow: tidak ada pemain lain.") end
end, nil, "follow ikuti pemain terdekat")
addToggle(g18, "Follow Pemain", function() return S.follow end, function(v) S.follow = v end,
    function(v)
        if v then -- v1.4 (R12): toggle ON langsung pilih pemain terdekat
            local best = pickNearestPlayer()
            if best and setStatus then setStatus("Follow: " .. best.Name) end
        end
    end, "follow ikuti pemain")
addSlider(g18, "Jarak Follow", 3, 30, 1,
    function() return S.followDist end, function(v) S.followDist = v end, nil, "follow jarak ikuti pemain distance")
addToggle(g18, "Zoom Unlock", function() return S.zoomUnlock end, function(v) S.zoomUnlock = v end,
    function() applyCamFOV() end, "zoom unlock kamera jauh max zoom")
addSlider(g18, "Max Zoom Kamera", 100, 1000, 50,
    function() return S.zoomMax end,
    function(v) S.zoomMax = v applyCamFOV() end, nil, "zoom maksimal kamera max distance")

local g19 = addGroup(WORLD, "World", "Server")
addButton(g19, "Server Hop (pindah server)", function()
    setStatus("Server Hop: mencari server...")
    task.spawn(serverHop)
end, nil, "server hop pindah server")
addButton(g19, "Rejoin (masuk ulang game)", function()
    setStatus("Rejoin...")
    rejoin()
end, nil, "rejoin masuk ulang game")
addToggle(g19, "Auto Rejoin (maks 3x)", function() return S.autoRejoin end, function(v) S.autoRejoin = v end, nil, "auto rejoin otomatis masuk ulang kick disconnect")
local serverInfo = Instance.new("TextLabel")
serverInfo.Size = UDim2.new(1, -8, 0, 66)
serverInfo.BackgroundColor3 = C.PANEL2
serverInfo.TextColor3 = C.TEXT
serverInfo.TextSize = 13
serverInfo.Font = Enum.Font.SourceSans
serverInfo.TextWrapped = true
serverInfo.Text = "Server: memuat..."
serverInfo.Parent = g19
corner6(serverInfo)

local g20 = addGroup(WORLD, "World", "Radar")
addToggle(g20, "Radar Minimap 360°", function() return S.radar end, function(v) S.radar = v end,
    function() setRadarEnabled(S.radar) end, "radar minimap peta musuh 360")
addSlider(g20, "Jarak Radar", 50, 500, 25,
    function() return S.radarRange end, function(v) S.radarRange = v end, nil, "radar jarak range")
addSlider(g20, "Zoom Radar", 0.5, 3, 0.5,
    function() return S.radarZoom end, function(v) S.radarZoom = v end,
    function(v) return string.format("%.1fx", v) end, "radar zoom perbesar")
addLabel(g20, "Radar di pojok kanan bawah, bisa", C.MUTED)
addLabel(g20, "di-drag. Merah = musuh, giok =", C.MUTED)
addLabel(g20, "teman, emas di tengah = kamu.", C.MUTED)

local g20b = addGroup(WORLD, "World", "Lingkungan Dunia")
addCycle(g20b, "Waktu Dunia (jam)", { "00:00", "06:00", "12:00", "14:00", "18:00", "24:00" },
    function()
        if S.timeCycle == 0 then return 1
        elseif S.timeCycle == 6 then return 2
        elseif S.timeCycle == 12 then return 3
        elseif S.timeCycle == 14 then return 4
        elseif S.timeCycle == 18 then return 5
        else return 6 end
    end,
    function(v)
        local map = { 0, 6, 12, 14, 18, 24 }
        S.timeCycle = map[v]
        pcall(function() Lighting.ClockTime = S.timeCycle end)
    end, "waktu dunia jam siang malam time")
addLabel(g20b, "Ubah jam dunia di client (visual saja).", C.MUTED)

-- ============================================================
--  v1.5 PRIVATE: Tab Audit / Map Guard (alat audit defensif)
--  HANYA untuk map dengan izin developer-nya. Hanya Tiiezhu +
--  orang yang dia pilih yang memakai script ini.
--  TIDAK memasang backdoor. TIDAK ada loadstring/HttpGet baru.
--  Scan sekali per klik (throttle 2 dtk, cache dipakai bila
--  klik berulang dalam 2 dtk). Semua pcall; gagal = diam +
--  status jujur. JUJUR: Source script server TIDAK bisa dibaca
--  dari client — audit penuh butuh akses developer/tester.
-- ============================================================
local AUDIT_SUSPECT_SRC = { "loadstring", "require", "httpget", "httppost", "getgenv", "gethui", "setmetatable" }
local AUDIT_SUSPECT_NAME = { "backdoor", "virus", "inject", "hidden", "secret", "exploit", "malware" }
local AUDIT_GENERIC_REMOTE = { "remote", "event", "remoteevent", "admin", "give", "backdoor", "test", "123", "a", "x" }
local auditResults = {} -- baris teks hasil scan terakhir (maks 50)
local auditSummary = { scripts = 0, remotes = 0, flags = 0, unreadable = 0 }
local auditCache = nil -- {at = tick, data = {...}}
local auditResultLabel = nil
local auditSummaryLabel = nil

local function auditHasWord(hay, words)
    local low = string.lower(hay or "")
    for _, w in ipairs(words) do
        if string.find(low, w, 1, true) then return w end
    end
    return nil
end

local function auditFullName(inst)
    local ok, name = pcall(function() return inst:GetFullName() end)
    if ok and name and name ~= "" then return name end
    return inst.Name or "?"
end

-- Satu pass GetDescendants(): kumpulkan script + remote + flag.
-- Dipakai ulang oleh ketiga tombol scan (cache 2 dtk, M5 v1.4).
local function auditCollect()
    local now = tick()
    if auditCache and (now - auditCache.at) < 2 then return auditCache.data end
    local data = { scripts = {}, remotes = {}, flags = {}, unreadable = 0 }
    local nameCount = {}
    local function noteRemote(inst)
        table.insert(data.remotes, inst)
        local low = string.lower(inst.Name or "")
        for _, g in ipairs(AUDIT_GENERIC_REMOTE) do
            if low == g then
                table.insert(data.flags, "REMOTE GENERIK (" .. inst.Name .. "): " .. auditFullName(inst))
                break
            end
        end
    end
    local function noteScript(inst, checkParent)
        table.insert(data.scripts, inst)
        local nm = inst.Name or ""
        nameCount[nm] = (nameCount[nm] or 0) + 1
        local badName = auditHasWord(nm, AUDIT_SUSPECT_NAME)
        if badName then
            table.insert(data.flags, "NAMA MENCURIGAKAN (" .. badName .. "): " .. auditFullName(inst))
        end
        if checkParent then
            local par = inst.Parent
            if par and par:IsA("BasePart") then
                table.insert(data.flags, "SCRIPT DI DALAM PART: " .. auditFullName(inst))
            end
        end
        local srcOk, src = pcall(function() return inst.Source end)
        if srcOk and type(src) == "string" and src ~= "" then
            local badSrc = auditHasWord(src, AUDIT_SUSPECT_SRC)
            if badSrc then
                table.insert(data.flags, "SOURCE MENCURIGAKAN (" .. badSrc .. "): " .. auditFullName(inst))
            end
        else
            data.unreadable = data.unreadable + 1
        end
    end
    local ok, desc = pcall(function() return workspace:GetDescendants() end)
    if ok and desc then
        for _, inst in ipairs(desc) do
            local cls = inst.ClassName
            if cls == "Script" or cls == "LocalScript" or cls == "ModuleScript" then
                noteScript(inst, true)
            elseif cls == "RemoteEvent" or cls == "RemoteFunction" then
                noteRemote(inst)
            end
        end
    end
    local ok2, rs = pcall(function() return game:GetService("ReplicatedStorage"):GetDescendants() end)
    if ok2 and rs then
        for _, inst in ipairs(rs) do
            local cls = inst.ClassName
            if cls == "Script" or cls == "LocalScript" or cls == "ModuleScript" then
                noteScript(inst, false)
            elseif cls == "RemoteEvent" or cls == "RemoteFunction" then
                noteRemote(inst)
            end
        end
    end
    for nm, c in pairs(nameCount) do
        if c > 1 and nm ~= "" then
            table.insert(data.flags, "NAMA SCRIPT GANDA (" .. nm .. " x" .. tostring(c) .. ")")
        end
    end
    auditCache = { at = now, data = data }
    return data
end

local function auditRender(lines, summaryText)
    auditResults = lines
    if auditSummaryLabel then
        auditSummaryLabel.Text = summaryText or ""
    end
    if auditResultLabel then
        local shown = {}
        for i = 1, math.min(#lines, 50) do shown[i] = lines[i] end
        auditResultLabel.Text = table.concat(shown, "\n")
    end
end

local function auditScanScripts()
    local data = auditCollect()
    auditSummary.scripts = #data.scripts
    auditSummary.remotes = #data.remotes
    auditSummary.flags = #data.flags
    auditSummary.unreadable = data.unreadable
    local lines = {}
    lines[1] = "Script: " .. tostring(#data.scripts) .. " | Remote: " .. tostring(#data.remotes)
        .. " | Flag: " .. tostring(#data.flags)
        .. " | Source tak terbaca: " .. tostring(data.unreadable)
    for _, f in ipairs(data.flags) do table.insert(lines, "! " .. f) end
    for _, inst in ipairs(data.scripts) do
        if #lines >= 50 then break end
        table.insert(lines, inst.ClassName .. ": " .. auditFullName(inst))
    end
    auditRender(lines, "Scan Map selesai: " .. tostring(#data.scripts) .. " script, "
        .. tostring(#data.flags) .. " flag. Source server tidak bisa dibaca dari client.")
    if setStatus then setStatus("Audit: Scan Map selesai — " .. tostring(#data.scripts) .. " script, " .. tostring(#data.flags) .. " flag.") end
end

local function auditScanBackdoor()
    local data = auditCollect()
    auditSummary.scripts = #data.scripts
    auditSummary.remotes = #data.remotes
    auditSummary.flags = #data.flags
    auditSummary.unreadable = data.unreadable
    local lines = {}
    lines[1] = "Backdoor: " .. tostring(#data.flags) .. " flag dari "
        .. tostring(#data.scripts) .. " script + " .. tostring(#data.remotes) .. " remote."
    if #data.flags == 0 then
        lines[2] = "Tidak ditemukan — bukan berarti 100% bersih."
        lines[3] = "Source server tidak bisa dibaca dari client;"
        lines[4] = "audit penuh butuh akses developer/tester."
    else
        for _, f in ipairs(data.flags) do
            if #lines >= 50 then break end
            table.insert(lines, "! " .. f)
        end
    end
    auditRender(lines, "Cari Backdoor selesai: " .. tostring(#data.flags) .. " flag.")
    if setStatus then setStatus("Audit: Cari Backdoor selesai — " .. tostring(#data.flags) .. " flag.") end
end

local function auditScanRemote()
    local data = auditCollect()
    auditSummary.scripts = #data.scripts
    auditSummary.remotes = #data.remotes
    auditSummary.flags = #data.flags
    auditSummary.unreadable = data.unreadable
    local lines = {}
    lines[1] = "Remote: " .. tostring(#data.remotes) .. " (ReplicatedStorage + Workspace)."
    for _, inst in ipairs(data.remotes) do
        if #lines >= 50 then break end
        table.insert(lines, inst.ClassName .. ": " .. auditFullName(inst))
    end
    if #data.remotes == 0 then lines[2] = "Tidak ada RemoteEvent/RemoteFunction ditemukan." end
    auditRender(lines, "Scan Remote selesai: " .. tostring(#data.remotes) .. " remote.")
    if setStatus then setStatus("Audit: Scan Remote selesai — " .. tostring(#data.remotes) .. " remote.") end
end

local function auditCopyReport()
    local data = auditCache and auditCache.data or nil
    local report = {}
    table.insert(report, "DongHub v1.5.2 Private — Laporan Audit Map Guard")
    table.insert(report, "Game: " .. tostring(game.PlaceId) .. " | JobId: " .. tostring(game.JobId):sub(1, 8))
    table.insert(report, "Total Script: " .. tostring(auditSummary.scripts))
    table.insert(report, "Total Remote: " .. tostring(auditSummary.remotes))
    table.insert(report, "Jumlah Flag: " .. tostring(auditSummary.flags))
    table.insert(report, "Source tak terbaca (client): " .. tostring(auditSummary.unreadable))
    table.insert(report, "Catatan: audit dari client tidak bisa baca Source server; bukan jaminan 100% bersih. Hanya pakai dengan izin developer map.")
    if data then
        for i, f in ipairs(data.flags) do
            if i > 10 then break end
            table.insert(report, "Flag: " .. f)
        end
    end
    local text = table.concat(report, "\n")
    local ok = false
    if typeof(setclipboard) == "function" then
        ok = pcall(setclipboard, text)
    end
    if setStatus then
        setStatus(ok and "Laporan disalin ke clipboard." or "Salin laporan: executor ini tidak dukung setclipboard.")
    end
end

local function auditClearResults()
    auditResults = {}
    auditCache = nil
    auditSummary = { scripts = 0, remotes = 0, flags = 0, unreadable = 0 }
    auditRender({ "Belum ada hasil scan. Tekan Scan Map / Cari Backdoor / Scan Remote." },
        "Hasil scan dikosongkan.")
    if setStatus then setStatus("Audit: hasil scan dihapus.") end
end

-- ---------- Audit ----------
local g26 = addGroup(AUDIT, "Audit", "Scan Script")
addButton(g26, "Scan Map (Script Scanner)", function() auditScanScripts() end, C.JADE, "scan map script scanner audit guard pindai")
addLabel(g26, "Scan sekali per klik, bukan", C.MUTED)
addLabel(g26, "tiap frame. Source server", C.MUTED)
addLabel(g26, "tidak bisa dibaca dari client.", C.MUTED)

local g27 = addGroup(AUDIT, "Audit", "Deteksi Backdoor")
addButton(g27, "Cari Backdoor", function() auditScanBackdoor() end, C.JADE, "cari backdoor deteksi audit guard map")
addLabel(g27, "Flag = mencurigakan, bukan", C.MUTED)
addLabel(g27, "bukti. Tidak ada flag bukan", C.MUTED)
addLabel(g27, "berarti 100% bersih.", C.MUTED)

local g28 = addGroup(AUDIT, "Audit", "Remote")
addButton(g28, "Scan Remote (Event/Function)", function() auditScanRemote() end, C.JADE, "scan remote event function audit guard")
addLabel(g28, "Remote di ReplicatedStorage", C.MUTED)
addLabel(g28, "+ Workspace.", C.MUTED)

local g29 = addGroup(AUDIT, "Audit", "Laporan")
addButton(g29, "Salin Laporan", function() auditCopyReport() end, C.JADE, "salin laporan copy audit hasil report")
addButton(g29, "Hapus Hasil Scan", function() auditClearResults() end, nil, "hapus hasil scan clear audit kosong")
auditSummaryLabel = Instance.new("TextLabel")
auditSummaryLabel.Size = UDim2.new(1, -8, 0, 40)
auditSummaryLabel.BackgroundColor3 = C.PANEL2
auditSummaryLabel.TextColor3 = C.TEXT
auditSummaryLabel.TextSize = 13
auditSummaryLabel.Font = Enum.Font.SourceSans
auditSummaryLabel.TextWrapped = true
auditSummaryLabel.TextXAlignment = Enum.TextXAlignment.Left
auditSummaryLabel.Text = "Belum ada hasil scan."
auditSummaryLabel.Parent = g29
corner6(auditSummaryLabel)
local auditScroll = Instance.new("ScrollingFrame")
auditScroll.Size = UDim2.new(1, -8, 0, 170)
auditScroll.BackgroundColor3 = C.PANEL2
auditScroll.BorderSizePixel = 0
auditScroll.ScrollBarThickness = 4
auditScroll.ScrollBarImageColor3 = C.GOLD
auditScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
auditScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
auditScroll.Parent = g29
corner6(auditScroll)
auditResultLabel = Instance.new("TextLabel")
auditResultLabel.Size = UDim2.new(1, -4, 0, 0)
auditResultLabel.AutomaticSize = Enum.AutomaticSize.Y
auditResultLabel.BackgroundTransparency = 1
auditResultLabel.TextColor3 = C.TEXT
auditResultLabel.TextSize = 12
auditResultLabel.Font = Enum.Font.SourceSans
auditResultLabel.TextWrapped = true
auditResultLabel.TextXAlignment = Enum.TextXAlignment.Left
auditResultLabel.TextYAlignment = Enum.TextYAlignment.Top
auditResultLabel.Text = "Belum ada hasil scan. Tekan Scan Map / Cari Backdoor / Scan Remote."
auditResultLabel.Parent = auditScroll
addLabel(g29, "HANYA pakai dengan izin", C.MUTED)
addLabel(g29, "developer map-nya.", C.MUTED)

-- ---------- Settings ----------
local g21 = addGroup(SETTING, "Settings", "Tampilan & Animasi")
addToggle(g21, "Watermark DongHub (pojok kanan)", function() return S.watermark end, function(v) S.watermark = v end, nil, "watermark tampil logo")
addToggle(g21, "Animasi Background (huruf jatuh)", function() return S.bgAnim end, function(v) S.bgAnim = v end,
    function() if setBgAnimEnabled then setBgAnimEnabled(S.bgAnim) end end, "animasi background huruf jatuh")
addToggle(g21, "Splash 3.5 detik (Video 2)", function() return S.splashLong end, function(v) S.splashLong = v end, nil, "splash loading detik intro")
addCycle(g21, "Tema Warna Custom", THEME_NAMES,
    function() return S.themeColor end, function(v) S.themeColor = v pcall(applyTheme) end, "tema warna custom donghua emas merah jade biru")
addCycle(g21, "Mode Gelap / Terang Panel", THEME_MODES,
    function() return S.themeMode end, function(v) S.themeMode = v pcall(applyThemeMode) end, "mode gelap terang panel dark light tema")
addCycle(g21, "Ukuran Font Panel", FONT_SIZES,
    function() return S.fontSize end, function(v) S.fontSize = v pcall(applyFontSize) end, "ukuran font panel kecil sedang besar text size")
addCycle(g21, "Preset Grafik", GRAPHICS_PRESETS,
    function() return S.graphicsPreset end, function(v) S.graphicsPreset = v pcall(applyGraphics) end, "preset grafik low medium high kualitas")
addToggle(g21, "Hapus Tekstur / Low Poly", function() return S.lowPoly end, function(v) S.lowPoly = v end,
    function() applyLowPoly(S.lowPoly) end, "hapus tekstur low poly ringan fps")
addToggle(g21, "Mode Hemat Baterai", function() return S.batteryMode end, function(v) S.batteryMode = v end,
    function()
        if S.batteryMode then
            pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
            if setBgAnimEnabled then setBgAnimEnabled(false) end
        else
            pcall(applyGraphics)
            if setBgAnimEnabled then setBgAnimEnabled(S.bgAnim) end
        end
    end, "hemat baterai battery low fps")
addSlider(g21, "Volume Suara", 0, 100, 5,
    function() return S.volume end,
    function(v) S.volume = v applyVolume() end, nil, "volume suara sound game")
addCycle(g21, "Animasi Emote", EMOTE_NAMES,
    function() return S.emoteId end, function(v) S.emoteId = v end, "emote animasi wave dance point laugh cheer")
addButton(g21, "Putar Emote", function() playEmote() end, C.JADE, "putar emote main animasi play")

local g22 = addGroup(SETTING, "Settings", "Profil Config")
addLabel(g22, "3 profil: PvP / Santai / Farming.", C.MUTED)
addLabel(g22, "Simpan dulu, lalu muat 1 ketuk.", C.MUTED)
for i = 1, 3 do
    local idx = i
    local pname = PROFILE_NAMES[idx]
    addButton(g22, "Simpan Profil " .. pname, function() saveProfile(idx) end, C.JADE, "profil simpan save " .. string.lower(pname))
    addButton(g22, "Muat Profil " .. pname, function() loadProfile(idx) end, C.JADE, "profil muat load " .. string.lower(pname))
    addButton(g22, "Hapus Profil " .. pname, function() deleteProfile(idx) end, nil, "profil hapus delete " .. string.lower(pname))
end

local g22b = addGroup(SETTING, "Settings", "Deteksi Game")
addButton(g22b, "Deteksi Game (Game Detector)", function() detectGame() end, C.JADE, "game detector deteksi game placeid")
addButton(g22b, "Aktifkan Modul Game Ini", function() activateGameModule() end, C.JADE, "modul game blox fruits blade ball aktif")
addLabel(g22b, "Info game muncul di bar status.", C.MUTED)
addLabel(g22b, "Modul per-game best-effort: kalau", C.MUTED)
addLabel(g22b, "objeknya tidak ditemukan, modul", C.MUTED)
addLabel(g22b, "mati sendiri + beri tahu kamu.", C.MUTED)

local g23 = addGroup(SETTING, "Settings", "Keybind")
addCycle(g23, "Tombol Buka/Tutup Panel", KEYBINDS,
    function() return S.openKey end, function(v) S.openKey = v end, "keybind tombol buka tutup panel keyboard")
addLabel(g23, "PC: pakai keybind di atas.", C.MUTED)
addLabel(g23, "HP: tombol DH di layar.", C.MUTED)

local g24 = addGroup(SETTING, "Settings", "Info")
addToggle(g24, "FPS + Ping di Watermark", function() return S.watermarkStats end, function(v) S.watermarkStats = v end, nil, "fps ping watermark statistik")
addLabel(g24, "Keamanan: pakai AKUN CADANGAN,", C.MUTED)
addLabel(g24, "bukan akun utama. Tes dulu di", C.MUTED)
addLabel(g24, "private server / map sepi.", C.MUTED)
addLabel(g24, "Stealth ada di tab Player.", C.MUTED)
addLabel(g24, "DongHub v1.5.2 Private -- by Tiiezhu", C.GOLD)
addLabel(g24, "Tema Donghua: merah, emas, giok.", C.MUTED)
addLabel(g24, "Grup bisa dilipat (ketuk header).", C.MUTED)
addLabel(g24, "Cari fitur di kotak atas panel.", C.MUTED)
local g25 = addGroup(SETTING, "Settings", "Panel & Config")
addToggle(g25, "Kunci Posisi Panel", function() return S.panelLock end, function(v) S.panelLock = v end,
    function() pcall(function() frame.Draggable = not S.panelLock end) end, "kunci posisi panel lock drag")
addToggle(g25, "Auto Save Config", function() return S.autoSave end, function(v) S.autoSave = v end, nil, "auto save config simpan otomatis")
addLabel(g25, "— Config File —", C.GOLD)
addButton(g25, "Simpan Config", function() saveConfig() end, C.JADE, "simpan config save")
addButton(g25, "Muat Config", function()
    if loadConfig() then
        refreshAll()
        setStatus("Config DongHub dimuat.")
    else
        setStatus("Tidak ada config tersimpan.")
    end
end, C.JADE, "muat config load")
addButton(g25, "Reset Config (default)", function()
    -- v1.4 (M3): satu jalur reset yang sama dengan "Reset Semua Setting"
    if resetAllSettings then resetAllSettings() end
end, C.RED, "reset config default")
addLabel(g25, "— Reset Semua —", C.GOLD)
addButton(g25, "Reset Semua Setting", function()
    if resetAllSettings then resetAllSettings() end
    setStatus("Semua setting DongHub direset ke default.")
end, C.RED, "reset semua setting default awal")
addLabel(g25, "Reset mengembalikan semua", C.MUTED)
addLabel(g25, "semua kunci setting ke default.", C.MUTED)
REG_CTX = nil

-- ============================================================
--  LOOP UTAMA + INIT
-- ============================================================
local fpsCount = 0
local fpsValue = 0

track(RunService.RenderStepped:Connect(function()
    fpsCount = fpsCount + 1
    pcall(updateESP)
    pcall(updateFOVCircle)
    pcall(updateCrosshair)
    pcall(updateAuraCircle)
    pcall(updateHitboxViz)
    pcall(updateRadar)
    pcall(updateItemESP)
    pcall(aimStep)
    pcall(triggerStep)
end))

track(RunService.Heartbeat:Connect(function(dt)
    pcall(function() movementStep(dt) end)
    pcall(freeCamStep, dt)
    pcall(followStep)
end))

track(UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == KEYCODES[S.openKey] or input.KeyCode == Enum.KeyCode.RightShift then
        togglePanel()
    end
end))

track(Players.PlayerAdded:Connect(function()
    task.wait(1)
    if updatePlayerList then updatePlayerList() end
end))

track(LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    rejoinAttempts = 0
    S.fly = false
    setFly(false)
    applySpeedJump()
    setupAutoRespawn(char)
    refreshAll()
end))

-- info server tiap 1 detik + FPS
task.spawn(function()
    while gui.Parent do
        fpsValue = fpsCount
        fpsCount = 0
        pcall(function()
            local ping = 0
            local okPing, item = pcall(function()
                return Stats.Network.ServerStatsItem["Data Ping"]
            end)
            if okPing and item then ping = math.floor(item:GetValue() or 0) end
            serverInfo.Text = "Pemain: " .. tostring(#Players:GetPlayers())
                .. "  |  Ping: " .. tostring(ping) .. " ms"
                .. "  |  FPS: " .. tostring(fpsValue)
                .. "\nGame: " .. tostring(game.PlaceId)
                .. "  |  JobId: " .. tostring(game.JobId):sub(1, 8) .. "..."
            if S.watermarkStats and watermark then
                watermark.Text = "DongHub v1.5.2 Private | FPS: " .. tostring(fpsValue) .. " | Ping: " .. tostring(ping) .. " ms"
            elseif watermark then
                watermark.Text = "DongHub v1.5.2 Private -- by Tiiezhu"
            end
        end)
        pcall(checkEnemyAlert)
        task.wait(1)
    end
end)

-- init: muat config lama, terapkan efek samping, isi daftar pemain
do
    local hadConfig = loadConfig()
    pcall(function() applyCollapsedStates() end)
    if S.fly then setFly(true) end
    if S.fullbright then setFullbright(true) end
    if S.noFog then setNoFog(true) end
    if S.hitbox then applyHitbox(true) end
    applyCamFOV()
    applySpeedJump()
    pcall(applyTheme)
    pcall(applyThemeMode)
    pcall(applyFontSize)
    pcall(applyGraphics)
    pcall(applyVolume)
    if S.lowPoly then applyLowPoly(true) end
    if getCharacter() then setupAutoRespawn(getCharacter()) end
    killAuraLoop()
    pcall(detectGame)
    pcall(armAutoRejoin)
    pcall(autoClickLoop)
    pcall(bladeBallParryLoop)
    pcall(rapidFireLoop)
    pcall(autoReloadLoop)
    pcall(autoFarmLoop)
    if S.radar then pcall(function() setRadarEnabled(true) end) end
    if S.crosshair then pcall(function() setCrosshairEnabled(true) end) end
    if setBgAnimEnabled then setBgAnimEnabled(S.bgAnim) end
    updatePlayerList()
    refreshAll()
    if hadConfig then setStatus("DongHub v1.5.2 Private aktif. Config lama dimuat.") end
end

print("[DongHub] v1.5.2 Private by Tiiezhu aktif. Panel: tombol DH / keybind.")
