# 📸 SnapAttend v3.2.6 — Sistem Presensi Wajah Cerdas Terpadu Berbasis AI
### Universitas Negeri Malang (UM)

<div align="center">

![SnapAttend Release](https://img.shields.io/badge/Release-SnapAttend--v3.2.6.apk-00C853?style=for-the-badge&logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-0.100+-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![InsightFace](https://img.shields.io/badge/InsightFace-ArcFace%20Buffalo__L-FF6F00?style=for-the-badge&logo=scikitlearn&logoColor=white)
![Google ML Kit](https://img.shields.io/badge/Google%20ML%20Kit-Live%20Vision-4285F4?style=for-the-badge&logo=google&logoColor=white)
![SQLite WAL](https://img.shields.io/badge/SQLite-WAL%20Mode-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

<p align="center">
  <h3><b>"Satu Jepretan Kelas Cerdas, Presensi Akurat Tanpa Titip Absen"</b></h3>
  <b>Solusi Mutakhir Presensi Perkuliahan Terpadu Berbasis Deep Learning Multi-Face Recognition, Live Sensor HUD (Pitch, Yaw, Roll), Auto-Capture Hands-Free, Gamifikasi Poin Disiplin Mahasiswa, dan Kemandirian Jaringan 100% Offline.</b>
</p>

</div>

---

## 📌 Sekilas Keunggulan SnapAttend v3.2.6

* 📸 **Presensi Kelas Cepat (1–2 Jepretan Foto)**: Dosen cukup memotret ruangan kelas satu kali. Seluruh mahasiswa di ruangan langsung teridentifikasi secara simultan.
* ⚡ **Batch Multi-Face Deep Learning Engine**: InsightFace Buffalo_L mengekstrak 512-dimensi vektor *ArcFace* dengan toleransi tinggi terhadap pencahayaan, sudut pandang, dan aksesoris (kacamata/hijab).
* 🎯 **Algoritma Hungarian Bipartite Matching**: Menjamin penugasan 1-to-1 optimal antara wajah di foto dan data roster kelas tanpa risiko mahasiswa ganda atau salah orang.
* 🧭 **Live Sensor HUD X, Y, Z & Hands-Free Auto-Capture**: Bimbingan registrasi 5 pose wajah mandiri dengan visualisasi sensor kemiringan (*Pitch, Yaw, Roll*) dan pemotretan otomatis saat posisi terkunci `[PAS]`.
* 🏆 **Gamifikasi Papan Peringkat (Leaderboard Disiplin)**: Mahasiswa mendapatkan reward kedisiplinan otomatis (+10 Poin Hadir / -10 Poin Alpa) yang terpantau pada leaderboard kelas.
* 🛡️ **Zero Quota & Bebas Hambatan Jaringan**: Berjalan 100% lokal melalui kabel USB ADB Tunnel maupun jaringan Wi-Fi LAN kampus.

---

## 🖼️ Tampilan Utama Antarmuka

| 1. Dashboard Dosen | 2. Kamera Presensi AI Kelas | 3. Dashboard Mahasiswa |
| :---: | :---: | :---: |
| <img src="../docs/images/snapattend/dosen_04_beranda_statistik.jpeg" width="220" alt="Dashboard Dosen"/> | <img src="../docs/images/snapattend/dosen_13_kamera_presensi_ai.jpeg" width="220" alt="Kamera AI Dosen"/> | <img src="../docs/images/snapattend/mahasiswa_01_dashboard.jpeg" width="220" alt="Dashboard Mahasiswa"/> |
| *Ringkasan statistik kelas & jadwal harian.* | *Deteksi multi-wajah live stream kelas.* | *Laporan persentase kehadiran & status.* |

---

## 🔌 3 Jalur Penggunaan & Boot Sistem

Sistem SnapAttend menyediakan **3 opsi jalur fleksibel** untuk menjalankan (*booting*) server dan aplikasi di lingkungan perkuliahan:

### 🟢 Jalur 1: Opsi 1-Klik Otomatis (.bat Script) — *Paling Mudah*
Cocok untuk Dosen atau Pengguna Windows tanpa perlu membuka terminal atau mengetik perintah:
1. **Jalankan Server Backend AI**: Dobel klik 👉 **`JALANKAN_SERVER.bat`** *(Server FastAPI otomatis mendeteksi IP Wi-Fi laptop & aktif di port 8000)*.
2. **Pasang Aplikasi ke HP Android**:
   * **Pasang Cepat APK Siap Pakai**: Dobel klik 👉 **`scripts\snapattend\INSTALL_SNAPATTEND.bat`** *(APK `releases\snapattend\SnapAttend-v3.2.6.apk` langsung terpasang ke HP)*.
   * **Kompilasi Ulang**: Dobel klik 👉 **`scripts\snapattend\BUILD_SNAPATTEND.bat`** *(Build Flutter release & otomatis install)*.
3. **Hubungkan Port USB**: Dobel klik 👉 **`HUBUNGKAN_USB.bat`** *(Membuka reverse tunnel ADB port 8000)*.
4. **Buka Aplikasi**: Login menggunakan akun Dosen (`ashar@um.ac.id`) atau Mahasiswa (`asyam.um.ac.id`).

---

### 💻 Jalur 2: Opsi Manual CLI / Terminal (CMD & PowerShell)
Cocok bagi pengembang atau administrator yang ingin melihat log streaming server dan debugging aplikasi:
```powershell
# 1. Jalankan Backend Server (FastAPI + InsightFace)
cd d:\ABSAR-Face-Attendance\backend
.\.venv\Scripts\Activate.ps1
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

# 2. Buka Port Reverse ADB (di jendela terminal baru)
adb reverse tcp:8000 tcp:8000

# 3. Jalankan Aplikasi Mobile Flutter
cd d:\ABSAR-Face-Attendance\mobile_snapattend
flutter run -d <DEVICE_ID>
```
> Server aktif di `http://localhost:8000` | Dokumentasi Swagger UI: `http://localhost:8000/docs`

---

### ⚡ Jalur 3: Opsi USB Reverse Tunnel / Portable Boot (100% Offline Tanpa Internet)
Sangat ideal saat perkuliahan berlangsung di ruang kelas tanpa Wi-Fi, sinyal lemah, atau jaringan kampus menerapkan *AP Client Isolation*:
1. **Hubungkan HP ke Laptop**: Sambungkan kabel data USB Type-C (pastikan *USB Debugging* aktif).
2. **Aktifkan Jalur Data**: Dobel klik **`HUBUNGKAN_USB.bat`** (atau ketik `adb reverse tcp:8000 tcp:8000`).
3. **Konfigurasi di Aplikasi HP**:
   * Buka aplikasi SnapAttend &rarr; Klik ikon gerigi **Pengaturan Server (⚙️)** di pojok kanan atas.
   * Pilih preset **"Koneksi USB / Localhost (http://127.0.0.1:8000)"** &rarr; Klik **Simpan & Tes Koneksi**.
   * Muncul status hijau: `Koneksi Berhasil! Status: ok • Model: true`.
4. **Keunggulan**: Latensi super rendah (< 5ms), transfer foto instan, dan 100% hemat kuota.

---

## 📂 Galeri Antarmuka Lengkap (Klik untuk Membuka)

<details>
<summary><b>🎓 Klik di Sini untuk Membuka Galeri Lengkap Role Mahasiswa (7 Layar Berurutan)</b></summary>
<br>

### A. Dashboard & Jadwal Kelas Mahasiswa
| 1. Dashboard Utama | 2. Daftar Kelas Hari Ini | 3. Riwayat Kehadiran Terbaru |
| :---: | :---: | :---: |
| <img src="../docs/images/snapattend/mahasiswa_01_dashboard.jpeg" width="220" alt="Dashboard Mahasiswa"/> | <img src="../docs/images/snapattend/mahasiswa_02_kelas_hari_ini.jpeg" width="220" alt="Kelas Hari Ini"/> | <img src="../docs/images/snapattend/mahasiswa_03_history_terbaru.jpeg" width="220" alt="Riwayat Terbaru"/> |
| *Persentase kehadiran 85% (Donut Chart), chip status Hadir (11), Sakit (0), Izin (0), Alpa (2).* | *Jadwal kuliah aktif hari ini: Visual Game Komputer (VGK), ruang kelas & jam kuliah.* | *Riwayat sesi perkuliahan terbaru beserta status kehadiran mahasiswa.* |

### B. Kalender Kehadiran, Profil & Bantuan
| 4. Kalender Riwayat Interaktif | 5. Profil Mahasiswa & Biometrik | 6. Informasi Akun Akademik | 7. Bantuan & Tanya Jawab (FAQ) |
| :---: | :---: | :---: | :---: |
| <img src="../docs/images/snapattend/mahasiswa_04_riwayat_kalender.jpeg" width="180" alt="Kalender Riwayat"/> | <img src="../docs/images/snapattend/mahasiswa_05_profil.jpeg" width="180" alt="Profil Mahasiswa"/> | <img src="../docs/images/snapattend/mahasiswa_06_detail_akun.jpeg" width="180" alt="Detail Akun"/> | <img src="../docs/images/snapattend/mahasiswa_07_faq_bantuan.jpeg" width="180" alt="FAQ Bantuan"/> |
| *Kalender bulanan interaktif dengan penanda kehadiran sesi per tanggal.* | *Status biometrik: Wajah Terdaftar InsightFace 512-D & tombol update wajah.* | *Rincian identitas resmi: Email kampus, NIM, Program Studi S1 Teknik Informatika.* | *Bottom sheet panduan jika wajah tidak terdeteksi atau cara perbarui foto.* |

</details>

<br>

<details>
<summary><b>👨‍🏫 Klik di Sini untuk Membuka Galeri Lengkap Role Dosen (23 Layar Berurutan)</b></summary>
<br>

### A. Login & Konfigurasi Jaringan Server
| 1. Login SnapAttend | 2. Login Mode Wi-Fi | 3. Pengaturan Server & IP |
| :---: | :---: | :---: |
| <img src="../docs/images/snapattend/dosen_01_login.jpeg" width="220" alt="Login Dosen"/> | <img src="../docs/images/snapattend/dosen_02_login_wifi.jpeg" width="220" alt="Login Wi-Fi"/> | <img src="../docs/images/snapattend/dosen_03_pengaturan_server.jpeg" width="220" alt="Pengaturan IP"/> |
| *Autentikasi resmi akun Dosen dengan kredensial kampus UM.* | *Indikator status jaringan: Mode Wi-Fi Aktif di bilah header.* | *Uji koneksi backend real-time dengan preset Wi-Fi LAN dan USB Tunnel.* |

### B. Dashboard Dosen & Manajemen Kelas
| 4. Dashboard Dosen | 5. Jadwal Perkuliahan Hari Ini | 6. Manajemen Kelas & Roster | 7. Modal Tambah Kelas Baru |
| :---: | :---: | :---: | :---: |
| <img src="../docs/images/snapattend/dosen_04_beranda_statistik.jpeg" width="180" alt="Dashboard Dosen"/> | <img src="../docs/images/snapattend/dosen_05_jadwal_hari_ini.jpeg" width="180" alt="Jadwal Hari Ini"/> | <img src="../docs/images/snapattend/dosen_06_manajemen_kelas.jpeg" width="180" alt="Manajemen Kelas"/> | <img src="../docs/images/snapattend/dosen_07_tambah_kelas.jpeg" width="180" alt="Tambah Kelas"/> |
| *Statistik utama: 10 Kelas, 156 Mahasiswa, 96 Vektor Wajah Terdaftar.* | *Daftar mata kuliah harian dengan akses cepat tombol presensi.* | *Filter mata kuliah per hari, tombol kelola Roster, Poin, dan Presensi.* | *Form penambahan mata kuliah: Kode kelas (# TIF-101), Ruangan, dan Jam.* |

### C. Alur Pembuatan Sesi Presensi Perkuliahan
| 8. Form Sesi Baru | 9. Pilihan Dropdown Kelas | 10. Konfirmasi Sesi Siap | 11. Sesi & Roster Peserta | 12. Peringatan Cerdas Wajah |
| :---: | :---: | :---: | :---: | :---: |
| <img src="../docs/images/snapattend/dosen_08_mulai_presensi_form.jpeg" width="150" alt="Form Sesi Baru"/> | <img src="../docs/images/snapattend/dosen_09_dropdown_pilih_kelas.jpeg" width="150" alt="Dropdown Kelas"/> | <img src="../docs/images/snapattend/dosen_10_sesi_siap.jpeg" width="150" alt="Sesi Siap"/> | <img src="../docs/images/snapattend/dosen_11_sesi_presensi_roster.jpeg" width="150" alt="Sesi Roster"/> | <img src="../docs/images/snapattend/dosen_12_warning_wajah_belum_daftar.jpeg" width="150" alt="Warning Belum Daftar"/> |
| *Penentuan pertemuan ke-, tanggal, dan waktu perkuliahan.* | *Pemilihan mata kuliah aktif yang diampu oleh Dosen.* | *Konfirmasi jumlah mahasiswa dan kesiapan data biometrik.* | *Daftar mahasiswa sesi presensi dengan status awal Belum Hadir.* | *Notifikasi peringatan jika ada mahasiswa yang belum merekam wajah.* |

### D. Kamera Multi-Face AI & Hasil Pengenalan Wajah
| 13. Kamera Presensi AI Kelas | 14. Hasil Presensi Final (Hadir AI) | 15. Verifikasi Kehadiran Roster |
| :---: | :---: | :---: |
| <img src="../docs/images/snapattend/dosen_13_kamera_presensi_ai.jpeg" width="220" alt="Kamera AI"/> | <img src="../docs/images/snapattend/dosen_14_hasil_presensi_selesai.jpeg" width="220" alt="Hasil Presensi Final"/> | <img src="../docs/images/snapattend/dosen_15_hasil_presensi_scroll.jpeg" width="220" alt="Roster Hadir AI"/> |
| *Viewfinder kamera dengan panduan grid dan deteksi multi-wajah.* | *Hasil komputasi AI: Badge hijau Hadir (AI) terverifikasi instan.* | *Pemeriksaan daftar mahasiswa yang telah hadir secara transparan.* |

### E. Gamifikasi Papan Peringkat (Leaderboard Disiplin)
| 16. Papan Peringkat (Peringkat 1–5 Medali) | 17. Papan Peringkat (Peringkat 6–13) |
| :---: | :---: |
| <img src="../docs/images/snapattend/dosen_16_papan_peringkat_top.jpeg" width="250" alt="Leaderboard Top 5"/> | <img src="../docs/images/snapattend/dosen_17_papan_peringkat_lanjutan.jpeg" width="250" alt="Leaderboard Lanjutan"/> |
| *Peringkat teratas mahasiswa dengan trofi Emas, Perak, Perunggu (+10 Poin Hadir).* | *Tampilan skor kedisiplinan berkeadilan untuk seluruh anggota kelas.* |

### F. Rekapitulasi Riwayat & Profil Dosen
| 18. Riwayat Presensi Mingguan | 19. Rekap Persentase Kehadiran | 20. Arsip Sesi Perkuliahan | 21. Profil Dosen Pengampu | 22. Pengaturan Threshold AI | 23. Bantuan & Logout |
| :---: | :---: | :---: | :---: | :---: | :---: |
| <img src="../docs/images/snapattend/dosen_18_riwayat_presensi_mingguan.jpeg" width="125" alt="Riwayat Mingguan"/> | <img src="../docs/images/snapattend/dosen_19_riwayat_presensi_tengah.jpeg" width="125" alt="Persentase Kehadiran"/> | <img src="../docs/images/snapattend/dosen_20_riwayat_presensi_bawah.jpeg" width="125" alt="Arsip Sesi"/> | <img src="../docs/images/snapattend/dosen_21_profil_dosen.jpeg" width="125" alt="Profil Dosen"/> | <img src="../docs/images/snapattend/dosen_22_profil_konfigurasi.jpeg" width="125" alt="Threshold AI"/> | <img src="../docs/images/snapattend/dosen_23_faq_bantuan_logout.jpeg" width="125" alt="FAQ & Logout"/> |
| *Filter sesi Semua, Selesai, dan Berlangsung.* | *Tingkat kehadiran kelas (100%, 75%, 37%).* | *Daftar arsip seluruh sesi kelas.* | *Informasi NIP, Program Studi, & Biometrik.* | *Pengaturan ambang batas Cosine (0.45).* | *FAQ kendala dan tombol keluar aman.* |

</details>

---

## 🛠️ Detail Teknis & Spesifikasi Sistem (Klik untuk Membuka)

<details>
<summary><b>🏗️ Klik di Sini untuk Melihat Arsitektur Sistem & Alur Algoritma Hungarian</b></summary>
<br>

```mermaid
flowchart TD
    subgraph MobileApp [Aplikasi Mobile Android SnapAttend]
        A[Dosen Membuka Sesi Presensi] --> B[Kamera Presensi Kelas]
        B -->|Live Frame ML Kit| B1[Live Face Circles & Counter]
        B -->|Shutter Multi-Capture| C[Kompresi EXIF & Header Paket]
        C -->|POST /attendance/recognize| D[Kirim ke Server Backend]
        I[Menerima Hasil JSON Presensi] --> J[Render Badge Hadir AI & Rekap]
        J --> K[Finalisasi Sesi & Kunci Presensi]
    end

    subgraph BackendServer [Server AI FastAPI & InsightFace Engine]
        D --> E[Ekstraksi Citra Ruangan Kelas]
        E --> F[InsightFace Buffalo_L: Face Detection & Alignment]
        F --> G[Ekstraksi Vektor ArcFace 512-Dimensi]
        G --> H[Hungarian Bipartite Graph Matching vs Database]
        H --> I
        K --> L[Kalkulasi Poin Disiplin: +10 Hadir / -10 Alpa]
        L --> M[(Database SQLite: presensi.db)]
    end
```

### Algoritma Pencocokan Hungarian (Bipartite Graph Matching)
Untuk mencegah kesalahan di mana dua mahasiswa yang mirip tertukar atau satu mahasiswa diabsen dua kali pada dua wajah berdekatan:
$$\min \sum_{i=1}^{M} \sum_{j=1}^{N} C_{ij} X_{ij}$$
* $C_{ij} = 1 - \cos(\mathbf{e}_i, \mathbf{d}_j)$ adalah jarak kosinus antara embedding wajah tangkapan kamera ($\mathbf{e}_i$) dan embedding database ($\mathbf{d}_j$).
* Algoritma Hungarian menemukan pemetaan global optimal 1-to-1 dengan kompleksitas $\mathcal{O}(V^3)$ yang dieksekusi dalam waktu < 20 milidetik.

</details>

<br>

<details>
<summary><b>📡 Klik di Sini untuk Melihat Dokumentasi Endpoint RESTful API Backend</b></summary>
<br>

| Metode | Endpoint | Deskripsi Fungsi | Status HTTP |
| :---: | :--- | :--- | :---: |
| `GET` | `/health` | Pengecekan kondisi server & kesiapan model InsightFace | `200 OK` |
| `POST` | `/auth/login` | Login Dosen / Mahasiswa dengan hashing kata sandi aman | `200 OK` |
| `POST` | `/auth/register` | Pendaftaran akun pengguna baru | `201 Created` |
| `GET` | `/classes` | Mengambil seluruh daftar mata kuliah aktif | `200 OK` |
| `POST` | `/classes` | Membuat mata kuliah baru beserta jadwal | `201 Created` |
| `POST` | `/classes/{id}/roster/csv` | Impor data mahasiswa kelas secara massal dari berkas CSV | `200 OK` |
| `GET` | `/students/lookup` | Memeriksa keberadaan NIM mahasiswa di database | `200 OK` |
| `POST` | `/students/{id}/faces` | Mendaftarkan 5 vektor biometrik pose wajah mahasiswa | `201 Created` |
| `POST` | `/sessions` | Membuka sesi presensi perkuliahan baru | `201 Created` |
| `GET` | `/sessions/{id}` | Mengambil data kehadiran sesi real-time | `200 OK` |
| `POST` | `/attendance/recognize` | Ekstraksi InsightFace multi-wajah & pencocokan Hungarian | `200 OK` |
| `POST` | `/sessions/{id}/finalize` | Menutup sesi, mengunci kehadiran, dan update poin | `200 OK` |
| `GET` | `/points?class_id={id}` | Leaderboard poin kedisiplinan mahasiswa per kelas | `200 OK` |

</details>

<br>

<details>
<summary><b>📁 Klik di Sini untuk Melihat Struktur Direktori Repositori Proyek</b></summary>
<br>

```text
ABSAR-Face-Attendance/
├── JALANKAN_SERVER.bat                  # 1-Klik Jalankan Server Backend AI Bersama
├── HUBUNGKAN_USB.bat                    # 1-Klik Hubungkan Port Reverse Tunnel USB (8000)
├── README.md                            # Dokumentasi Utama Proyek (Fokus SnapAttend v3.2.6)
├── README_ABSAR.md                      # Dokumentasi Khusus ABSAR (Terpisah Aman)
│
├── backend/                             # Server Backend AI Bersama (FastAPI & InsightFace)
│   ├── app/
│   │   ├── core/                        # Konfigurasi Database Engine & Keamanan Hashing
│   │   ├── models/                      # Definisi Model Tabel SQLAlchemy ORM
│   │   ├── routers/                     # Endpoint API (Auth, Attendance, Classes, Points, Students)
│   │   ├── schemas/                     # Skema Validasi Data Pydantic
│   │   ├── services/                    # Mesin InsightFace AI ArcFace & Solver Hungarian
│   │   └── main.py                      # Titik Masuk Utama Server FastAPI
│   ├── .env                             # Hyperparameter Ambang Batas Pengenalan (Threshold)
│   ├── presensi.db                      # Database SQLite Utama (Mode WAL Terpadu)
│   ├── requirements.txt                 # Dependensi Pustaka Python
│   └── reset_db.py                      # Utilitas Pembersih & Reset Database
│
├── mobile_snapattend/                   # Kode Sumber Android SnapAttend (com.um.snapattend)
│   ├── android/app/build.gradle.kts     # Package ID: com.um.snapattend
│   ├── lib/                             # Antarmuka Dual-Role Dosen & Mahasiswa
│   └── pubspec.yaml                     # Dependensi Mobile Flutter
│
├── mobile_absar/                        # Kode Sumber Android ABSAR (com.absar.attendance)
│
├── releases/                            # Berkas APK Rilis Siap Pasang (Terpisah Jelas)
│   ├── snapattend/
│   │   └── SnapAttend-v3.2.6.apk        # APK Resmi SnapAttend v3.2.6
│   └── absar/
│       └── ABSAR-Face-Attendance.apk    # APK Resmi ABSAR
│
├── scripts/                             # Skrip Otomatisasi .bat Terpisah per Aplikasi
│   ├── snapattend/
│   │   ├── BUILD_SNAPATTEND.bat         # Build & Deploy SnapAttend ke HP
│   │   └── INSTALL_SNAPATTEND.bat       # Pasang Cepat APK SnapAttend via ADB
│   └── absar/
│       ├── BUILD_ABSAR.bat              # Build & Deploy ABSAR ke HP
│       ├── INSTALL_ABSAR.bat            # Pasang Cepat APK ABSAR via ADB
│       └── LIHAT_DATA_SANTRI.bat        # Buka Dashboard Visual Status Wajah
│
├── data/                                # Dataset Roster CSV & Arsip Backup DB
│   ├── snapattend/                      # anggota_kelompok.csv, team.csv
│   ├── absar/                           # santri_absar.csv
│   └── backups/                         # Arsip cadangan database lama
│
├── tools/                               # Utilitas Python & Dashboard Visual HTML
│   ├── lihat_data.py
│   └── DASHBOARD_SANTRI.html
│
└── docs/                                # Seluruh Dokumen, Laporan, PPT & Aset Visual
    ├── snapattend/                      # Laporan Proyek (DOCX/PDF), PPT, Proposal, & Spec
    ├── absar/                           # Proposal Lomba ABSAR & arsip screenshot mentah
    ├── assets/                          # Aset grafis umum (Logo UM)
    └── images/
        ├── snapattend/                  # 30 Tangkapan Layar Resmi SnapAttend (README)
        └── absar/                       # Tangkapan Layar Demo ABSAR
```

</details>

---

## 👥 Tim Pengembang & Lisensi

Platform presensi cerdas **SnapAttend v3.2.6** dirancang dan dikembangkan oleh mahasiswa Program Studi S1 Teknik Informatika, Fakultas Teknik, **Universitas Negeri Malang (UM)**:

* 👨‍💻 **Ketua Tim & Pengembang**: **Asyam Sakhi Maulana** (NIM: `240535600363`)
* 👨‍💻 **Anggota Tim & Pengembang**: **Daffa Aleia Amrita Waskitha** (NIM: `240535612453`)
* 🏛️ **Institusi**: S1 Teknik Informatika, Departemen Teknik Elektro dan Informatika, Fakultas Teknik, **Universitas Negeri Malang (UM)**
* 📄 **Lisensi**: Terdistribusi secara terbuka di bawah lisensi resmi [MIT License](LICENSE).

<div align="center">
  <sub><b>SnapAttend v3.2.6</b> — <i>"Satu Jepretan Kelas Cerdas, Presensi Akurat Tanpa Titip Absen"</i> • Universitas Negeri Malang.</sub>
</div>
