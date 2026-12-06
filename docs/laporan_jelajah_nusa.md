# Laporan Proyek Aplikasi Mobile: Jelajah Nusa

---

## COVER / HALAMAN DEPAN

- **Judul Aplikasi:** Jelajah Nusa
- **Tagline:** Platform eksplorasi wisata alam Nusantara yang mengintegrasikan tiket masuk resmi, pemandu lokal terverifikasi, panduan titik kumpul interaktif, dan proteksi perjalanan dalam satu aplikasi.
- **Identitas Kelompok:**
  - Anggota 1: `[Nama Lengkap]` — `[NIM]`
  - Anggota 2: `[Nama Lengkap]` — `[NIM]`
  - Anggota 3: `[Nama Lengkap]` — `[NIM]`
- **Mata Kuliah / Dosen Pengampu:** `[Nama Mata Kuliah]` / `[Nama Dosen Pengampu]`
- **Tangkapan Layar Utama (Hero Screenshot):**
  `[Tempelkan 1 screenshot nyata halaman HomeScreen aplikasi Jelajah Nusa yang sedang berjalan]`

---

## BAB 1: IDE, MASALAH & SOLUSI APLIKASI

### 1.1 Latar Belakang & Masalah
Indonesia memiliki kekayaan wisata alam yang sangat beragam, mulai dari kawasan pegunungan vulkanik seperti Taman Nasional Bromo Tengger Semeru (TNBTS), Gunung Rinjani, dan Kawah Ijen, hingga destinasi bahari unggulan seperti Labuan Bajo dan Pantai Kelingking di Nusa Penida. Namun, di balik tingginya minat wisatawan domestik maupun mancanegara, pengalaman merencanakan dan menjalani perjalanan wisata alam di lapangan masih menghadapi sejumlah hambatan nyata yang saling berkaitan:

1. **Fragmentasi informasi dan proses pemesanan:** Wisatawan sering kali harus mengakses banyak platform berbeda secara terpisah—satu situs untuk memesan tiket masuk resmi kawasan konservasi (Simaksi/retribusi), media sosial atau kontak pribadi untuk mencari pengemudi jeep atau pemandu gunung, serta aplikasi peta umum untuk mencari titik pertemuan. Kondisi ini memakan waktu, membingungkan bagi wisatawan pemula, dan rawan kesalahan jadwal.
2. **Risiko keamanan dan legalitas pemandu lokal:** Di banyak destinasi populer, wisatawan kerap kesulitan membedakan pemandu atau operator jeep yang benar-benar berlisensi resmi (seperti anggota Himpunan Pramuwisata Indonesia/HPI atau Asosiasi Pemandu Gunung Indonesia/APGI) dengan perantara tidak resmi (calo). Ketiadaan verifikasi mitra berdampak pada transparansi biaya dan standar keselamatan di medan ekstrem.
3. **Kendala koordinasi lapangan dan keselamatan perjalanan:** Aktivitas seperti pendakian atau *sunrise tour* di Bromo umumnya dimulai pada dini hari (sekitar pukul 02.30 WIB) dalam kondisi gelap, berkabut, dan bersuhu dingin. Wisatawan sering kebingungan menentukan lokasi pos kumpul yang tepat, tidak memiliki kanal komunikasi cepat yang terikat langsung dengan tiket perjalanan mereka, serta belum terbiasa menyertakan proteksi asuransi keselamatan wisata alam.

### 1.2 Solusi Aplikasi
Untuk menjawab permasalahan tersebut, dikembangkan aplikasi mobile **Jelajah Nusa** berbasis *Flutter* yang menyatukan seluruh tahapan perjalanan wisata alam ke dalam satu ekosistem terpadu:

