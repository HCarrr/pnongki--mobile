# Pembagian Tugas Kelompok - Aplikasi Pnongki
**Mata Kuliah:** Pemrograman Perangkat Bergerak / Mobile Application Development  
**Institusi:** Telkom University  
**Proyek:** Aplikasi Rekomendasi & Komunitas Nongkrong ("Pnongki")  
**Framework:** Flutter (GetX State Management, Reactive Pattern, Material 3)  
**Jumlah Anggota:** 6 Orang  

---

## 👥 Rincian Anggota & Proporsi Kontribusi

| No | Nama Anggota | NIM | Peran Utama | Bobot Kontribusi |
|:---:|:---|:---:|:---|:---:|
| 1 | **Anggota 1** | `[Isi NIM]` | **Feeds & Community Specialist** | 16.67% |
| 2 | **Anggota 2** | `[Isi NIM]` | **Hangout Invitation & Interactive Sheet Specialist** | 16.67% |
| 3 | **Huda Chaerullah** *(Anggota 3)* | **103022400131** | **Home Dashboard & Spot Recommendation Specialist** | 16.67% |
| 4 | **Anggota 4** | `[Isi NIM]` | **Explore, Discovery & Promo Banner Specialist** | 16.67% |
| 5 | **Anggota 5** | `[Isi NIM]` | **Spot Detail, Transit Route & Bookmark Specialist** | 16.67% |
| 6 | **Anggota 6** | `[Isi NIM]` | **Profile, Notification & Core System Specialist** | 16.67% |
| **Total** | | | | **100%** |

---

## 📋 Matriks Pembagian Modul

```
┌─────────────────────────────────────────────────────────────────────────────────────────────┐
│                                   APLIKASI PNONGKI (100%)                                   │
├──────────────┬──────────────┬──────────────┬──────────────┬──────────────┬──────────────────┤
│  ANGGOTA 1   │  ANGGOTA 2   │  ANGGOTA 3   │  ANGGOTA 4   │  ANGGOTA 5   │    ANGGOTA 6     │
│   (16.67%)   │   (16.67%)   │ (HUDA CH.)   │   (16.67%)   │   (16.67%)   │     (16.67%)     │
│              │              │   (16.67%)   │              │              │                  │
├──────────────┼──────────────┼──────────────┼──────────────┼──────────────┼──────────────────┤
│ • Feeds Page │ • Ajakan     │ • Home Page  │ • Explore P. │ • Detail P.  │ • Profile Page   │
│ • Filter Tab │   Nongki     │ • Quick      │ • Hero Promo │ • Rute Angkot│ • Edit Profile   │
│ • Story Card │ • Create     │   Access     │   Banner     │   & Bus TMP  │ • Notification   │
│ • Feed Ctrl  │   Post Sheet │ • Rekomendasi│ • Categories │ • Bookmark   │ • Main Navbar    │
│ • QA Feeds   │ • Comments   │   Spot       │ • Usulan     │ • Auto-      │ • Color System   │
│              │   Sheet      │ • Spot Ctrl  │   Tempat     │   Carousel   │ • Route Manager  │
└──────────────┴──────────────┴──────────────┴──────────────┴──────────────┴──────────────────┘
```

---

## 🛠️ Rincian Tugas & Penjelasan Kode Tiap Anggota

---

### 1. Anggota 1 — Feeds & Community Specialist
*Fokus: Mengembangkan linimasa komunitas, filter kategori feed cerita/ulasan, dan interaksi like.*

#### A. File yang Dikerjakan:
* `lib/pages/feeds_page.dart` (Halaman utama linimasa komunitas)
* `lib/controller/feed_controller.dart` (State feeds, tab filter, like interaktif)
* `lib/widgets/feed_card.dart` (Tampilan post feed tipe cerita & ulasan)

