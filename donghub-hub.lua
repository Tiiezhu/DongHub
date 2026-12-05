-- DongHub Hub Loader v1.0 — by Tiiezhu
-- Satu inti, modul berubah per map.
--
-- CARA KERJA:
-- 1. Muat inti DongHub (donghub.lua v1.5.2) — aim, ESP, movement,
--    teleport, Audit, whitelist, semua yang universal. Selalu dimuat.
-- 2. Cek game.PlaceId, lalu muat modul map itu SAJA dari folder modules/
--    di repo yang sama. Map lain TIDAK dimuat, jadi panel tetap ringan.
-- 3. Kalau modul map itu belum ada (404), dilewati diam-diam (pcall),
--    inti DongHub tetap jalan normal.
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

local function loadUrl(url)
    local ok, fn = pcall(function()
        return loadstring(game:HttpGet(url))
    end)
    if ok and fn then
        pcall(fn)
        return true
    end
    return false
end

-- 1. Inti DongHub (wajib, selalu dimuat)
loadUrl(BASE .. "donghub.lua")

-- 2. Modul per map (hanya yang cocok dengan PlaceId saat ini)
local MODULES = {
    -- Blox Fruits (Sea 1 / 2 / 3)
    [2753915549] = "bloxfruits",
    [4442272183] = "bloxfruits",
    [7449423635] = "bloxfruits",
    -- Blade Ball
    [13772394625] = "bladeball",
}

local mod = MODULES[game.PlaceId]
if mod then
    loadUrl(BASE .. "modules/" .. mod .. ".lua")
end