- **Personalisasi Perjalanan & Pengaturan Keamanan Sejak Awal:** Melalui alur *onboarding* tiga langkah, pengguna memilih destinasi minat (*Malang & Bromo*, *Labuan Bajo*, *D.I. Yogyakarta*, *Lombok & Rinjani*), memilih preferensi aktivitas, menentukan peran akun (*Wisatawan* atau *Guide/Partner*), serta mengaktifkan perlindungan GPS dan peringatan cuaca ekstrem.
- **Katalog Destinasi & Pemandu Terverifikasi:** Halaman beranda menampilkan destinasi unggulan lengkap dengan indikator tingkat kesulitan/cuaca, estimasi tarif resmi, serta daftar pemandu lokal yang memiliki lencana verifikasi resmi (*HPI Terverifikasi*, *APGI Certified*, dan *Mitra Resmi Balai Besar TNBTS*).
- **Pemesanan Tiket & Pembayaran Terpadu (2 Tahap):** Pengguna dapat meninjau fasilitas resmi paket, mengisi data peserta (Nama, WhatsApp, NIK), memilih tanggal keberangkatan, menambahkan proteksi asuransi **JelajahSafe**, lalu menyelesaikan pembayaran (mendukung QRIS, Virtual Account, dan E-Wallet) dengan pengatur waktu transaksi secara langsung.
- **E-Tiket Aktif, QR Pass & Ekspor PDF Resmi:** Tiket yang telah dibayar tersimpan di menu *Tiket Saya* dengan kode QR validasi layar penuh untuk petugas gerbang serta fitur unduh/bagikan **E-Tiket PDF Resmi** berbarcode Code-128.
- **Koordinasi Lapangan & Pusat Pesan Real-Time:** Tersedia halaman *Pusat Pesan* (`MessagesScreen`) yang terbagi menjadi tab *Guide & Porter*, *Grup Open Trip*, dan *Bantuan CS & Ranger*, ruang *Chat dengan Guide Lokal* untuk komunikasi persiapan keberangkatan, serta *Panduan Titik Kumpul* berbasis peta interaktif OpenStreetMap guna memandu wisatawan menuju pos retribusi secara akurat.
- **Manajemen Profil, Mode Mitra & Peringatan Dini (EWS):** Melalui halaman *Profil* (`ProfileScreen`), pengguna dapat mengelola identitas akun, beralih ke *Mode Guide/Mitra* (berbasis sertifikasi HPI/APGI), menukarkan *NusaPoints*, serta mengatur sistem peringatan dini (*Early Warning System*).

**Penyesuaian dari Rancangan Saat UTS:**
Dibandingkan rancangan prototipe awal pada UTS yang masih berfokus pada tampilan statis dan alur eksplorasi dasar, versi implementasi akhir telah disempurnakan dengan:
1. Restrukturisasi kode berbasis *feature-first* (`auth`, `home`, `booking`, `guide`, `safety`).
2. Integrasi peta OpenStreetMap nyata menggunakan pustaka `flutter_map` dan `latlong2` pada halaman Titik Kumpul.
3. Pembuatan dokumen E-Tiket PDF otomatis dengan barcode Code-128 menggunakan pustaka `pdf` dan `printing`.
4. Penyimpanan status *onboarding* dan sesi login secara lokal melalui `SharedPreferences`.

### 1.3 Target Pengguna
1. **Wisatawan Domestik & Petualang Alam (Usia 18–45 tahun):** Pelancong individu, mahasiswa, komunitas pendaki, maupun keluarga yang menginginkan kepastian tiket resmi, transparansi harga, dan jaminan pemandu berlisensi.
2. **Pemandu Wisata Lokal & Operator Trip Berlisensi (Guide/Partner):** Pemandu bersertifikat (HPI/APGI), penyedia layanan Jeep wisata, serta penyelenggara *open trip* lokal yang membutuhkan kanal terpercaya untuk terhubung langsung dengan wisatawan.
3. **Pengelola Kawasan & Petugas Pos Retribusi:** Pihak pengelola destinasi wisata alam yang memerlukan sistem validasi tiket masuk elektronik (QR Pass & E-Tiket PDF) agar pemeriksaan di gerbang berjalan lebih cepat dan tertib.

