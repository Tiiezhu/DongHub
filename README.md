# DongHub v1.6.0 Private — by Tiiezhu

Universal Roblox script (Luau) untuk Delta (Android). UI custom buatan
sendiri, **tanpa library eksternal** (tanpa Rayfield), tanpa loadstring URL,
tanpa key system, tanpa Discord/webhook. Satu file, sepenuhnya offline.

Nama "DongHub" diambil dari **Donghua Hub**. Branding DongHub tampil di
judul panel, loading screen, dan watermark.

File: `donghub.lua` — v1.6.0: **206.744 byte, 4.926 baris**, luaparse OK +
checker register OK (lihat di bawah).
Backup: `donghub-v1.5.5.lua` (188.822 byte, 4.573 baris, md5
`1bc509e2548d46a3bb393562808f2a62`), `donghub-v1.5.4.lua` (188.298 byte, 4.565 baris, md5
`28efc0a73ff5c816db550510314897cc`), `donghub-v1.5.3.lua` (183.609 byte, 4.456 baris, md5
`a4ee127c7b4fa098db99f17bf8be6ae5`), `donghub-v1.5.2.lua` (180.741 byte,
4.425 baris, md5 `a773d6e10a0e41898155ea7d80604c43`), `donghub-v1.5.1.lua`
(179.656 byte, 4.404 baris), `donghub-v1.5.lua` (177.774 byte, 4.356 baris),
`donghub-v1.4.lua` (165.085 byte, 4.077 baris), `donghub-v1.3.lua`,
`donghub-v1.2.lua`, `donghub-v1.1.lua`, `donghub-v1.0.lua`.
Laporan audit: `AUDIT-v1.3.md`. Checker register: `check-registers.js`.

## Modul Kehidupan Kampung Nelayan (Hub v1.2, 2026-12-14)

Game dari link share user teridentifikasi: **Kehidupan Kampung
Nelayan** oleh Native Southerner, PlaceId **129481103505596**,
simulasi memancing dari rakit, perahu ke laut, jual hasil tangkapan
di pasar, berkebun, berdagang, perbesar rumah rakit. Modulnya
`modules/kampungnelayan.lua`, terdaftar di Hub Loader v1.2 — modul
pertama yang file-nya benar-benar ada (modul Blox Fruits + Blade
Ball menyusul, lihat seksi di bawah).

Panel modul kecil 300x360 di **kanan layar** (panel inti tetap di
tengah), whitelist sama, bisa digeser/diminimize (tombol float
"KN")/ditutup. Fitur: Auto Mancing (equip + aktivasi tool
rod/pancing/fishing + picu prompt tarik/reel, slider jeda), Auto
Jual (teleport ke titik pasar/market/shop/jual terdekat + picu
prompt; tombol sekali jalan + toggle berkala + slider interval),
Teleport Lokasi (tombol dari hasil pindai nama objek nyata +
Pindai Ulang), ESP Ikan & Titik Penting (nama + jarak), Auto
Panen/Kumpul (collectible sentuh, radius slider), Info hidup
(PlaceId, pemain, ping, FPS).

**Jujur best-effort:** internal game (nama RemoteEvent, nama objek,
struktur GUI) tidak diketahui dari luar, jadi modul menebak dari
nama objek/prompt/tool di client, semua `pcall`. Yang tidak ketemu
dibilang terus terang di status panel, tidak diam. Belum teruji di
dalam game.

**Tes Delta:** masuk game Kehidupan Kampung Nelayan, Execute
loadstring hub **di dalam game itu** —
`loadstring(game:HttpGet("https://raw.githubusercontent.com/Tiiezhu/DongHub/main/donghub-hub.lua"))()`
— panel inti muncul seperti biasa + panel modul "Kampung Nelayan"
di kanan. Tes: Auto Mancing dekat air menghadap air, Auto Jual
Sekarang, daftar Teleport Lokasi (Pindai Ulang bila kosong), ESP,
Auto Panen di kebun. **Laporkan teks status panel** bila ada yang
TIDAK KETEMU supaya kata kuncinya Mommy sesuaikan dari nama objek
aslinya.

## Modul Blox Fruits + Blade Ball (2026-12-16)

Dua modul yang sudah lama terdaftar di hub sekarang file-nya
benar-benar ada: `modules/bloxfruits.lua` (Sea 1 2753915549 /
Sea 2 4442272183 / Sea 3 7449423635) dan `modules/bladeball.lua`
(13772394625). Hub tidak diubah, loadstring tetap sama. Panel
modul kecil 300x360 di **kanan layar**, whitelist sama, bisa
digeser/diminimize (tombol float "BF" / "BB")/ditutup.

**Blox Fruits:** ESP Buah (fruit/buah, nama + jarak, maks 60),
Teleport ke Buah Terdekat, Auto Farm NPC/Mob (radius slider
20–500, melayang di atas target + aktivasi tool, slider jeda),
Auto Quest Prompt (tombol + toggle tiap 3 dtk), Teleport Lokasi
(hasil pindai nama pulau/lokasi + Pindai Ulang), Info hidup
(Sea, pemain, ping, FPS).

**Blade Ball:** Auto Parry (bola ball/bola menuju karakter →
aktivasi tool sword/blade/katana/parry dan/atau klik simulasi;
slider jarak + jeda; status bola + total parry), ESP Bola
(nama + jarak + kecepatan, merah saat dekat), Peringatan Bola
Dekat (slider radius), Auto Equip Pedang, Info hidup. Timing
parry tergantung ping, bisa meleset.

**Jujur best-effort:** internal kedua game tidak diketahui dari
luar, modul menebak dari nama objek/prompt/tool di client, semua
`pcall`, yang tidak ketemu dibilang terus terang di status
panel. Uang/item/level server-side tidak bisa dibuat. Belum
teruji di dalam game.

**Tes Delta:** Execute loadstring hub **di dalam game-nya** —
`loadstring(game:HttpGet("https://raw.githubusercontent.com/Tiiezhu/DongHub/main/donghub-hub.lua"))()`
— panel inti + panel modul di kanan. Blox Fruits: nyalakan ESP
Buah, Teleport ke Buah Terdekat, Auto Farm dekat NPC. Blade
Ball: **private server + akun cadangan dulu**, nyalakan Auto
Parry + ESP Bola, atur jarak parry dari statusnya. **Laporkan
teks status panel** bila ada yang TIDAK KETEMU supaya kata
kuncinya Mommy sesuaikan dari nama objek aslinya.

## v1.6.0 Private — 4 Perbaikan Laporan Live User (2026-12-14)

Laporan user: (1) gambar background masih kosong, (2) fitur terlalu
banyak — minta grup bisa dipilih (dropdown) + hapus tidak perlu /
duplikat, (3) tambah Fling / WalkFling semacamnya, (4) Auto Farm
Universal tidak berfungsi.

### 1. Gambar background kosong — DIPERBAIKI (rbxthumb)

Akar masalah: `84316271658711` (panel) dan `96770221028022` (splash)
adalah ID **Decal** (AssetTypeId 13, terverifikasi di API Roblox,
creator aysaradiluamrabka, thumbnail Completed), sedangkan
`ImageLabel.Image` butuh ID **Image** — ID Decal di ImageLabel tampil
kosong. ID Image-nya tidak bisa diambil dari API publik
(assetdelivery butuh autentikasi). Perbaikan: kedua tempat (background
panel + splash) kini memakai format thumbnail yang bekerja untuk
Decal di ImageLabel:

- Panel: `rbxthumb://type=Asset&id=84316271658711&w=512&h=512`
- Splash: `rbxthumb://type=Asset&id=96770221028022&w=512&h=512`

ID Decal asli disimpan sebagai konstanta terpisah
(`BG_PANEL_DECAL_ID` / `BG_SPLASH_DECAL_ID`). Bila nanti dapat ID
Image aslinya, cukup ganti `BG_PANEL_ID` / `BG_SPLASH_ID` menjadi
`rbxassetid://<id image>`. Overlay gelap + huruf jatuh tetap.
**Tes Delta:** Execute loadstring — splash harus menampilkan gambar
pasangan api & es, panel gambar pendekar tinta di belakang konten.

### 2. Dropdown pemilih grup + hapus duplikat

Di atas area konten tiap tab ada tombol **"Grup: <nama> ▾"**. Ketuk
untuk membuka daftar grup tab itu; pilih satu → hanya grup itu yang
tampil, grup lain sembunyi. Default grup pertama tiap tab. Sidebar
tab tetap (bisa di-scroll sejak v1.5.4). Sub-grup di dalam grup tetap
bisa dilipat. **Pencarian tetap bekerja:** hasil pencarian yang
diketuk otomatis memilih tab + grup tujuannya di dropdown dan membuka
lipatan grup/sub-grup, jadi kontrolnya benar-benar terlihat lalu
berkedip emas seperti sebelumnya. Area konten berkurang 42px
tingginya untuk bar dropdown; panel tetap 560x380.

