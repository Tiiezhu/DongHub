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

Catatan jujur: fitur Blox Fruits (Fruit ESP) dan Blade Ball (Auto Parry)
saat ini sudah ada di dalam inti DongHub v1.5.2 (Game Detector,
best-effort). File modul di folder ini dibuat saat ada fitur map yang
cukup besar untuk dipisah — sampai saat itu, hub tetap jalan hanya
dengan intinya.

## Tambah map baru

1. Buat file `modules/<nama>.lua` (Lua biasa, jalan setelah inti dimuat).
2. Tambah satu baris `PlaceId -> "nama"` di tabel `MODULES`
   di `donghub-hub.lua`.
3. Push ke GitHub. Tidak perlu ganti loadstring — hub mengambil
   modul baru itu otomatis saat Execute di map tersebut.