#### B. Penjelasan Kode & Logika Teknis:
1. **Filtering Linimasa Reaktif (`feeds_page.dart`):**
   * Menggunakan `ListView.separated` horizontal untuk tab filter (`'Semua'`, `'Ajakan Nongki'`, `'Cerita & Review'`).
   * Setiap chip filter dibungkus `Obx` mandiri untuk mengecek `ctrl.activeFilter.value == option`, mencegah error build lazy-rendering.
   * Konten utama menggunakan `Obx` yang memantau getter `ctrl.filteredFeeds`. Jika kosong, menampilkan *empty state illustration* dengan tombol CTA cepat.
2. **State Management Feeds (`feed_controller.dart`):**
   * `final RxList<Map<String, dynamic>> feeds`: Data reaktif berisi daftar postingan pengguna.
   * `List<Map<String, dynamic>> get filteredFeeds`: Getter yang memfilter feed berdasarkan tipe (`story` vs `ajakan`) dan mengembalikan `feeds.toList()` secara aman.
   * `void toggleLike(int feedId)`: Mengubah status boolean `isLiked` dan memperbarui jumlah like secara instan (*optimistic UI update*).
3. **Komponen Visual Cerita (`feed_card.dart`):**
   * Menampilkan header identitas pengguna (nama, username, inisial avatar lingkaran, badge komunitas, dan waktu posting).
   * Menampilkan rating bintang ulasan, nama spot kafe yang di-tag, foto dokumentasi nongkrong dengan `ClipRRect`, serta tagar `#HiddenGem`, `#NongkiSeru`.
   * Tombol interaksi like dengan ikon hati yang berubah warna merah saat disukai serta tombol pemicu bottom sheet komentar.

---

### 2. Anggota 2 — Hangout Invitation & Interactive Sheet Specialist
*Fokus: Mengembangkan fitur interaktif "Ajakan Nongkrong", sistem kuota peserta, modal pembuatan postingan, dan sheet komentar.*

#### A. File yang Dikerjakan:
* `lib/widgets/create_post_sheet.dart` (Modal posting ganda: Cerita vs Ajakan)
* `lib/widgets/comments_sheet.dart` (Modal bottom sheet diskusi & komentar)
* Logika Ajakan Nongkrong di `lib/controller/feed_controller.dart` (`createAjakan`, `toggleJoinAjakan`)
* Komponen `_buildAjakanBox` di `lib/widgets/feed_card.dart`

#### B. Penjelasan Kode & Logika Teknis:
1. **Modal Pembuatan Postingan (`create_post_sheet.dart`):**
   * Menggunakan state internal reaktif `RxString postType = 'cerita'.obs` dengan tab switcher interaktif (*Cerita & Review* vs *Ajak Nongkrong*).
   * Pada mode **Ajak Nongkrong**, menyediakan pemilihan preset jadwal waktu (`selectedMeetupTime`), pilihan agenda aktivitas (`selectedActivity`: *Nugas Bareng*, *Ngobrol Santai*, *Main Boardgame*), dan seleksi kuota peserta (`selectedMaxParticipants`).
   * Terintegrasi dengan package `image_picker` untuk memilih foto dari galeri/kamera serta pilihan preset foto kafe siap pakai.
2. **Logika Kuota & Bergabung Nongkrong (`feed_controller.dart`):**
   * `void createAjakan(...)`: Membentuk entitas post baru bertipe `'ajakan'` dan menyisipkannya ke index teratas `feeds.insert(0, newAjakan)`.
   * `void toggleJoinAjakan(int feedId)`:
     * Melakukan pengecekan kapasitas kuota: `if (participants.length >= maxParticipants)`. Jika penuh, memunculkan `Get.snackbar('Kuota Penuh', ...)`.
     * Jika belum penuh, menambahkan `'Kamu'` ke list peserta, mengubah `isJoined = true`, dan menampilkan notifikasi sukses.
     * Jika sudah bergabung dan ditekan lagi, membatalkan keikutsertaan secara aman.