**Dihapus (hanya duplikat sejati):**

- Tombol **"Reset Config (default)"** (Settings / Panel & Config) —
  handler-nya sama persis dengan **"Reset Semua Setting"** (keduanya
  memanggil `H.resetAllSettings()`). Yang dipertahankan: "Reset Semua
  Setting". Tidak ada kunci state yang yatim (tombol reset tidak
  punya kunci `S.*` sendiri).

Kandidat lain diperiksa handler-nya dan **dipertahankan** karena
fungsinya ternyata beda: FPS Boost (satu arah: bayangan + kualitas +
terrain + decal/particle) vs Preset Grafik (kualitas + bayangan,
bisa naik-turun) vs Hapus Tekstur/Low Poly (material + particle,
bisa dikembalikan); Zoom Unlock (jarak zoom kamera) vs Camera FOV
(sudut pandang); Speed/Jump Preset (jalan pintas nilai tetap) vs
slider WalkSpeed/JumpPower (nilai bebas); Triggerbot (klik saat
bidikan kena musuh) vs Auto Clicker (klik terus-menerus CPS) vs
Rapid Fire (`Tool:Activate()`); Follow (karakter mengikuti) vs
Spectate (kamera melihat). Kalau ragu, dipertahankan.

**Tes Delta:** buka tab Combat — hanya grup Aimbot yang tampil;
ketuk dropdown "Grup: Aimbot ▾", pilih Kill Aura & Auto — hanya grup
itu yang tampil. Cari "radar" di kotak pencarian, ketuk hasilnya —
tab World + grup Radar harus terpilih otomatis. Cari "reset" — yang
muncul Reset Semua Setting + Reset WalkSpeed/JumpPower (Reset Config
sudah tidak ada).

### 3. Fling / WalkFling / Anti-Fling (grup baru Combat/Fling)

- **Fling (putar badan, pentalkan)** — HumanoidRootPart berputar
  kencang (`BodyAngularVelocity`); pemain yang tersentuh karakter
  terpental oleh fisika tabrakan.
- **WalkFling (fling sambil jalan)** — putaran lebih pelan, dipakai
  sambil jalan menabrak pemain.
- **Anti-Fling (best-effort)** — rem kecepatan linear/angular
  ekstrem supaya tidak gampang terpental orang lain. Bukan jaminan:
  fisika server/game tetap menentukan.
- **Fling ke Pemain Terdekat** (tombol) — pindah ke dekat pemain
  terdekat lalu Fling ON.

Semua `pcall`, jalan tiap Heartbeat, berhenti bersih saat toggle OFF,
Panic, Reset, dan Close. Terdaftar di pencarian (fling, walkfling,
pental, lempar) dan tersimpan di config/profil seperti toggle lain.
**Jujur:** fling tergantung fisika game dan bisa terdeteksi
anti-cheat server — pakai akun cadangan, tes di private server dulu.
**Tes Delta:** tab Combat → dropdown pilih grup Fling → nyalakan
Fling, dekati pemain lain sampai tersentuh; matikan toggle, putaran
harus berhenti. WalkFling sambil jalan menabrak. Anti-Fling saat ada
yang mencoba mem-fling kamu.

### 4. Auto Farm Universal — DIPERBAIKI

Akar masalah lama: hanya BasePart bernama mengandung
coin/gem/item/fruit/buah dalam radius, hanya `firetouchinterest`
tanpa bergerak ke item — di kebanyakan game tidak menemukan apa-apa,
terasa mati. Sekarang:

- **Deteksi lebih kuat:** BasePart yang punya anak `TouchTransmitter`
  (tanda collectible sentuh) **atau** nama mengandung kata kunci yang
  diperluas (coin, gem, item, fruit, buah, cash, money, gold, drop,
  orb, crystal, token, candy, egg, heart, star, chest, loot, reward,
  pickup, shard, essence, soul, beli, yen, fragment), termasuk part
  di dalam Model yang namanya cocok.
- **Saringan:** part raksasa (sisi terpanjang > 30 stud, misal
  lantai/dinding), badan pemain/NPC (Model ber-Humanoid), karakter
  sendiri, dan part tanpa `CanTouch` dilewati.
- **Bergerak ke item:** teleport ke item terdekat (maks 5 per scan;
  1 per scan bila Gerakan Manusiawi ON karena jalan bertahap itu
  async) lalu sentuh (`firetouchinterest` bila executor mendukung).
  Jujur: bila Gerakan Manusiawi ON, sentuhan bisa terpicu sebelum
  sampai di item — best-effort.
- **Umpan balik status:** label di grup Player/Auto + bar status
  panel menampilkan berapa item ditemukan/disentuh (total), atau
  "tidak ada item di sekitar" supaya jelas loop-nya jalan.
- Scan tetap 1x/detik (throttle), berhenti bersih saat toggle
  OFF/Close. Slider Radius Farm kini maks 500 (dulu 100).

Koin/item yang disimpan server-side tetap tidak bisa diambil script
client mana pun. **Tes Delta:** tab Player → dropdown pilih grup Auto
→ nyalakan Auto Farm Universal di map yang ada collectible sentuh;
label status harus berubah (ditemukan/disentuh atau tidak ada item).
Naikkan Radius Farm bila item jauh.

### Verifikasi v1.6.0

luaparse OK; checker register peak live 172 (<190, tidak ada baris
>200); semua function <190; 0 referensi telanjang. Kontrol (grep
`H.add*`, termasuk 1 definisi tiap builder): toggle 67→70
(+3 Fling), tombol 27→27 (−1 Reset Config duplikat, +1 Fling ke
Pemain Terdekat), label 64→68 (+4 catatan Fling; label status farm
adalah TextLabel langsung, bukan `H.addLabel`), slider 19, cycle 16.
Grup 31→32 (baru: Combat/Fling), sub-grup tetap 19. Whitelist, panel
560x380, header 42, durasi animasi, warna Donghua, struktur tabel H
tidak berubah. Belum dites live — tes per item di atas.

## v1.5.5 Private — Gambar Background Asli User (tanpa fitur baru, tanpa ubah fungsi)

User upload 2 gambar sebagai Decal Roblox dan kirim ID-nya (2026-12-06
15:47 WIB). Mommy verifikasi keduanya di API Roblox sebelum memasukkan:
`84316271658711` = Decal (AssetTypeId 13), nama "826117", creator
aysaradiluamrabka — panel (Video 1, pendekar tinta);
`96770221028022` = Decal (AssetTypeId 13), nama "826118", creator
aysaradiluamrabka — splash (Video 2, pasangan api & es). Keduanya dibuat
15:46 WIB. `BG_PANEL_ID` dan `BG_SPLASH_ID` di `donghub.lua` yang tadinya
`rbxassetid://0` kini berisi ID asli itu, jadi background panel dan
splash memakai gambarmu. Verifikasi: luaparse OK, checker register peak
live 162 (<190), semua function <190, 0 referensi telanjang. Belum dites
live — user tes loadstring langsung di Delta dan lihat panel + splash.

## v1.5.4 Private — Perbaikan UI dari Tes Live Pertama (tanpa fitur baru, tanpa ubah fungsi)

**Tes live pertama BERHASIL (2026-12-06 15:35 WIB, screenshot user,
Brookhaven):** DongHub v1.5.3 muncul dan jalan di Delta — splash
merah/biru + progress emas + "Memuat DongHub... (Video 2: pasangan api &
es)", tombol DH, watermark "DongHub v1.5.3 Private -- by Tiiezhu", panel
terbuka (header merah, kotak cari, sidebar 8 tab, konten Aimbot: Aim
Smoothing 0.35, FOV 120, Max Jarak 500, [OFF] Aimbot, [ON] Lingkaran FOV,
Bentuk FOV: Lingkaran, [OFF] No Recoil). 3 keluhan user dari tes itu:

1. **Sidebar tidak bisa di-scroll (BUG TERKONFIRMASI):** sidebar Frame
   biasa 140x304, 8 tombol tab @36px + padding 4 + padding atas 8 =
   324px > 304px — tab Settings terpotong ~20px. **Perbaikan:** sidebar
   jadi `ScrollingFrame` (ukuran/posisi/warna sama, `AutomaticCanvasSize`
   Y, scrollbar 4px emas). Tombol tab dan `showTab` tidak berubah.