---

## BAB 2: IMPLEMENTASI FITUR APLIKASI

### 1. Splash Screen & Onboarding Preferensi Wisata
- **Nama Fitur:** Splash Screen & Onboarding Preferensi Wisata (`SplashScreen`, `OnboardingPreferenceScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot OnboardingPreferenceScreen]`
- **Penjelasan:** Memperkenalkan identitas aplikasi dan memetakan minat destinasi serta aktivitas pengguna pada tahap 1/3. Pengguna memilih kartu destinasi (*Malang & Bromo*, *Labuan Bajo*, *D.I. Yogyakarta*, *Lombok & Rinjani*) dan tag preferensi aktivitas (*Mendaki Gunung*, *Wisata Pantai*, *Sewa Guide Lokal*, *Paket Bundling*, *Open Trip*). Berguna agar rekomendasi konten relevan sejak awal.

### 2. Pemilihan Peran Akun & Pengaturan Keamanan Jelajah
- **Nama Fitur:** Pemilihan Peran & Keamanan Jelajah (`OnboardingRoleScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot OnboardingRoleScreen]`
- **Penjelasan:** Menentukan peran pengguna (*Wisatawan* atau *Guide / Partner*) dan mengaktifkan izin keamanan (*Pelacakan GPS Titik Kumpul* serta *Peringatan Cuaca Ekstrem*) pada tahap 2/3. Status selesai *onboarding* disimpan ke `SharedPreferences` agar pengguna langsung diarahkan ke Beranda pada kunjungan berikutnya.

### 3. Autentikasi Akun (Masuk, Daftar & Mode Tamu)
- **Nama Fitur:** Autentikasi Akun (`LoginScreen`, `RegisterScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot LoginScreen / RegisterScreen]`
- **Penjelasan:** Mengelola akses masuk dan pendaftaran akun baru (tahap 3/3) melalui formulir email/kata sandi, tombol lihat sandi, opsi login sosial (Google/Apple), serta tombol *Jelajahi Sebagai Tamu* untuk eksplorasi cepat tanpa login.

### 4. Beranda Eksplorasi Destinasi & Pemandu Terverifikasi
- **Nama Fitur:** Beranda Eksplorasi (`HomeScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot HomeScreen]`
- **Penjelasan:** Pusat navigasi utama aplikasi. Pengguna dapat memilih wilayah wisata pada *dropdown* header, mencari destinasi, menyaring kategori (*Semua*, *Gunung*, *Pantai*, *Tour Guide*, *Paket Bundling*, *Open Trip*), serta melihat kartu destinasi dan pemandu lokal terverifikasi (*Cak Subur Bromo*, *Rinjani Guide Team*).

### 5. Detail Paket Wisata & Fasilitas Resmi
- **Nama Fitur:** Detail Paket Wisata (`TourDescriptionPage`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot TourDescriptionPage]`
- **Penjelasan:** Menampilkan rincian paket wisata secara transparan: foto lokasi, lencana mitra resmi Balai Besar TNBTS, tombol *bookmark*, daftar fasilitas lengkap (Simaksi, Jeep 4x4 PP, pemandu berlisensi, rute kunjungan), harga per orang, dan tombol *Pesan Sekarang*.

### 6. Pemesanan Tiket & Proteksi JelajahSafe
- **Nama Fitur:** Pemesanan Tiket Tahap 1/2 (`BookingPage`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot BookingPage]`
- **Penjelasan:** Formulir pemesanan tiket tempat pengguna mengisi Nama, WhatsApp, dan NIK untuk registrasi kawasan konservasi, memilih tanggal keberangkatan, menentukan jumlah peserta, serta menambahkan proteksi asuransi **JelajahSafe** (Rp 15.000/orang) dengan kalkulasi subtotal otomatis.

### 7. Pembayaran Terintegrasi & Konfirmasi Berhasil
- **Nama Fitur:** Pembayaran Tahap 2/2 & Konfirmasi (`PaymentPage`, `PaymentSuccessPage`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot PaymentPage]`
- **Penjelasan:** Menampilkan penghitung waktu mundur batas pembayaran (15 menit), pilihan metode pembayaran (seperti QRIS Semua Bank & E-Wallet), rincian biaya akhir termasuk admin TNBTS dan voucher diskon, lalu mengarahkan pengguna ke halaman konfirmasi pembayaran berhasil.

### 8. Tiket Saya & Validasi QR Pass
- **Nama Fitur:** Manajemen Tiket & QR Pass (`MyTicketsScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot MyTicketsScreen]`
- **Penjelasan:** Menampilkan daftar tiket dalam tiga tab status (*Tiket Aktif*, *Riwayat Selesai*, *Dibatalkan*). Pada tiket aktif, pengguna dapat membuka dialog *QR Pass* layar penuh berstatus *TIKET AKTIF & VALID* untuk dipindai petugas gerbang, serta mengakses pintasan ke E-Tiket PDF, Titik Kumpul, dan Chat Guide.

### 9. Cetak & Bagikan E-Tiket Resmi PDF
- **Nama Fitur:** E-Tiket Resmi PDF (`TiketScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot TiketScreen]`
- **Penjelasan:** Menghasilkan dokumen E-Tiket berformat PDF ukuran A5 lengkap dengan barcode Code-128 dan stempel verifikasi elektronik TNBTS menggunakan pustaka `pdf` dan `printing`, sehingga tetap dapat diakses secara luring di area minim sinyal.

### 10. Pusat Pesan (Messages Hub) & Bantuan Ranger
- **Nama Fitur:** Pusat Pesan (`MessagesScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot MessagesScreen]`
- **Penjelasan:** Mengumpulkan seluruh kanal komunikasi perjalanan dalam satu kotak masuk dengan fitur pencarian dan filter kategori (*Semua Pesan*, *Guide & Porter*, *Grup Open Trip*, *Bantuan CS & Ranger*). Menampilkan status daring, lencana terverifikasi, jumlah pesan belum dibaca, dan tag jadwal (*Jadwal: 24 Okt*, *Resmi*), serta dapat langsung membuka ruang obrolan.

### 11. Chat Koordinasi dengan Guide Lokal
- **Nama Fitur:** Chat Guide Lokal (`ChatScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot ChatScreen]`
- **Penjelasan:** Ruang percakapan langsung antara wisatawan dan pemandu/driver jeep untuk koordinasi titik penjemputan, nomor plat kendaraan, serta informasi kondisi cuaca di lapangan.

### 12. Panduan Titik Kumpul Berbasis Peta Interaktif
- **Nama Fitur:** Panduan Titik Kumpul (`TitikKumpulScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot TitikKumpulScreen]`
- **Penjelasan:** Merender peta interaktif OpenStreetMap menggunakan `flutter_map` dan `latlong2` lengkap dengan pin lokasi *Pos 1 Cemoro Lawang* (`-7.9425, 112.9530`), informasi alamat pos retribusi, serta jam kumpul agar wisatawan tidak tersesat saat berangkat dini hari.

### 13. Profil Pengguna, Mode Mitra & Peringatan Dini (EWS)
- **Nama Fitur:** Profil Pengguna (`ProfileScreen`)
- **Tampilan Aplikasi (Screenshot):** `[Tempelkan screenshot ProfileScreen]`
- **Penjelasan:** Halaman manajemen akun yang menampilkan kartu identitas, pengalih *Mode Guide / Mitra* (sertifikasi HPI/APGI), perolehan *1.250 NusaPoints* yang dapat ditukar voucher trip, sakelar *Early Warning System (EWS)*, serta tombol keluar untuk mereset sesi lokal (`AppPreferences.clearAll()`).