3. **Komponen Kartu Ajakan (`feed_card.dart` -> `_buildAjakanBox`):**
   * Menampilkan badge oranye "AJAKAN NONGKRONG", jadwal kumpul, agenda nugas/diskusi, dan bar kuota peserta (`x / y orang`).
   * Menampilkan avatar chip peserta yang sudah bergabung serta tombol aksi responsif: berubah warna dan teks antara "Ikut Nongkrong Bareng" vs "Sudah Bergabung (Batal)".
4. **Modal Komentar Diskusi (`comments_sheet.dart`):**
   * Menampilkan daftar komentar dengan inisial avatar pengguna dan waktu kirim.
   * Input teks komentar di bagian bawah dengan tombol submit yang menambahkan komentar baru ke feed terkait secara reaktif.

---

### 3. Anggota 3 — Huda Chaerullah (Home Dashboard & Spot Recommendation Specialist)
*Fokus: Mengembangkan landing page aplikasi, tombol akses cepat fitur, katalog master data tempat nongkrong, dan rekomendasi populer.*

#### A. Identitas & Kontribusi:
* **Nama:** Huda Chaerullah
* **NIM:** 103022400131
* **Bobot Kontribusi:** 16.67%

#### B. File yang Dikerjakan:
* `lib/pages/home_page.dart` (Halaman dashboard beranda utama)
* `lib/controller/spot_controller.dart` (Katalog master data tempat nongkrong & bookmark)
* `lib/widgets/fitur_item.dart` (Kartu menu akses cepat)
* `lib/widgets/banner_kemitraan.dart` (Card ajakan kemitraan pemilik kafe)

#### C. Penjelasan Kode & Logika Teknis:
1. **Struktur Halaman Utama (`home_page.dart`):**
   * Menggunakan `SafeArea` dan `SingleChildScrollView` dengan physics `BouncingScrollPhysics`.
   * **Header Salam Dinamis:** Menampilkan greeting kontekstual (*'Selamat Pagi, Mau Nongki di Mana?'*), logo brand Pnongki, dan shortcut icon lonceng yang bernavigasi ke `RouteName.notificationPage`.
   * **Seksi Fitur Utama:** Menghubungkan pengguna langsung ke 3 pintu masuk utama: *Eksplor Spot*, *Spot Tersimpan*, dan *Daftar Mitra*.
   * **Seksi Rekomendasi Spot Nongki:** Horizontal scrolling list (`ListView.builder`) yang merender kartu spot nongki terpopuler secara langsung dari controller.
   * **Seksi Populer di Sekitarmu:** Daftar tempat nongkrong hits area Bandung dengan navigasi cepat "Lihat Semua".
2. **Katalog Master Spot (`spot_controller.dart`):**
   * Mengelola `final RxList<Map<String, dynamic>> spots`: Master data kafe/tempat nongkrong Bandung (*Kopi Tuku, Sejiwa Coffee, Tempat Nongkrong, dll.*).
   * Menyimpan metadata komprehensif tiap tempat: ID, nama, kategori, highlight keunggulan, deskripsi, alamat lengkap, rating, jam operasional, galeri foto, fasilitas, menu andalan, dan flag `isFavorite`.
   * `void toggleFavorite(int index)`: Membalik nilai `spot['isFavorite'] = !isFavorite` dan memanggil `spots.refresh()` agar seluruh halaman yang memantau bookmark langsung tersinkronisasi.
3. **Komponen Akses Cepat (`fitur_item.dart`):**
   * Komponen reusable tombol menu cepat berbentuk kotak membulat modern dengan icon berwarna aksen semantik dan label teks dua baris.
   * Menerima callback `onTap` untuk navigasi modular menggunakan `Get.toNamed`.
4. **Card Kemitraan Kafe (`banner_kemitraan.dart`):**
   * Widget promosi kemitraan dengan visual menarik yang mengajak pemilik kafe lokal mendaftarkan tempat nongkrong mereka ke platform Pnongki melalui bottom sheet.