2. **Isi grup terlalu padat dan kaku:** tiap grup berisi kontrol langsung
   secara datar (contoh: Kill Aura & Auto 18 kontrol). **Perbaikan:**
   `H.addSubGroup(parentContainer, subName)` — sub-grup bersarang di dalam
   grup, header 26px giok gelap + teks emas, bisa dilipat (▾/▸) seperti
   grup biasa, status lipat di `S.collapsed` kunci "Grup/Sub" (misal
   "Aimbot/FOV & Jarak"), diterapkan ulang oleh `applyCollapsedStates`
   setelah config dimuat. `REG_CTX` TIDAK disentuh — pencarian tetap
   memakai grup induk, hasil cari tetap lompat ke tab + grup yang benar.
   6 grup terbesar dipecah jadi 19 sub-grup (78 kontrol):
   - Aimbot (9) → FOV & Jarak (5), Target (3), Tembakan (1)
   - Kill Aura & Auto (18) → Hitbox (3), Kill Aura (4), Auto (6), Catatan (5)
   - ESP Pemain (11) → Tampilan (4), Info & Arah (5), Catatan (2)
   - Kecepatan (14) → Lari (5), Lompat (7), Aksi (2)
   - Anti-Deteksi (Stealth) (14) → Peringatan (5), Stealth (3), Darurat (6)
   - Tampilan & Animasi (12) → Panel (4), Grafik & Performa (4), Animasi (4)
   Logika kontrol TIDAK diubah — hanya parent `gN` jadi `sg` (satu local
   `sg` dipakai ulang per blok tab, 1 register). Grup lain tetap datar.
3. **Terasa kaku:** padding antar kontrol di container grup 6→8, padding
   konten tab 6→8, jarak bawah tiap sub-grup 8px. Ukuran panel 560x380,
   tombol min 34px, durasi animasi TIDAK berubah.

**Jumlah kontrol IDENTIK v1.5.3 (dihitung dari file, sebelum vs sesudah):**
toggle 67, slider 19, cycle 16, tombol 27, label 64 = **188 kontrol**,
31 grup. Tidak ada fitur dihapus/ditambah.

**Verifikasi:** luaparse PARSE OK; `check-registers.js` → total 249 local
main chunk (0 local function), peak live **162** (baris 4329), TIDAK ADA
baris >200 (target <190); `check-all-functions.js` → semua function <190;
`verify-no-bare.js` → 142 nama di H, 0 referensi telanjang; semua bagian
yang diubah dibaca kembali (sidebar, addSubGroup, applyCollapsedStates,
ke-6 grup yang dipecah).

## v1.5.3 Private — Perbaikan Gagal Load di Delta (tanpa fitur baru, tanpa ubah fungsi)

**Akar masalah (terbukti di HP user, 2026-12-06 14:55 WIB):** Delta menolak
compile `donghub.lua` v1.5.2 dengan error:

> `[string ...]:2333: Out of local registers when trying to allocate saveSlot: exceeded limit 200`

Luau membatasi **200 local register per function**. Main chunk v1.5.2 punya
**345 local** (220 `local` + 125 `local function`): melewati 200 di baris
2274, dan di baris 2333 sudah 205 — persis saat `saveSlot` dialokasikan.
`luaparse` (Lua 5.1) TIDAK menegakkan batas ini, jadi semua cek sintaks
lama lolos dan bug ini tidak ketahuan. Tes isolasi user sebelumnya sudah
membuktikan Delta sehat, akun `aysaradiluamrabka` whitelist, dan HttpGet
berhasil ambil file utuh (panjang 180.741) — yang gagal hanya compile-nya.

**Perbaikan (perilaku TIDAK berubah, definisi tetap di tempat yang sama):**

1. **141 helper dipindah ke tabel `H`** — semua `local function foo(...)`
   jadi `function H.foo(...)`, semua call site `foo()` jadi `H.foo()`
   (752 referensi diubah, dicek scope-aware via AST, 0 referensi telanjang
   tersisa). `H.foo` tidak memakai register local. Termasuk 16 fungsi yang
   tadinya forward-declared (`refreshAll`, `setStatus`, `cleanupAll`,
   `updatePlayerList`, `stopBgAnim`, `setBgAnimEnabled`, `walkToPos`,
   `showHitmarker`, `panicMode`, `pushHistory`, `applyTheme`,
   `applyThemeMode`, `applyFontSize`, `applyGraphics`, `applyVolume`,
   `applyLowPoly`) — 11 baris forward-decl dihapus; `aimNextAt` (angka) dan
   `scriptAlive` (boolean) tetap local. Nil-guard (`if foo then`) dan
   `pcall(foo)` tetap bekerja karena field `H` yang belum diisi = nil.
2. **Local temporer dibungkus `do...end`** — splash (10 local) + tiap tab
   (Combat, ESP, Movement, Player, Teleport, World, Audit, Settings),
   supaya registernya bebas setelah blok selesai. `serverInfo` di-hoist
   ke sebelum blok World karena dipakai juga oleh updater FPS di tab
   Settings.
3. **Tidak ada fitur yang dihapus:** 31 grup, 67 toggle, 27 tombol,
   19 slider, 16 cycle, 64 label — jumlah pemakaian `addGroup` /
   `addToggle` / `addButton` / `addSlider` / `addCycle` / `addLabel`
   IDENTIK dengan v1.5.2. Whitelist (`aysaradiluamrabka`, `tiiezhu`),
   panel 560x380, dan durasi animasi tidak berubah.

**Verifikasi (2026-12-06, sebelum kirim):**

- `check-registers.js` (Node + luaparse, hitung live local dengan semantik
  scope Luau): total local main chunk 243 (0 local function), **peak live
  161 di baris 4226**, baris pertama live > 200: **TIDAK ADA** — target
  <190 tercapai (v1.5.2: peak 346, melewati 200 di baris 2275).
- `luaparse` PARSE OK (Lua 5.1).
- `verify-no-bare.js`: 0 referensi telanjang ke nama yang dipindah ke H.
- Per-nama: jumlah pemakaian tiap dari 141 nama fungsi di file baru ==
  di v1.5.2 (definisi + call site utuh; satu-satunya selisih hitungan
  kasar adalah komentar yang menyebut `resetAllSettings()`).
- File hasil dibaca kembali (blok H, whitelist, batas do/end tiap tab,
  hoist serverInfo, akhir file).

**Cara tes di Delta (setelah push ke GitHub, tunggu cache raw ~5 menit):**

1. Di game apa saja, akun `tiiezhu` atau `aysaradiluamrabka`, Execute:
   `loadstring(game:HttpGet("https://raw.githubusercontent.com/Tiiezhu/DongHub/main/donghub.lua"))()`
2. Yang harus terjadi: panel DongHub muncul setelah splash 3,5 detik,
   dan di console dalam game ada baris
   `[DongHub] v1.5.3 Private by Tiiezhu aktif. Panel: tombol DH / keybind.`
3. Kalau masih ada error, kirim pesan error persisnya (bukan screenshot
   console Delta — console Delta di Android selalu kosong, lihat console
   dalam game atau notifikasi).

## v1.5.2 Private — Rapikan Grup (tanpa fitur baru, tanpa ubah fungsi)

Semua fitur dipindah ke grup yang sesuai namanya. Fungsinya tetap sama,
hanya letaknya yang pindah. Pencarian otomatis mengikuti grup baru
(indeks pencarian diambil dari grup tempat kontrol dibuat), jadi
mencari "reset walkspeed", "click teleport", "waktu dunia", "simpan
config", atau "deteksi game" langsung lompat ke tab/grup yang benar.

Perpindahan yang dilakukan:

1. **Reset WalkSpeed / JumpPower** — dari Player / Performa pindah ke
   Movement / Kecepatan, di bawah Jump Preset.
2. **Click Teleport (klik = pindah)** — dari Movement / Terbang & Gerak
   pindah ke Teleport / Pemain, di bawah Refresh Daftar Pemain.
3. **Waktu Dunia (jam)** — dari World / Server pindah ke grup World baru
   **Lingkungan Dunia** (setelah Radar), isinya Waktu Dunia + 1 label
   penjelasan ("Ubah jam dunia di client (visual saja).").
4. **Settings / Info dipecah** supaya tidak campur:
   - Simpan Config, Muat Config, Reset Config (default) pindah ke
     Settings / Panel & Config, di bawah pemisah "— Config File —".
   - Reset Semua Setting tetap di Panel & Config, di bawah pemisah
     "— Reset Semua —". Keduanya TIDAK dihapus: fungsinya beda
     (Reset Config = reset lewat file config default, Reset Semua =
     semua kunci setting ke default).
   - Deteksi Game (Game Detector) + Aktifkan Modul Game Ini + label
     penjelasnya pindah ke grup Settings baru **Deteksi Game**
     (setelah Profil Config).
   - Di Info tinggal: toggle FPS + Ping di Watermark, 4 label nasihat
     keamanan (pindahan dari Player / Keamanan), dan label branding.
