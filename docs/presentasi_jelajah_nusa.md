# Slide Presentasi Proyek: Jelajah Nusa

---

## Slide 1: Cover
- **Judul:** JELAJAH NUSA
- **Tagline:** Eksplorasi Keindahan Nusantara — Platform Wisata Alam Terintegrasi dengan Pemandu Lokal Terverifikasi, Tiket Resmi, dan Panduan Keamanan Perjalanan.
- **Identitas Kelompok:**
  - `[Nama Lengkap Anggota 1]` — `[NIM]`
  - `[Nama Lengkap Anggota 2]` — `[NIM]`
  - `[Nama Lengkap Anggota 3]` — `[NIM]`
  - `[Nama Mata Kuliah]` • `[Program Studi / Universitas]` • 2026

---

## Slide 2: Latar Belakang & Masalah
1. **Fragmentasi Pemesanan:** Wisatawan harus mengakses platform terpisah untuk tiket kawasan konservasi (Simaksi/TNBTS), sewa jeep/guide, dan navigasi titik kumpul.
2. **Risiko Legalitas Pemandu:** Sulit membedakan pemandu resmi berlisensi (HPI/APGI) dengan calo, berdampak pada transparansi biaya dan keselamatan.
3. **Kendala Koordinasi Dini Hari:** Perjalanan seperti *Bromo Sunrise* dimulai pukul 02.30 WIB dalam kondisi gelap & berkabut; wisatawan sering bingung lokasi kumpul dan minim proteksi asuransi.

---

## Slide 3: Solusi & Target Pengguna
- **Solusi Inti Jelajah Nusa:**
  - Personalisasi destinasi & pengaturan keamanan (GPS & peringatan cuaca) sejak *onboarding*.
  - Katalog destinasi & pemandu berlisensi (*HPI Terverifikasi*, *APGI Certified*, *Mitra Resmi TNBTS*).
  - Pemesanan & pembayaran terpadu 2 tahap (NIK tervalidasi, asuransi *JelajahSafe*, QRIS bertimer).
  - QR Pass, E-Tiket PDF offline (Code-128), Pusat Pesan, Chat Guide, dan Peta Titik Kumpul.
- **Target Pengguna:**
  1. Wisatawan Domestik & Petualang Alam
  2. Pemandu Wisata Lokal & Operator Jeep/Trip Berlisensi (HPI/APGI)
  3. Pengelola Kawasan & Petugas Pos Retribusi

---

## Slide 4: Arsitektur & Tech Stack
- **Arsitektur Feature-First (`lib/features/`):**
  - `auth` (Login, Register, Profile)
  - `home` (Splash, Onboarding, HomeScreen)
  - `booking` (Tour Detail, Booking, Payment, Payment Success, My Tickets, E-Tiket PDF)
  - `guide` (Messages Hub & ChatScreen)
  - `safety` (TitikKumpulScreen)
- **Teknologi Utama (`pubspec.yaml`):**
  - Flutter & Dart SDK `^3.13.4`
  - `flutter_map` & `latlong2` (Peta interaktif OpenStreetMap)
  - `pdf` & `printing` (Generasi E-Tiket A5 dengan barcode Code-128)
  - `shared_preferences`, `google_fonts`, `flutter_svg`, `url_launcher`

---

## Slide 5: Alur Kerja Aplikasi (User Flow)
1. **Onboarding (3 Tahap):** Pilih destinasi minat → Pilih peran & izin GPS/Cuaca → Daftar/Masuk.
2. **Eksplorasi Beranda:** Filter wilayah & kategori (*Gunung*, *Pantai*, *Tour Guide*, *Bundling*, *Open Trip*).
3. **Pemesanan (Tahap 1/2):** Tinjau fasilitas → Isi data peserta & NIK → Tambah *JelajahSafe*.
4. **Pembayaran (Tahap 2/2):** Pilih QRIS/E-Wallet → Selesaikan dalam batas waktu 15 menit.
5. **Tiket & Lapangan:** Akses QR Pass, unduh E-Tiket PDF, hubungi guide via Pusat Pesan/Chat, dan pantau Peta Titik Kumpul.

---

## Slide 6: Hasil & Demonstrasi (1/3) — Eksplorasi & Autentikasi
- `OnboardingPreferenceScreen` & `OnboardingRoleScreen`: Pemetaan preferensi & peran akun.
- `LoginScreen` & `RegisterScreen`: Autentikasi lengkap + opsi *Jelajahi Sebagai Tamu*.
- `HomeScreen`: Kartu destinasi (*Gunung Rinjani*, *Pantai Kelingking*, *Kawah Ijen*), paket unggulan Bromo, dan daftar pemandu lokal (*Cak Subur Bromo*, *Rinjani Guide Team*).

---

## Slide 7: Hasil & Demonstrasi (2/3) — Pemesanan, Pembayaran & E-Tiket
- `TourDescriptionPage`: Rincian fasilitas resmi TNBTS & tombol simpan.
- `BookingPage` & `PaymentPage`: Kalkulasi otomatis + opsi *JelajahSafe* + timer pembayaran.
- `MyTicketsScreen` & `TiketScreen`: Tab tiket aktif, dialog QR Pass layar penuh (`JN-BRM-9921-OK`), dan ekspor **E-Tiket PDF Code-128** untuk akses luring.

---

## Slide 8: Hasil & Demonstrasi (3/3) — Koordinasi Lapangan & Profil
- `MessagesScreen` & `ChatScreen`: Kotak masuk terfilter (*Guide & Porter*, *Grup Open Trip*, *CS & Ranger*) dan obrolan langsung dengan guide.
- `TitikKumpulScreen`: Peta interaktif OpenStreetMap pada koordinat Pos 1 Cemoro Lawang (`-7.9425, 112.9530`).
- `ProfileScreen`: Pengalih *Mode Guide/Mitra*, penukaran *1.250 NusaPoints*, sakelar *Early Warning System (EWS)*, dan logout.

---

## Slide 9: Kesimpulan & Penutup
- **Terintegrasi End-to-End:** 13 layar fungsional dalam satu aplikasi mobile Flutter.
- **Aman & Terverifikasi:** Lencana HPI/APGI/TNBTS, proteksi JelajahSafe, QR Pass, E-Tiket PDF luring, dan EWS.
- **Pengembangan Lanjutan:** Integrasi API backend, payment gateway live, dan notifikasi cuaca BMKG real-time.
- **Terima Kasih & Sesi Tanya Jawab.**