---

### 4. Anggota 4 — Explore, Discovery & Promo Banner Specialist
*Fokus: Mengembangkan mesin pencarian real-time, filter kategori tempat, modal usulan tempat baru, dan banner promosi hero.*

#### A. File yang Dikerjakan:
* `lib/pages/explore_page.dart` (Halaman eksplorasi & pencarian tempat)
* `lib/controller/explore_controller.dart` (Logika search query & filter kategori)
* `lib/controller/banner_ad_controller.dart` (Logika rotasi slider banner promosi)
* `lib/widgets/abstract_hero_banner.dart` (Carousel visual banner promosi dengan dot indicator)
* `lib/widgets/tambah_tempat_sheet.dart` (Modal form usulan pendaftaran spot kafe baru)

#### B. Penjelasan Kode & Logika Teknis:
1. **Pencarian & Kategori Eksplorasi (`explore_page.dart`):**
   * Kolom search bar interaktif dengan ikon pencarian yang langsung membaca ketikan user secara *real-time*.
   * Horizontal filter bar berisi kategori: *Semua*, *Coffee Shop*, *Cafe & Workspace*, *Rooftop*, *Hidden Gem*, dan *Budget Friendly*.
   * Masing-masing kategori dibungkus `AnimatedContainer` dengan transisi warna halus saat dipilih.
   * Menampilkan daftar hasil pencarian menggunakan `ListView.separated` atau ilustrasi saat hasil pencarian tidak ditemukan.
2. **Logika Filter Pencarian (`explore_controller.dart`):**
   * Variabel reaktif: `final RxString searchQuery = ''.obs` dan `final RxString selectedCategory = 'Semua'.obs`.
   * Getter `filteredSpots`: Menyaring daftar tempat nongkrong dari `SpotController` dengan memeriksa kecocokan string nama tempat/alamat dan kategori aktif secara simultan.
   * `void selectCategory(String cat)` & `void updateSearch(String query)`: Mengubah kriteria filter secara reaktif.
3. **Banner Promosi Otomatis (`banner_ad_controller.dart` & `abstract_hero_banner.dart`):**
   * `BannerAdController`: Mengelola slider promosi (*Promo Telkom University, Acoustic Event, Gabung Mitra*) dengan timer otomatis `Timer.periodic(const Duration(seconds: 5))`.
   * `handleAdAction()`: Menghandle aksi klik banner untuk langsung mengarahkan user ke halaman explore atau membuka modal tambah mitra.
   * `AbstractHeroBanner`: Widget carousel modern menggunakan `PageView.builder`, gradient background dinamis, badge sponsor, dan indikator titik halaman yang aktif.
4. **Modal Usulan Kafe Baru (`tambah_tempat_sheet.dart`):**
   * Form modal bottom sheet yang menyediakan input nama tempat, alamat, kategori kafe, serta checkbox fasilitas.
   * Dilengkapi validasi input sederhana dan snackbar konfirmasi sukses.

---

### 5. Anggota 5 — Spot Detail, Transit Route & Bookmark Specialist
*Fokus: Mengembangkan halaman detail menyeluruh tempat nongkrong, sistem panduan rute angkutan umum (TMP & Angkot Bandung), dan manajemen bookmark favorit.*

#### A. File yang Dikerjakan:
* `lib/pages/detail_page.dart` (Halaman detail informasi lengkap tempat nongkrong)
* `lib/controller/detail_controller.dart` (Auto-carousel foto, pemilihan titik keberangkatan, kalkulasi rute transit)
* `lib/pages/bookmark_page.dart` (Halaman koleksi spot yang disimpan/difavoritkan)
* `lib/widgets/spot_card.dart` (Komponen kartu spot nongkrong serbaguna)

