-- DongHub Hub Loader v1.2 — by Tiiezhu
-- Satu inti, modul berubah per map.
--
-- CARA KERJA:
-- 1. Muat inti DongHub (donghub.lua v1.6.0) — aim, ESP, movement,
--    teleport, Audit, whitelist, semua yang universal. Selalu dimuat.
-- 2. Cek game.PlaceId, lalu muat modul map itu SAJA dari folder modules/
--    di repo yang sama. Map lain TIDAK dimuat, jadi panel tetap ringan.
-- 3. Kalau modul map itu belum ada (404), dilewati diam-diam (pcall),
--    inti DongHub tetap jalan normal.
--
-- v1.2: modul pertama yang file-nya benar-benar ada —
-- Kehidupan Kampung Nelayan (PlaceId 129481103505596,
-- modules/kampungnelayan.lua, best-effort). Komentar inti
-- diperbarui ke v1.6.0. Logika loader tidak berubah.
--
-- v1.1: kalau inti GAGAL dimuat (HttpGet/loadstring error), tampilkan
-- notifikasi + print error, jangan diam saja. Sebelum v1.1 kegagalan
-- ditelan pcall tanpa pesan, jadi panel tidak muncul tanpa penjelasan.
--
-- CARA PAKAI (Delta): tempel 1 baris ini, Execute:
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/Tiiezhu/DongHub/main/donghub-hub.lua"))()
--
-- Pindah map? Execute ulang loadstring yang sama di map baru,
-- modulnya ganti sendiri. Loadstring lama (donghub.lua langsung)
-- tetap bisa dipakai, tapi tanpa modul map.
--
-- TAMBAH MAP BARU: buat file modules/<nama>.lua di repo, lalu tambah
-- satu baris PlaceId -> "nama" di tabel MODULES di bawah ini.

local BASE = "https://raw.githubusercontent.com/Tiiezhu/DongHub/main/"

local function notify(title, text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 5,
        })
    end)
end

local function loadUrl(url, silent)
    local ok, fnOrErr = pcall(function()
        return loadstring(game:HttpGet(url))
    end)
    if not ok then
        if not silent then
            warn("[DongHub Hub] HttpGet/loadstring gagal: " .. tostring(fnOrErr))
            notify("DongHub", "Gagal ambil file: " .. tostring(fnOrErr))
        end
        return false
    end
    if not fnOrErr then
        if not silent then
            warn("[DongHub Hub] loadstring gagal (syntax?): " .. url)
            notify("DongHub", "Gagal parse file dari GitHub.")
        end
        return false
    end
    local runOk, runErr = pcall(fnOrErr)
    if not runOk and not silent then
        warn("[DongHub Hub] Error saat jalan: " .. tostring(runErr))
        notify("DongHub", "Error saat jalan: " .. tostring(runErr))
    end
    return runOk
end

-- 1. Inti DongHub (wajib, selalu dimuat)
local coreOk = loadUrl(BASE .. "donghub.lua", false)
if not coreOk then
    notify("DongHub", "Inti gagal dimuat. Cek internet / Delta / whitelist.")
    return
end

-- 2. Modul per map (hanya yang cocok dengan PlaceId saat ini)
local MODULES = {
    -- Blox Fruits (Sea 1 / 2 / 3)
    [2753915549] = "bloxfruits",
    [4442272183] = "bloxfruits",
    [7449423635] = "bloxfruits",
    -- Blade Ball
    [13772394625] = "bladeball",
    -- Kehidupan Kampung Nelayan
    [129481103505596] = "kampungnelayan",
}

local mod = MODULES[game.PlaceId]
if mod then
    loadUrl(BASE .. "modules/" .. mod .. ".lua", true)
end