5. **Teleport / Pemain** — tambah label "Pilih pemain di daftar di bawah
   untuk teleport." supaya jelas daftar dinamisnya bagian dari grup ini.
6. **Teleport / Riwayat** — tambah label "Riwayat teleport terakhir
   (otomatis terisi)." + tombol baru **Hapus Riwayat Teleport**
   (mengosongkan tabel riwayat + memperbarui tampilan, dalam pcall).
7. **Player / Keamanan dihapus** — grup ini hanya berisi 4 label nasihat
   tanpa tombol. Keempat label pindah ke Settings / Info sebagai
   catatan keamanan (label ke-4 disesuaikan: "Stealth ada di tab
   Player."). Tidak ada toggle/fitur baru yang ditambahkan di sini.

Struktur grup akhir (31 grup, 188 kontrol, 0 grup kosong, 0 kontrol di
luar grup):

- Combat (4): Aimbot (9), Silent Aim (3), Kill Aura & Auto (18),
  Crosshair (3)
- ESP (3): ESP Pemain (11), ESP Item & Dunia (7), Peringatan (4)
- Movement (3): Terbang & Gerak (5), Kecepatan (14), Anti-Jatuh (3)
- Player (4): Visual (3), Performa (3), Auto (5),
  Anti-Deteksi (Stealth) (14)
- Teleport (3): Pemain (3), Lokasi Tersimpan (2), Riwayat (2)
- World (4): Kamera & Spectate (8), Server (3), Radar (6),
  Lingkungan Dunia (2)
- Audit (4): Scan Script (4), Deteksi Backdoor (4), Remote (3),
  Laporan (4)
- Settings (6): Tampilan & Animasi (12), Profil Config (5),
  Deteksi Game (6), Keybind (3), Info (9), Panel & Config (10)

Whitelist tetap utuh (baris 108–148: Aysaradiluamrabka, tiiezhu).
Panel 560×380, tema, background/splash, dan semua fitur v1.0–v1.5.1
tidak berubah.

**Tes Delta:** buka Movement / Kecepatan → cari Reset WalkSpeed /
JumpPower; buka Teleport / Pemain → cari Click Teleport di bawah
Refresh Daftar Pemain; buka World / Lingkungan Dunia → ubah Waktu
Dunia; buka Settings / Deteksi Game dan Panel & Config → Simpan/Muat/
Reset Config ada di bawah pemisah "— Config File —"; buka Teleport /
Riwayat → tekan Hapus Riwayat Teleport, daftar jadi kosong.

## v1.5.1 Private — Proteksi Whitelist (tanpa ubah fitur lain)

Hanya **2 username Roblox** yang boleh menjalankan DongHub:

- `Aysaradiluamrabka`
- `tiiezhu`

**Cara kerja:** tabel `WHITELIST` ada di baris paling atas script
(baris 117–120, blok proteksi baris 108–148), sebelum GUI dibuat dan
sebelum fitur apa pun jalan. Nama pemain (`Players.LocalPlayer.Name`)
dibandingkan case-insensitive (`string.lower`) dengan tabel. Bila nama
tidak ada di whitelist, script menampilkan notifikasi
"DongHub — Kamu tidak ada di whitelist DongHub." lalu `return` —
GUI tidak dibuat, tidak ada loop yang jalan. Bila ada di whitelist,
script lanjut normal seperti v1.5.

**Cara tambah username baru:** buka `donghub.lua`, di tabel `WHITELIST`
(baris atas) tambah satu baris `["namabaru"] = true,` — tulis dengan
huruf kecil semua (ceknya case-insensitive). Tidak perlu ubah bagian
lain. Username dihapus dengan menghapus barisnya.

**Batas yang jujur:** whitelist ini proteksi ringan di sisi client —
siapa pun yang memegang file bisa menghapus blok whitelist dalam
~1 menit, jadi **bukan proteksi mutlak**. Proteksi kuat butuh obfuscasi
(Luraph) + hosting privat + loadstring, dan tetap tidak 100% aman
bila file hasil obfuscate bocor. Jangan bagikan file ke orang di luar
whitelist bila tidak mau mereka memakai DongHub.

**Tes Delta:** jalankan dengan akun `tiiezhu` → panel muncul normal.
Jalankan dengan akun lain → notifikasi "Kamu tidak ada di whitelist
DongHub." muncul, panel tidak muncul.

## v1.5 Private — Tab Audit / Map Guard (tanpa ubah fitur lama)

Tab baru ke-8, **"Audit"** (di sidebar setelah World, sebelum Settings),
4 grup baru (total grup 26 → 30), 5 tombol baru — semuanya terdaftar di
kotak pencarian (kata kunci: scan, audit, backdoor, remote, map, guard).
Tidak ada fitur lama yang diubah; semua perbaikan v1.4 (M1–M6, R1–R12)
dipertahankan. Tidak ada pengaturan Audit baru yang perlu disimpan di
config; hasil scan tidak disimpan.

### Fitur Audit (alat audit defensif)

- **Scan Script — "Scan Map (Script Scanner)":** satu pass
  `workspace:GetDescendants()` + `ReplicatedStorage:GetDescendants()`,
  sekali per klik (bukan tiap frame). Daftar semua Script / LocalScript /
  ModuleScript dengan nama + path + jumlah total. Pola mencurigakan di
  nama/path ditandai; Source dibaca dengan pcall bila bisa, dan kata
  `loadstring`, `require`, `HttpGet`, `HttpPost`, `getgenv`, `gethui`,
  `setmetatable` ditandai. Hasil tampil di daftar scrollable (maks 50
  baris) + ringkasan di bar status.
- **Deteksi Backdoor — "Cari Backdoor":** flag script di lokasi aneh
  (di dalam Part), nama mencurigakan (`backdoor`, `virus`, `inject`,
  `hidden`, `secret`, `exploit`, `malware`), nama script ganda, dan
  RemoteEvent/RemoteFunction dengan nama generik (`remote`, `event`,
  `admin`, `give`, `backdoor`, `test`, ...). Semua best-effort dengan
  pcall. Kalau tidak ada flag, panel menulis jujur "Tidak ditemukan —
  bukan berarti 100% bersih."
- **Remote — "Scan Remote (Event/Function)":** daftar RemoteEvent /
  RemoteFunction di ReplicatedStorage + Workspace dengan nama + path +
  jumlah total.
- **Laporan — "Salin Laporan" + "Hapus Hasil Scan":** rangkuman (total
  script, total remote, jumlah flag, Source tak terbaca, maks 10 flag
  teratas) disalin ke clipboard via `setclipboard` (pcall; kalau executor
  tidak mendukung, status memberi tahu). "Hapus Hasil Scan" mengosongkan
  daftar + cache.

### Batas yang jujur (baca dulu sebelum pakai)

- **Source script server TIDAK bisa dibaca dari client.** Dari dalam
  game sebagai pemain, `Script.Source` milik server kosong/tidak bisa
  diakses — panel menghitungnya sebagai "Source tak terbaca" dan
  menulisnya jujur. Audit penuh butuh akses developer/tester yang
  diizinkan (misal jalankan dari Studio / dengan akses edit map).
- **Flag = mencurigakan, bukan bukti.** Nama generik atau script ganda
  bisa saja normal di map yang sah. Jangan hapus apa pun hanya karena
  ter-flag — laporkan ke developer map-nya.
- **HANYA pakai dengan izin developer map-nya.** Script ini hanya
  dipakai Tiiezhu + orang yang dia pilih, tidak sembarangan.
- **TIDAK memasang backdoor.** Tab Audit hanya membaca dan melaporkan;
  tidak ada `loadstring` / `HttpGet` baru (satu-satunya panggilan
  jaringan tetap Server Hop v1.2 ke `games.roblox.com`). Scan
  di-throttle 2 detik dengan cache (pola M5 v1.4), jadi klik berulang
  tidak membebani map.
- Perbaikan kecil saat build: variabel mati `auditLastScan` dihapus
  sebelum laporan akhir (cek ulang #2).

## v1.4 Private — Perbaikan Audit (tanpa fitur baru)

Audit v1.3 (`AUDIT-v1.3.md`, 2026-12-05 22:54 WIB): **Kritis 0 | Sedang 6 |
Ringan 12.** Semua diperbaiki di v1.4. Tidak ada fitur baru, tidak ada
anti-deteksi / anti-kick / bypass tambahan.

### Sedang (6) — semua diperbaiki

- **M1 — Panic tidak lagi menghancurkan FOV:** Panic hanya menyembunyikan
  lingkaran FOV (`Visible = false`), tidak `Remove()`. `updateFOVCircle()`
  juga membuat ulang lingkaran bila pernah hilang. FOV Aimbot muncul lagi
  setelah Panic tanpa re-Execute.
- **M2 — 6 loop berhenti saat Close:** Kill Aura, Blade Ball Parry, Auto
  Clicker, Rapid Fire, Auto Reload, Auto Farm kini `while scriptAlive do`;
  `cleanupAll()` (tombol X) mematikan `scriptAlive`. Rapid Fire /
  Auto Reload / Auto Farm juga diberi guard `*Running` supaya tidak ada
  loop ganda dalam satu sesi.
- **M3 — Satu fungsi reset:** tabel `DEFAULTS` (99 kunci) jadi satu-satunya
  sumber reset. `resetAllSettings()` mengembalikan SEMUA kunci S (termasuk
  30 kunci v1.3 + aimPriority, crosshairColor, fovVisible, espTeamCheck,
  timeCycle, autoRejoin, watermark, hitmarker) lalu menerapkan tema /
  grafik / volume + mematikan Radar / Crosshair / Item ESP. Jalur reset
  duplikat di tombol "Reset Config (default)" (±90 baris) DIHAPUS — kedua
  tombol kini memanggil fungsi yang sama. Lipatan grup (S.collapsed)
  sengaja dipertahankan. Klaim "semua setting" di README kini benar.
- **M4 — Preset mengaktifkan hack-nya:** Speed Preset kini sekaligus
  mengaktifkan Speed Hack (`S.speedOn = true`), Jump Preset mengaktifkan
  Jump Power. Pilih "Super" langsung lari / lompat cepat, tanpa nyalakan
  toggle dulu.
- **M5 — Scan workspace di-throttle:** Blade Ball Parry 0,1 → 0,25 dtk +
  berhenti scan setelah parry; Kill Aura memakai cache NPC 1 detik (bukan
  scan tiap 0,25 dtk); Auto Farm 0,5 → 1 dtk. ESP Item tetap 1 dtk (sudah
  cukup). Scan penuh tiap tick DIHAPUS.
- **M6 — Profil Config lengkap:** `PROFILE_KEYS` 73 → 99 kunci (tambah 26:
  radarRange, radarZoom, fovVisible, espTeamCheck, hitmarker,
  crosshairColor, timeCycle, autoRejoin, watermark, bgAnim, splashLong,
  spectate, follow, freeCam, hideWatermark, hitboxSize, infJump, noclip,
  antiAFK, antiFall, antiVoid, autoRespawn, bhop, clickTP, openKey,
  watermarkStats). `loadProfile()` kini juga menerapkan tema, mode
  gelap/terang, font, grafik, volume, Low Poly, dan Item ESP.

### Ringan (12) — semua diperbaiki

- **R1** typo "Terdelat Crosshair" → "Terdekat Crosshair".
- **R2** Mode Gelap/Terang: header gelap tetap merah crimson (dulu jadi
  abu-abu dan tidak kembali); judul di mode terang kini merah tua
  (120,20,20) supaya terbaca, tidak lagi ditimpa emas oleh `applyTheme()`.
- **R3** `applyFontSize()` idempotent: ukuran asli tiap elemen dicatat
  sekali (`origTextSizes`), ganti Kecil→Besar→Kecil tidak lagi menggeser
  ukuran.
- **R4** Aim Part "Acak": undian sekali per frame (`aimPartPick`), dipakai
  bersama oleh `getAimTarget()` dan `predictedPos()` — aim tidak lagi
  bergetar karena kepala/dada beda.
- **R5** Variabel mati DIHAPUS: `origWalkSpeed`/`origJumpPower`,
  `silentHooked`, dan cek `getnamecallmethod` yang tidak dipakai.
- **R6** Walk on Water tidak lagi menimpa WalkSpeed Speed Hack saat
  berenang.
- **R7** Auto Rejoin: koneksi `TeleportInitFailed` kini di-`track()`
  (diputus `cleanupAll()`) + guard `rejoinArmed` supaya handler tidak
  dobel saat re-Execute.
- **R8** Radar: dot pemain yang keluar game kini di-`Destroy()` (via
  `PlayerRemoving`), bukan cuma disembunyikan.
- **R9** FPS Boost: label jadi "FPS Boost (satu arah)" — OFF tidak
  memulihkan grafis, sesuai perilaku sebenarnya.
- **R10** Auto Save Config: debounce 0,5 detik — geser slider tidak lagi
  menulis file tiap perubahan.
- **R11** Riwayat teleport (Mode Jalan): `pushHistory()` dicatat saat
  karakter SAMPAI di tujuan, bukan saat berangkat.
- **R12** Follow: toggle "Follow Pemain" ON langsung memilih pemain
  terdekat otomatis; tombol "Follow: Pemain Terdekat" memakai fungsi yang
  sama (`pickNearestPlayer()`, duplikasi pencarian DIHAPUS).

### Yang dihapus di v1.4 (perintah user: hapus bila memberatkan/duplikat)

- Jalur reset duplikat tombol "Reset Config (default)" (±90 baris) →
  diganti 1 panggilan `resetAllSettings()`.
- Variabel mati R5 (3 item).
- Scan workspace penuh tiap tick: Parry 10x/detik, Kill Aura tiap 0,25 dtk,
  Auto Farm tiap 0,5 dtk → di-throttle/cache (M5).
- Duplikasi pencarian pemain terdekat (tombol Follow vs toggle) → satu
  fungsi `pickNearestPlayer()`.
- Tidak ada fitur yang dihapus: ke-29 fitur v1.3 tetap ada semua.

### Tes Delta (v1.4)

1. Tempel `donghub.lua` di Delta → Execute → splash 3,5 dtk → panel muncul.
2. **Panic lalu FOV:** nyalakan Aimbot (lingkaran FOV muncul) → ketuk "!"
   di header → buka lagi via DH → nyalakan Aimbot → lingkaran FOV muncul
   lagi (M1).
3. **Speed Preset tanpa Speed Hack:** Movement → Kecepatan → "Speed
   Preset" ke "Super" TANPA nyalakan Speed Hack dulu → lari langsung
   cepat (M4).
4. **Reset:** ubah tema ke "Biru Es" + Speed Preset "Super" → Settings →
   "Reset Semua Setting" → tema kembali Donghua Emas, speed kembali
   Jalan (M3).
5. **Profil Config:** simpan Profil PvP (Radar ON, FOV tampil ON) → ubah
   semua → Muat Profil PvP → Radar + FOV kembali (M6).
6. **Follow:** World → nyalakan "Follow Pemain" tanpa tekan tombol lain →
   karakter mengikuti pemain terdekat (R12).

## Tema Donghua

- Latar: hitam tinta (`#0C0A0C`)
- Aksen utama: merah crimson (`#C62828` / `#E53935`)
- Aksen kedua: emas imperial (`#D4AF37` / `#FFD700`)
- Aksen pendukung: hijau giok (`#2E7D6B`) — dipakai untuk teman di ESP
  dan tombol Simpan/Muat Config.

## Ukuran panel (persis)

| Elemen | Ukuran |
|---|---|
| Main panel | **560 × 380 px**, posisi tengah layar |
| Header / title bar | tinggi **42 px**, lebar penuh 560 px |
| Saat minimize | **560 × 42 px** — hanya header yang terlihat |
| Sidebar tab (kiri) | lebar **140 px**, tinggi **304 px** (380 − 42 − 34 kotak pencarian) |
| Area konten (kanan) | lebar **420 px** (560 − 140), tinggi **304 px**, scrollable |
| Tombol floating buka/tutup ("DH") | **56 × 56 px** |
| Tombol di konten | tinggi minimal **34 px**, mudah dipencet di HP |

Background image (opsional, kalau mau dipakai): **560 × 380 px**
(atau **1120 × 760 px** untuk versi tajam 2x).

## Durasi animasi (semua TweenInfo: Quad, Out)

| Animasi | Durasi |
|---|---|
| Buka / tutup panel | **0.35 detik** |
| Minimize / maximize | **0.25 detik** |
| Pindah tab | **0.20 detik** |
| Tombol ditekan / toggle ON–OFF | **0.15 detik** |
| Splash DongHub (Video 2) | **total 3.5 detik**: fade logo 0.5 detik, lalu progress bar 3.0 detik, lalu panel utama muncul dengan tween 0.35 detik. Mode cepat (toggle "Splash 3.5 detik" OFF di Settings): total 1.5 detik (fade 0.5 + bar 1.0) |
| Glow api/es di splash | berdenyut bergantian, 1 detik per sisi, berhenti saat splash ditutup |
| Aksen emas berdenyut di header | loop **2.0 detik per siklus** (1.0 detik redup + 1.0 detik terang) |

Durasi sengaja pendek supaya tidak lemot di HP.

## Background & Splash v1.1

Disetujui user 2026-12-05 22:10 WIB: **Video 1 = background panel,
Video 2 = splash loading.**

- **Video 1** (panel): pendekar tinta + huruf Cina jatuh, 1024×576,
  3,8 dtk, 30 fps — `~/workspace/user/media_library/video/ee/ee3f53eab7c2b4d0066201ff1c60c7f448bdc291f3609e69d1d547f9ebcf2802.mp4`
- **Video 2** (splash): pasangan api & es (cowok hitam + api merah,
  cewek putih + es biru), 1248×704, 12,5 dtk, 24 fps —
  `~/workspace/user/media_library/video/69/6987e730a44ecc678cdd8673b60b49abe286a0cd37f752bbad0fa7610a14b200.mp4`

Frame yang sudah disiapkan (560×380, ukuran panel):

| File | Untuk |
|---|---|
| `donghub-bg-560x380.png` | Background panel (Video 1) |
| `donghub-bg2-560x380.png` | Background splash (Video 2) |

### Cara pasang gambar (wajib dibaca — tanpa ini gambar tidak muncul)

File MP4 **tidak bisa** ditempel langsung ke script Delta. Yang
dipakai script adalah gambar PNG hasil potongan video di atas,
di-upload ke Roblox sebagai **Decal**. Tanpa upload, DongHub tetap
jalan penuh dengan warna Donghua + animasi huruf jatuh di Lua —
gambar hanya dekorasi, bukan syarat.

1. Buka **Roblox Creator Dashboard** (create.roblox.com) → login akun
   Roblox kamu → **Creations** → **Development Items** → **Decals**
   (atau buka **Asset Manager** di Roblox Studio → klik **+** →
   **Decal**).
2. Upload `donghub-bg-560x380.png`. Tunggu moderasi Roblox
   (biasanya beberapa menit; kalau ditolak, coba upload ulang).
3. Buka halaman Decal yang baru di-upload, salin **angka ID** dari
   URL-nya, misal `https://create.roblox.com/store/asset/123456789/...`
   → ID-nya `123456789`.
4. Di `donghub.lua` baris ~119, ganti:
   `local BG_PANEL_ID = "rbxassetid://0"`
   menjadi:
   `local BG_PANEL_ID = "rbxassetid://123456789"`
5. Ulangi langkah 2–4 untuk `donghub-bg2-560x380.png`, ganti
   `local BG_SPLASH_ID = "rbxassetid://0"` dengan ID Decal-nya.
6. Jalankan ulang script di Delta. Panel kini memakai gambar Video 1
   (di balik overlay gelap 0.55 supaya tombol tetap terbaca) dan
   splash memakai gambar Video 2.

Selama ID masih `rbxassetid://0`, kode melewati gambar lewat `pcall`
— tidak ada error, tidak ada yang rusak.

### Animasi Lua (jalan tanpa upload apa pun)

- **Huruf Cina jatuh** (tiruan Video 1): 10 huruf
  剑 道 魂 炎 冰 风 月 龙 凤 侠, warna emas/merah bergantian, jatuh
  dari atas ke bawah panel, memudar di dekat bawah, lalu muncul lagi
  di atas. Satu siklus jatuh ≈ 3,8 detik (kecepatan 90–120 px/dtk
  untuk tinggi panel 380 px). Bisa dimatikan di Settings →
  "Animasi Background" (gambar background tetap tampil kalau sudah
  di-upload).
- **Glow api/es di splash** (tiruan Video 2): separuh kiri merah
  (api) dan separuh kanan biru (es) berdenyut bergantian, 1 detik
  per sisi, berhenti sendiri saat splash ditutup.

Catatan: huruf Cina memakai font bawaan Roblox; di sebagian perangkat
glyph bisa tampil sebagai kotak bila font tidak punya glyph CJK —
itu hanya soal tampilan, toggle "Animasi Background" tetap bisa
dimatikan.

### Alternatif: VideoFrame (video asli, bukan gambar)

Kalau mau video MP4 asli yang bergerak (bukan gambar diam):

1. Di Creator Dashboard → **Creations** → **Development Items** →
   **Videos** → upload file MP4-nya (Video 1 / Video 2). Tunggu
   moderasi — video lebih ketat daripada Decal dan bisa ditolak.
2. Salin ID videonya, lalu di script ganti ImageLabel background
   dengan `VideoFrame` (`Video = "rbxassetid://<id>"`,
   `Looped = true`, `Playing = true`).
3. **Risiko jujur:** VideoFrame tidak selalu jalan di semua game
   dan di semua executor (Delta kadang tidak memutarnya), dan video
   yang belum lolos moderasi tidak tampil sama sekali. Karena itu
   v1.1 memakai cara Decal + animasi Lua di atas sebagai jalur
   utama — video hanya jalan kalau kamu mau repot upload dan
   menerima risiko itu.

## Fitur (7 tab)

### Combat
- Silent Aim — prediksi gerakan target (kecepatan × 0,12 dtk); memakai
  hook `Mouse.Hit`/`Mouse.Target` kalau executor mendukung, kalau tidak,
  diam-diam tidak aktif dan Aimbot biasa tetap jalan
- Aimbot — smoothing (0,05–1), lingkaran FOV (40–400, bisa
  disembunyikan, warna emas), prioritas target: Terdekat Crosshair /
  HP Terendah / Jarak Terdekat
- Hitbox Expander (ukuran 2–10, dikembalikan saat dimatikan)
- Triggerbot (klik otomatis, cooldown 0,15 dtk)
- Kill Aura (jarak 5–30) — sentuhan via `firetouchinterest`

### ESP
- Box ESP, Skeleton ESP (emas), Nama, Health Bar, Jarak (meter),
  Tracer, Chams/Highlight, Panah Off-Screen, Team Check
- Warna: musuh merah, teman giok, skeleton & FOV emas
- Drawing dipakai kalau executor mendukung; kalau tidak, jatuh ke
  Highlight + BillboardGui

### Movement
- Fly CFrame halus (kecepatan 10–150, lompat = naik), WalkSpeed
  (16–200), JumpPower (50–300), Infinite Jump, NoClip, Bhop,
  Anti-Void (kembali kalau Y < −50), Anti-Fall Damage, Click Teleport

### Player
- Fullbright, No Fog, Camera FOV (50–120), Anti-AFK (VirtualUser),
  FPS Boost (bayangan mati, kualitas rendah, partikel/decal dimatikan),
  Auto Respawn, reset WalkSpeed/JumpPower

### Teleport
- Teleport ke pemain (daftar + kolom pencarian), riwayat teleport
  (5 terakhir), save lokasi 5 slot (simpan + muat)
- Hanya teleport client-side. Tidak ada "bring pemain" (butuh
  RemoteEvent server — tidak dibuat).

### World
- Free Cam (WASD + Q/E, PC), Spectate pemain (berikutnya),
  Follow pemain terdekat, Server Hop, Rejoin,
  info server (jumlah pemain, ping, FPS, PlaceId, JobId),
  pengubah waktu dunia (jam 00/06/12/14/18/24, client-side)

### Settings
- Watermark DongHub (pojok kanan), Simpan/Muat Config
  (`DongHub_config.json` di workspace Delta — gagal diam-diam kalau
  executor tidak dukung `writefile`), Reset Config,
  buka/tutup panel: RightShift (PC) atau tombol mengambang "DH" (HP)
- **Baru di v1.1:** "Animasi Background (huruf jatuh)" (ON default;
  OFF = huruf berhenti, gambar background tetap tampil) dan
  "Splash 3.5 detik (Video 2)" (ON default; OFF = splash cepat
  1,5 detik seperti v1.0). Keduanya ikut tersimpan di config.

## Cara pakai (Delta, Android)

1. Pasang Delta dari situs resminya, buka Roblox.
2. Masuk ke game apa saja, tunggu loading selesai.
3. Buka Delta, tempel **seluruh isi `donghub.lua`**, tekan Execute.
4. Splash DongHub (Video 2) muncul 3,5 detik — logo DongHub emas,
   progress bar emas, glow merah/biru bergantian — lalu panel 560×380
   muncul di tengah layar. (Mode cepat 1,5 detik: matikan toggle
   "Splash 3.5 detik" di Settings, berlaku di jalankan berikutnya.)
5. Tombol "DH" (56×56, pojok kanan bawah, bisa di-drag) untuk
   buka/tutup panel. Tombol "—" minimize (hanya header 560×42),
   tombol "X" menutup total dan membersihkan semuanya (ESP, Drawing,
   Fly, Lighting, FOV, WalkSpeed dikembalikan).
6. Urutan tes pertama: nyalakan **Fly** (tab Movement), lalu
   **Box ESP + Nama** (tab ESP), lalu **Aimbot** (tab Combat).
   Laporkan hasil / error (screenshot + pesan error Delta) supaya
   bisa diperbaiki.

## Batas yang jujur (known limits)

- **Robux, koin, dan item inventaris TIDAK BISA** — disimpan di
  server (DataStore). Tidak ada script client yang bisa mengubahnya.
- **God mode / damage hack / kebal TIDAK BISA** — dicek server.
- **Gamepass gratis tidak dibuat** — itu mengakali pembayaran.
- **Kill Aura** hanya bekerja di game yang damage-nya berbasis
  sentuhan/tool. Di game lain tombolnya tidak berpengaruh.
- **Silent Aim** butuh `hookmetamethod`; kalau executor tidak
  mendukung, fitur itu diam-diam nonaktif.
- **Server Hop** butuh akses HTTP ke `games.roblox.com`; kalau
  diblokir, otomatis jatuh ke Rejoin.
- **Free Cam** (WASD + Q/E) khusus PC; di HP pakai Fly + kamera biasa.
- **FPS Boost** satu arah (decal/partikel yang dimatikan tidak
  dikembalikan sampai rejoin).
- **Anti-cheat (Byfron):** bypass = executor itu sendiri (Delta).
  Tidak ada bypass permanen. **Pakai akun cadangan, bukan akun utama.**
  Risiko ban selalu ada.

## Verifikasi

- **v1.1:** sintaks diperiksa dengan `luaparse` (Lua 5.1) di VM:
  **PARSE OK** (2.449 baris, 87.007 byte). Backup v1.0 disimpan di
  `donghub-v1.0.lua`. Semua fitur v1.0 dipertahankan (7 tab,
  60 kontrol: 58 lama + 2 toggle baru di Settings); panel tetap
  560×380; semua durasi ANIM lama dipertahankan kecuali splash
  (kini 3,5 dtk, mode cepat 1,5 dtk). Loop huruf jatuh dan glow
  berhenti rapi saat panel ditutup (tombol X memutus loop).
- Belum dites live di Roblox — Mommy tidak bisa main Roblox sendiri.
  Tes live oleh Tiiezhu di HP via Delta, laporkan hasilnya.


---

## v1.2 Private — Grup & Pencarian + 11 Fitur + Anti-Deteksi

Versi: **DongHub v1.2 Private — by Tiiezhu** (milik Tiiezhu saja, 1 slot, di atas Premium).
File: `donghub.lua` (backup v1.1: `donghub-v1.1.lua`, backup v1.0: `donghub-v1.0.lua`).
Panel tetap 560x380, animasi tetap (buka/tutup 0,35 dtk, minimize 0,25, tab 0,20,
tombol 0,15, splash 3,5 dtk / cepat 1,5 dtk). Background Video 1 + splash Video 2
dari v1.1 dipertahankan persis (placeholder `BG_PANEL_ID` / `BG_SPLASH_ID` tetap
`rbxassetid://0` sampai di-upload — lihat seksi "Background & Splash v1.1").

### Grup per tab (ketuk header grup untuk lipat/buka, tersimpan di config)
- Combat: Aimbot | Silent Aim | Kill Aura & Auto | Crosshair
- ESP: ESP Pemain | ESP Item & Dunia | Peringatan
- Movement: Terbang & Gerak | Kecepatan | Anti-Jatuh
- Player: Visual | Performa | Keamanan | Anti-Deteksi (Stealth)
- Teleport: Pemain | Lokasi Tersimpan | Riwayat
- World: Kamera & Spectate | Server | Radar
- Settings: Tampilan & Animasi | Profil Config | Keybind | Info

### Pencarian fitur
Kotak "Cari fitur..." di atas panel (di bawah header, lebar penuh). Ketik
misal `radar`, `esp`, `aim`, `fly`, `terbang`, `teleport` — hasil dari SEMUA
tab muncul sebagai daftar, masing-masing tertulis "Nama Fitur — Tab / Grup".
Ketuk hasil = lompat ke tab itu dan fiturnya berkedip emas 0,8 detik.
Kosongkan kotak = kembali ke tampilan tab normal.

### 11 fitur premium — di mana letaknya
1. Radar Minimap 360° — World / Radar. Lingkaran di pojok kanan bawah, bisa
   di-drag. Merah = musuh, giok = teman, emas di tengah = kamu.
2. ESP Item / Peti / NPC / Boss — ESP / ESP Item & Dunia. Scan nama objek
   di dunia (maks 50). Kalau game tidak punya objeknya, tidak ada yang
   muncul — itu normal, bukan error.
3. Pilihan Bagian Target Aimbot — Combat / Aimbot. Kepala / Dada / Acak,
   plus Max Jarak Aim.
4. Crosshair Custom + Hitmarker — Combat / Crosshair. Crosshair 4 garis +
   warna emas/merah/giok, hitmarker X putih 0,15 detik saat kena.
5. Profil Config — Settings / Profil Config. 3 slot PvP / Santai / Farming,
   Simpan / Muat / Hapus per slot (`DongHub_profiles.json`).
6. Auto Rejoin — World / Server. Saat teleport gagal / kick, coba lagi
   setelah 5 detik, MAKS 3x, lalu berhenti (tidak loop selamanya).
7. Game Detector — Settings / Info. Deteksi PlaceId, tampilkan nama game +
   saran profil di bar status. Modul per-game BEST-EFFORT: Blox Fruits =
   Fruit ESP, Blade Ball = Auto Parry. Kalau objeknya tidak ditemukan di
   game itu, modul mati sendiri + memberi tahu — tidak pernah mengklaim
   jalan padahal tidak.
8. Keybind Custom — Settings / Keybind. RightShift / LeftAlt / F untuk
   buka-tutup panel (HP tetap pakai tombol DH).
9. Auto Clicker / Auto Fire — Combat / Kill Aura & Auto. CPS 1–20.
10. Notifikasi Musuh Dekat — ESP / Peringatan. Banner merah + status saat
    musuh masuk jarak yang dipilih (maks 1x per 5 detik).
11. FPS + Ping di Watermark — Settings / Info. Watermark jadi
    "DongHub v1.2 Private | FPS: xx | Ping: xx ms", update 1x/detik.

### Anti-Deteksi (Stealth) — Player / Anti-Deteksi (Stealth)
JUJUR: tidak ada bypass permanen. Byfron = executor (Delta) itu sendiri,
dan anti-cheat server di map bisa mendeteksi speed/fly/teleport dari posisi
di server. Stealth HANYA mengurangi risiko, bukan anti-ban 100%. Jangan
klaim "undetected" di mana pun. Pakai akun cadangan, tes dulu di private
server / map sepi, jangan pakai Fly/Speed/Teleport besar di map dengan
anti-cheat ketat.
- Stealth Mode: ON = WalkSpeed maks 20, Fly speed rendah, Aim Smoothing
  minimal 0,7 (paling manusiawi), Kill Aura + Triggerbot + Hitbox Expander
  OTOMATIS MATI, ESP hanya pemain dalam 150 stud. OFF = setting kamu
  sebelumnya dikembalikan.
- Gerakan Manusiawi: teleport diganti jalan bertahap langkah 3 stud +
  raycast tanah (pola Mode Jalan Expedition Antarctica), akselerasi fly
  bertahap (bukan instan), interval aimbot diacak 0,03–0,07 detik, jeda
  acak 0,05–0,15 detik di loop Kill Aura / Auto Clicker.
- Panic Button: tombol merah besar di grup ini + tombol "!" di header
  panel. 1 ketuk = sembunyikan panel + MATIKAN SEMUA cheat + kembalikan
  WalkSpeed/JumpPower/FOV/lighting ke normal + hapus ESP/highlight/drawing.
  Tombol DH tetap ada supaya panel bisa dibuka lagi.
- Sembunyikan Watermark: watermark "DongHub v1.2 Private" bisa dimatikan
  supaya tidak kelihatan di screenshot / rekaman.
- TIDAK ADA fitur hapus log server / spoof HWID — itu tidak bisa dari
  Lua client, dan tidak dibuat.

## v1.3 Private — 29 Fitur Pilihan

Versi: **DongHub v1.3 Private — by Tiiezhu** (milik Tiiezhu saja, 1 slot,
di atas Premium). File: `donghub.lua` (160.112 byte, 4.030 baris,
luaparse Lua 5.1 OK). Backup v1.2: `donghub-v1.2.lua` (tidak diubah).
Semua yang ada di v1.2 dipertahankan: panel 560x380, 24 grup + kotak
pencarian "Cari fitur...", 11 fitur v1.2, background Video 1 + splash
Video 2, durasi animasi sama. Grup baru di v1.3: Player / Auto dan
Settings / Panel & Config (total 26 grup).

Semua fitur baru tersimpan di `DongHub_config.json` dan ikut Profil
Config (PvP / Santai / Farming). Semua bisa dicari di kotak pencarian
dengan kata kunci Indonesia + Inggris.

### Combat
1. **No Recoil / No Spread** — Combat / Aimbot. Toggle. Best-effort:
   menstabilkan CameraOffset saat menembak; recoil yang dihitung
   server di game tertentu tidak bisa dihilangkan dari client.
2. **Rapid Fire** — Combat / Kill Aura & Auto. Toggle. Best-effort:
   mengaktifkan Tool yang sedang dipegang berulang (0,12 dtk). Hanya
   jalan kalau game memakai Tool biasa.
3. **Auto Reload** — Combat / Kill Aura & Auto. Toggle. Best-effort:
   kalau Tool punya nilai Ammo/Mag dan isinya 0, menekan tombol R
   (VirtualInputManager). Kalau nama valuenya beda, tidak jalan.
4. **Bentuk FOV Aimbot** — Combat / Aimbot. Cycle Lingkaran / Kotak.
   Mengganti bentuk FOV aimbot di layar (Drawing).
5. **Filter Kill Aura** — Combat / Kill Aura & Auto. Cycle Semua /
   Musuh saja / Bukan NPC. "Musuh saja" = pemain, bukan teman tim.
6. **Lingkaran Kill Aura Terlihat** — Combat / Kill Aura & Auto.
   Toggle. Lingkaran merah di layar menunjukkan jangkauan kill aura.
7. **Hitbox Visualizer** — Combat / Kill Aura & Auto. Toggle. Kotak
   emas di sekitar kepala target aimbot (Drawing).

### Movement
8. **Auto Sprint + Auto Jump** — Movement / Kecepatan. Dua toggle.
   Auto Sprint: jalan maju otomatis + WalkSpeed minimal 50. Auto
   Jump: lompat otomatis saat menyentuh tanah.
9. **Mode Fly Ganda** — Movement / Terbang & Gerak. Cycle CFrame /
   Velocity. CFrame = halus (lerp), Velocity = langsung.
10. **Walk on Water + Swim Speed** — Movement / Terbang & Gerak.
    Toggle + slider Swim Speed 16–100. ON = tidak tenggelam (mode
    Swimming dimatikan); OFF + sedang berenang = kecepatan renang
    mengikuti slider. Best-effort: air custom di beberapa game tetap
    menenggelamkan.
11. **Speed Preset** — Movement / Kecepatan. Cycle Jalan (16) /
    Lari (50) / Super (120). Mengatur WalkSpeed + Speed Hack.
12. **Jump Preset** — Movement / Kecepatan. Cycle Normal (50) /
    Tinggi (100) / Super (200). Mengatur JumpPower + Jump Power.
13. **Dash / Blink** — Movement / Kecepatan. Tombol. Lompat 12 stud
    ke arah kamera + dorongan 60, cooldown 2 detik.
14. **Stamina Mode** — Movement / Kecepatan. Toggle. Best-effort:
    mengisi ulang nilai Stamina/Energy (1x/detik) kalau game
    menyimpannya sebagai Value yang bisa dibaca client. Stamina
    server-side tidak bisa.
15. **Anti Ragdoll** — Movement / Kecepatan. Toggle. Best-effort:
    mematikan state Ragdoll/FallingDown dan bangun lagi kalau
    tergeletak. Ragdoll yang dipaksa server tidak bisa dicegah.

### Player
16. **Auto Farm Universal** — Player / Auto. Toggle + slider Radius
    Farm 10–100 stud. Best-effort: menyentuh (firetouchinterest)
    objek bernama Coin/Gem/Item/Fruit/Buah dalam radius. Hanya item
    yang bisa disentuh client; koin/item server-side tidak bisa.

### World
17. **Follow dengan Jarak** — World / Kamera & Spectate. Slider
    Jarak Follow 3–30 stud. Mengatur jarak saat Follow Pemain aktif.
18. **Zoom Unlock / Kamera Bebas Lanjutan** — World / Kamera &
    Spectate. Toggle + slider Max Zoom Kamera 100–1000. Mengatur
    CameraMaxZoomDistance (default 200).

### Settings — Tampilan & Kualitas
19. **Tema Warna Custom** — Settings / Tampilan & Animasi. Cycle
    Donghua Emas / Merah Crimson / Hijau Jade / Biru Es. Mengganti
    warna aksen panel (judul, garis emas, tombol DH, watermark).
20. **Mode Gelap / Terang Panel** — Settings / Tampilan & Animasi.
    Cycle Gelap / Terang. Mengganti warna latar panel/sidebar/header.
21. **Ukuran Font Panel** — Settings / Tampilan & Animasi. Cycle
    Kecil / Sedang / Besar. Mengatur ukuran teks di panel.
22. **Preset Grafik** — Settings / Tampilan & Animasi. Cycle Low /
    Medium / High. Mengatur QualityLevel + bayangan.
23. **Hapus Tekstur / Low Poly** — Settings / Tampilan & Animasi.
    Toggle. Material jadi SmoothPlastic + partikel/trail/beam
    dimatikan (dipulihkan saat OFF). Material yang diubah tidak bisa
    dikembalikan ke aslinya tanpa rejoin — itu batas client.
24. **Mode Hemat Baterai** — Settings / Tampilan & Animasi. Toggle.
    QualityLevel 1 + animasi background huruf jatuh dimatikan.
    OFF = kembali ke Preset Grafik + animasi sesuai setting.
25. **Volume Suara di Panel** — Settings / Tampilan & Animasi.
    Slider 0–100. Mengatur MasterVolume game.
26. **Animasi Emote** — Settings / Tampilan & Animasi. Cycle Wave /
    Dance / Point / Laugh / Cheer + tombol Putar Emote. Best-effort:
    memainkan animasi bawaan Roblox; di game yang memblokir animasi
    custom, emote tidak jalan.

### Settings — Panel & Config
27. **Kunci Posisi Panel** — Settings / Panel & Config. Toggle. ON =
    panel tidak bisa di-drag.
28. **Auto Save Config** — Settings / Panel & Config. Toggle. ON =
    config tersimpan otomatis (debounce 0,5 detik, v1.4) setiap kali
    tombol/slider/cycle diubah.
29. **Reset Semua Setting** — Settings / Panel & Config. Tombol.
    Mengembalikan semua setting (termasuk 29 fitur v1.3) ke default
    DongHub + mematikan semua cheat (via Panic) + menerapkan tema,
    grafik, dan volume default.

### Yang TIDAK ditambahkan di v1.3
Tidak ada fitur anti-deteksi, anti-kick, atau bypass tambahan.
Stealth/Panic dari v1.2 tetap seperti semula, dan tetap berlaku
kejujurannya: tidak ada bypass permanen, Byfron = executor (Delta),
pakai akun cadangan.

### Tes Delta (v1.3)
1. Tempel seluruh isi `donghub.lua` di Delta → Execute → splash
   3,5 detik → panel muncul.
2. **Tema Warna Custom dulu:** Settings → Tampilan & Animasi →
   ketuk "Tema Warna Custom" sampai "Biru Es" — judul dan garis
   emas panel berubah biru. Ketuk lagi sampai "Donghua Emas".
3. **Speed Preset:** Movement → Kecepatan → "Speed Preset" ke
   "Super" → nyalakan Speed Hack → lari jadi cepat. Kembalikan ke
   "Jalan" setelah tes.
4. **Follow dengan Jarak:** World → Kamera & Spectate → atur
   "Jarak Follow" 10 → "Follow: Pemain Terdekat" → nyalakan
   "Follow Pemain" → karakter mengikuti dari jarak 10 stud.
5. Lalu tes pencarian: ketik "dash" / "emote" / "tema" di kotak
   atas panel → hasil muncul → ketuk → lompat ke tabnya.
6. Laporkan hasil/error + screenshot bila ada yang tidak muncul.