#### B. Penjelasan Kode & Logika Teknis:
1. **Halaman Detail Menyeluruh (`detail_page.dart`):**
   * Menampilkan galeri foto dengan carousel slider otomatis dan pagination dots.
   * Menampilkan badge status operasional (*Buka / Tutup*), rating bintang, jumlah review, dan estimasi rentang harga.
   * Seksi **Fasilitas Lengkap**: Rendering dinamis kumpulan fasilitas kafe (*Wi-Fi Kencang, Colokan Meja, Area Outdoor, Musholla, Parkir*) dengan ikon centang.
   * Seksi **Menu Andalan**: Daftar rekomendasi menu unggulan beserta harga per itemnya.
   * Seksi **Panduan Rute Angkutan Umum**: Kotak rincian navigasi step-by-step naik bus Trans Metro Pasundan (TMP) dan Angkot Bandung berdasarkan titik keberangkatan yang dipilih user.
2. **Kalkulasi Rute Transit Angkutan Umum (`detail_controller.dart`):**
   * `List<Map<String, dynamic>> departurePoints`: Daftar 6 titik simpul transportasi Bandung (*Telkom University, Stasiun Bandung, Stasiun Kiaracondong, Terminal Leuwipanjang, Dipatiukur, Simpang Dago*).
   * `Map<String, dynamic> get currentTransitRoute`: Logika penentuan rute transit publik otomatis: menghitung estimasi waktu tempuh, total tarif/ongkos (misal: *Rp 4.900 bus TMP + Rp 4.000 angkot*), serta rincian langkah jalan kaki, naik bus, dan oper angkot.
   * Tombol navigasi rute langsung yang memunculkan konfirmasi kesiapan rute navigasi.
   * `startAutoCarousel(int totalImages)` & `stopAutoCarousel()`: Pengendali timer slider galeri foto dengan durasi 4 detik.
3. **Halaman Koleksi Favorit (`bookmark_page.dart`):**
   * Memantau daftar spot yang ditandai `isFavorite == true` secara reaktif dari `SpotController`.
   * Menampilkan grid/list kartu spot favorit atau tampilan ilustrasi *Empty Bookmark* jika belum ada tempat yang disimpan.
4. **Komponen Kartu Spot (`spot_card.dart`):**
   * Kartu visual tempat nongkrong yang menampilkan foto thumbnail, tag kategori melayang, tombol bookmark hati, rating bintang, nama tempat, dan alamat.

---

### 6. Anggota 6 — Profile, Notification & Core System Specialist
*Fokus: Mengembangkan modul akun pengguna, form edit profil, sistem notifikasi, arsitektur warna semantik, dan navigasi utama aplikasi.*

#### A. File yang Dikerjakan:
* `lib/pages/profile_page.dart` (Halaman profil identitas pengguna)
* `lib/pages/edit_profile_page.dart` (Form pengubahan profil pengguna)
* `lib/pages/notification_page.dart` (Pusat notifikasi card-based)
* `lib/pages/main_page.dart` (Shell navigasi utama 5 tab Bottom Navigation)
* `lib/controller/profile_controller.dart`, `notification_controller.dart`, `main_controller.dart`
* `lib/utilities/color.dart` & `lib/routes/page_route.dart` + `route_name.dart`

#### B. Penjelasan Kode & Logika Teknis:
1. **Modul Profil Pengguna (`profile_page.dart` & `profile_controller.dart`):**
   * `final RxMap<String, dynamic> user`: State profil pengguna (*Nama, Email, Status, Nomor Telepon, Kampus, Bio, Kunjungan, Ulasan*).
   * `buildAvatarWidget(double size)`: Helper widget pembuat avatar lingkaran konsisten dengan inisial nama pengguna.
   * `void updateProfile(...)`: Memperbarui data pengguna secara real-time dan memanggil `user.refresh()` sehingga seluruh tampilan profil ter-update seketika.
   * `profile_page.dart` menampilkan kartu statistik interaktif (jumlah spot dikunjungi, bookmark tersimpan, review dibuat) serta switch toggle push notifikasi.
