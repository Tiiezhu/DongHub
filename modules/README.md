# DongHub — Modul Per Map

Folder ini berisi modul khusus map untuk DongHub Hub Loader (`donghub-hub.lua`).

## Cara kerja

- Hub Loader selalu memuat inti `donghub.lua` dulu (aim, ESP, movement,
  teleport, Audit, whitelist — semua yang universal).
- Lalu hub cek `game.PlaceId` dan memuat **satu** file modul dari folder
  ini yang cocok. Map lain tidak dimuat, jadi panel tetap ringan.
- Kalau modulnya belum ada (404), dilewati diam-diam, inti tetap jalan.

## Modul yang sudah terdaftar di hub

| Map | PlaceId | File |
|---|---|---|
| Blox Fruits | 2753915549, 4442272183, 7449423635 | `bloxfruits.lua` |
| Blade Ball | 13772394625 | `bladeball.lua` |
| Kehidupan Kampung Nelayan | 129481103505596 | `kampungnelayan.lua` |

Catatan jujur: fitur Blox Fruits (Fruit ESP) dan Blade Ball (Auto Parry)
saat ini sudah ada di dalam inti DongHub v1.6.0 (Game Detector,
best-effort); file modul keduanya belum dibuat, hub melewati 404-nya
diam-diam. Modul pertama yang file-nya benar-benar ada adalah
Kampung Nelayan di bawah ini.

## Modul Kehidupan Kampung Nelayan (`kampungnelayan.lua`)

Game simulasi memancing/berkebun/berdagang/rumah rakit oleh
Native Southerner (PlaceId 129481103505596). Panel kecil sendiri
300x360 di kanan layar (inti tetap di tengah), whitelist sama
dengan inti, bisa digeser/diminimize/ditutup (tombol float "KN").

Fitur: Auto Mancing (equip + aktivasi tool rod/pancing/fishing,
picu prompt tarik/reel, slider jeda), Auto Jual (teleport ke titik
pasar/market/shop/jual terdekat + picu prompt, tombol sekali jalan
+ toggle berkala + slider interval), Teleport Lokasi (daftar tombol
dari hasil pindai nama objek nyata + Pindai Ulang), ESP Ikan &
Titik Penting (BillboardGui nama + jarak), Auto Panen/Kumpul
(collectible sentuh dalam radius slider), Info hidup (PlaceId,
pemain, ping, FPS).

**Catatan jujur best-effort:** internal game (nama RemoteEvent,
nama objek, struktur GUI) tidak diketahui dari luar. Modul menebak
dari nama objek/prompt/tool di client, semua `pcall`, dan status
panel bilang terus terang bila sesuatu TIDAK KETEMU. Belum teruji
di dalam game — bila ada yang tidak ketemu, laporkan teks statusnya
supaya kata kuncinya bisa disesuaikan dari nama objek aslinya.

## Tambah map baru

1. Buat file `modules/<nama>.lua` (Lua biasa, jalan setelah inti dimuat).
2. Tambah satu baris `PlaceId -> "nama"` di tabel `MODULES`
   di `donghub-hub.lua`.
3. Push ke GitHub. Tidak perlu ganti loadstring — hub mengambil
   modul baru itu otomatis saat Execute di map tersebut.