2. **Form Edit Profil Interaktif (`edit_profile_page.dart`):**
   * Form pengisian data menggunakan `TextEditingController` untuk setiap field (nama, status, email, phone, kampus, bio).
   * Tombol simpan yang memvalidasi kelengkapan data sebelum mengirim pembaruan ke `ProfileController` dan kembali ke halaman sebelumnya dengan feedback snackbar.
3. **Sistem Notifikasi Card-Based (`notification_page.dart` & `notification_controller.dart`):**
   * Menampilkan daftar notifikasi bersih berbasis kartu (ajakan nongki baru, balasan komentar, promo kafe mitra).
   * Filter kategori notifikasi reaktif (*Semua*, *Aktivitas*, *Promo*) yang dikelola oleh `NotificationController`.
4. **Shell Navigasi Utama (`main_page.dart` & `main_controller.dart`):**
   * Menggunakan `IndexedStack` untuk mempertahankan state tiap halaman tanpa reload ulang.
   * Mengelola 5 tab navigasi: *Beranda*, *Eksplor*, *Feeds Komunitas*, *Bookmark*, dan *Profil*.
   * Mengatur indikator aktif, efek elevasi, dan warna ikon navigasi.
5. **Standarisasi Warna & Routing Global (`color.dart` & `page_route.dart`):**
   * `AppColor`: File utilitas tunggal berisi seluruh token warna semantik aplikasi (`primary`, `secondary`, `surface`, `border`, `textHeading`, `textBody`, dll.) untuk mencegah hardcoded hex color.
   * `AppRoute` & `RouteName`: Sistem konfigurasi routing terpusat menggunakan GetX named route (`GetPage`) dengan binding controller modular.

---

## 📅 Rencana Kerja & Milestone (Sprint Timeline)

| Tahap | Aktivitas Utama | Output | Penanggung Jawab |
|:---:|:---|:---|:---:|
| **Sprint 1** | Setup Arsitektur GetX, Routing & Semantic Colors | Folder modular, `color.dart`, `route_name.dart`, shell `main_page.dart` | Anggota 6 didukung tim |
| **Sprint 2** | Pembuatan Layout UI (Views & Pages) | 6 Halaman utama selesai dibuat dengan StatelessWidget murni | Seluruh Anggota (1–6) |
| **Sprint 3** | Implementasi Controller & State Reaktif | Logika pencarian, filter, bookmark, like, dan form edit profil | Seluruh Anggota (1–6) |
| **Sprint 4** | Fitur Khusus: Ajakan Nongkrong & Bottom Sheets | Fitur ajakan di feeds, modal create post, comments sheet, tambah tempat | Anggota 1 & Anggota 2 |
| **Sprint 5** | Panduan Rute Transit & Sinkronisasi Bookmark | Rute angkot/TMP per titik awal, auto-carousel, sinkronisasi bookmark | Anggota 4 & Anggota 5 |
| **Sprint 6** | Code Polish, Testing & Dokumentasi Laporan | `flutter analyze` 0 error, pembersihan komentar kode, penyusunan laporan Tubes | Seluruh Anggota (1–6) |

---

## 🎯 Standar Kualitas & Kesepakatan Tim

1. **Prinsip Arsitektur:** Seluruh halaman menggunakan `StatelessWidget` murni dengan `Obx` untuk pembaruan komponen reaktif.
2. **Konsistensi Warna:** Tidak menggunakan hardcoded color Hex; seluruh warna wajib merujuk ke `AppColor.*` pada `lib/utilities/color.dart`.
3. **Kebersihan Kode:** Kode harus bersih tanpa dead code, tanpa komentar yang mengotori file, dan lolos uji analisis tanpa error.
4. **Kolaborasi Seimbang:** Setiap anggota bertanggung jawab penuh atas modulnya masing-masing serta saling mereviu saat proses integrasi.
