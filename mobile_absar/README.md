# 👁️ ABSAR (أَبْصَار) — Next-Gen AI Vision for Classroom Attendance

<div align="center">

![ABSAR Release](https://img.shields.io/badge/Release-ABSAR--Face--Attendance.apk-00C853?style=for-the-badge&logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-0.100+-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![InsightFace](https://img.shields.io/badge/InsightFace-ArcFace%20Buffalo__L-FF6F00?style=for-the-badge&logo=scikitlearn&logoColor=white)
![Google ML Kit](https://img.shields.io/badge/Google%20ML%20Kit-Live%20Vision-4285F4?style=for-the-badge&logo=google&logoColor=white)
![SQLite WAL](https://img.shields.io/badge/SQLite-WAL%20Mode-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

<p align="center">
  <h3><b>"Satu Jepretan Kelas Tanpa Titip Absen"</b></h3>
  <b>Solusi Mutakhir Presensi Kelas & Halaqah Cepat, Akurat, dan Berkeadilan Menggunakan Deep Learning Multi-Face Recognition, Live Sensor HUD (X, Y, Z), Auto-Capture Hands-Free, Gamifikasi Poin Disiplin Santri, serta Dukungan Operasi 100% Offline.</b>
</p>

</div>

---

## 💡 Filosofi Nama & Keunggulan Utama ABSAR

**ABSAR** diangkat dari akar kata bahasa Arab ***Abshār* (أَبْصَار)** yang bermakna **"penglihatan mendalam / pandangan batin yang tajam"**, dipadukan dengan teknologi *Computer Vision* dan *Edge AI*:

* 📸 **Hanya Butuh 1–2 Kali Jepret Foto Kelas**: Ustadz cukup mengarahkan kamera ke ruang kelas/halaqah; seluruh santri terdeteksi secara bersamaan.
* ⚡ **Batch Multi-Face Deep Learning Engine**: Mesin *InsightFace Buffalo_L* mendeteksi puluhan wajah dalam resolusi tinggi, mengekstrak vektor *ArcFace* 512-dimensi, dan mencocokkannya instan ke basis data.
* 🎯 **Algoritma Hungarian Bipartite Matching**: Menjamin pemetaan optimal 1-to-1 sehingga tidak ada santri ganda yang terabsensi pada dua wajah berdekatan.
* 🧭 **Live Sensor HUD X, Y, Z & Auto-Capture Hands-Free**: Memandu pendaftaran 5 pose wajah santri dengan sudut kemiringan (*Pitch, Yaw, Roll*) real-time dan penjepretan otomatis saat posisi terkunci `[PAS]`.
* 🏆 **Sistem Poin Disiplin & Papan Peringkat**: Mengintegrasikan reward kehadiran (+10 poin hadir, -10 poin jika alpa) pada Leaderboard kelas untuk memotivasi kedisiplinan santri.
* 🛡️ **Kemandirian Infrastruktur Offline (Zero Internet Dependency)**: Dapat berjalan 100% lokal melalui kabel USB Reverse Tunnel maupun jaringan Wi-Fi LAN ma'had/madrasah tanpa khawatir kuota maupun firewall.

---

## 🖼️ Tampilan Utama Antarmuka ABSAR

| 1. Beranda Ustadz / Pengajar | 2. Kamera Presensi AI Kelas | 3. Beranda Santri |
| :---: | :---: | :---: |
| <img src="../docs/images/absar/ustadz_07_beranda_dashboard.jpg" width="220" alt="Beranda Ustadz ABSAR"/> | <img src="../docs/images/absar/ustadz_13_kamera_presensi_ai.jpg" width="220" alt="Kamera AI ABSAR"/> | <img src="../docs/images/absar/santri_03_beranda_dashboard.jpg" width="220" alt="Beranda Santri ABSAR"/> |
| *Ringkasan total kelas, santri, kesiapan biometrik, & jadwal harian.* | *Deteksi multi-wajah ruang halaqah dengan pelacakan langsung.* | *Persentase kehadiran 85% (Donut Chart) & daftar jadwal halaqah.* |

---

## 🔌 3 Jalur Penggunaan & Boot Sistem

Sistem **ABSAR** berbagi mesin server backend AI terpadu bersama SnapAttend, namun berjalan pada aplikasi Android mandiri (`com.absar.attendance`) dengan 3 jalur eksekusi fleksibel:

### 🟢 Jalur 1: Opsi 1-Klik Otomatis (.bat Script) — *Paling Praktis*
1. **Jalankan Server Backend AI**: Dobel klik 👉 **`JALANKAN_SERVER.bat`** di direktori utama *(otomatis mendeteksi IP Wi-Fi laptop & mengaktifkan FastAPI Port 8000)*.
2. **Pasang Aplikasi ABSAR ke HP Android**:
   * **Pasang Cepat APK Siap Pakai**: Dobel klik 👉 **`scripts\absar\INSTALL_ABSAR.bat`** *(memasang `releases\absar\ABSAR-Face-Attendance.apk`)*.
   * **Build Ulang dari Source Code**: Dobel klik 👉 **`scripts\absar\BUILD_ABSAR.bat`** *(kompilasi Flutter release `mobile_absar` + deploy otomatis)*.
3. **Pantau Data Santri via Browser (Opsional)**: Dobel klik 👉 **`scripts\absar\LIHAT_DATA_SANTRI.bat`** untuk membuka dashboard visual kelengkapan wajah & rekap presensi.
4. **Hubungkan Jalur USB**: Dobel klik 👉 **`HUBUNGKAN_USB.bat`** *(membuka port tunnel `adb reverse tcp:8000 tcp:8000`)*.

---

### 💻 Jalur 2: Opsi Manual CLI / Terminal (CMD & PowerShell)
```powershell
# 1. Jalankan Backend Server (FastAPI + InsightFace)
cd d:\ABSAR-Face-Attendance\backend
.\.venv\Scripts\Activate.ps1
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

# 2. Buka Port Reverse ADB (di jendela terminal baru)
adb reverse tcp:8000 tcp:8000

# 3. Jalankan / Build Aplikasi Mobile ABSAR
cd d:\ABSAR-Face-Attendance\mobile_absar
flutter run -d <DEVICE_ID>
```
> Server aktif di `http://localhost:8000` | Swagger UI Docs: `http://localhost:8000/docs`

---

### ⚡ Jalur 3: Opsi USB Reverse Tunnel / Portable Boot (100% Offline Tanpa Internet)
Sangat ideal untuk ruang halaqah/ma'had tanpa Wi-Fi atau jaringan yang memblokir koneksi antar-perangkat (*AP Client Isolation*):
1. Sambungkan HP ke laptop via kabel data USB Type-C (*USB Debugging* aktif).
2. Dobel klik **`HUBUNGKAN_USB.bat`** (atau jalankan `adb reverse tcp:8000 tcp:8000`).
3. Di layar login aplikasi **ABSAR**, ketuk ikon gerigi **Pengaturan Server (⚙️)** &rarr; pilih preset **"Koneksi USB / Localhost (`http://127.0.0.1:8000`)"** &rarr; tekan **Simpan & Tes Koneksi** hingga muncul notifikasi hijau `Koneksi Berhasil! Status: ok • Model: true`.

---

## 📂 Galeri Antarmuka Lengkap (Klik untuk Membuka)

<details>
<summary><b>🎓 Klik di Sini untuk Membuka Galeri Lengkap Role Santri (8 Layar Berurutan)</b></summary>
<br>

### A. Pendaftaran Akun Profil Santri
| 1. Pengisian Data Profil Santri | 2. Lanjutan Email, Sandi & Buat Akun |
| :---: | :---: |
| <img src="../docs/images/absar/santri_01_daftar_profil_atas.jpg" width="230" alt="Daftar Profil Santri Atas"/> | <img src="../docs/images/absar/santri_02_daftar_profil_bawah.jpg" width="230" alt="Daftar Profil Santri Bawah"/> |
| *Input Nama Lengkap, NIS (Nomor Induk Santri), dan Pondok Pesantren / Ma'had.* | *Melengkapi email lembaga dan kata sandi akun santri baru.* |

### B. Dashboard Kehadiran & Jadwal Halaqah
| 3. Beranda Utama Santri | 4. Jadwal & History Terbaru | 5. Kalender Riwayat Kehadiran |
| :---: | :---: | :---: |
| <img src="../docs/images/absar/santri_03_beranda_dashboard.jpg" width="210" alt="Beranda Santri"/> | <img src="../docs/images/absar/santri_04_jadwal_history_terbaru.jpg" width="210" alt="Jadwal & History Santri"/> | <img src="../docs/images/absar/santri_05_riwayat_kalender.jpg" width="210" alt="Kalender Kehadiran Santri"/> |
| *Laporan kehadiran 85% (Donut Chart), chip Hadir (11), Sakit (0), Izin (0), Alpa (2).* | *Daftar seluruh kelas harian serta log sesi presensi terbaru.* | *Kalender bulanan interaktif untuk memantau riwayat hadir per tanggal.* |

### C. Profil Biometrik, Detail Akun & Bantuan
| 6. Profil Santri & Status Wajah | 7. Detail Informasi Akun | 8. Bantuan & FAQ Sistem |
| :---: | :---: | :---: |
| <img src="../docs/images/absar/santri_06_profil_santri.jpg" width="210" alt="Profil Santri"/> | <img src="../docs/images/absar/santri_07_detail_akun.jpg" width="210" alt="Detail Akun Santri"/> | <img src="../docs/images/absar/santri_08_bantuan_faq.jpg" width="210" alt="Bantuan FAQ Santri"/> |
| *Status biometrik "Wajah Terdaftar" beserta tombol perbarui 5 pose wajah.* | *Rincian email, NIS santri, lembaga/prodi, dan status akun aktif.* | *Panduan pemecahan kendala deteksi wajah dan pembaruan foto.* |

</details>

<br>

<details>
<summary><b>👨‍🏫 Klik di Sini untuk Membuka Galeri Lengkap Role Ustadz / Pengajar (18 Layar Berurutan)</b></summary>
<br>

### A. Login Resmi ABSAR & Konfigurasi Server Nirkabel / USB
| 1. Login (Mode Wi-Fi Aktif) | 2. Form Masuk Akun Ustadz | 3. Pengaturan Server & Tes Koneksi |
| :---: | :---: | :---: |
| <img src="../docs/images/absar/ustadz_01_login_wifi.jpg" width="210" alt="Login Wi-Fi ABSAR"/> | <img src="../docs/images/absar/ustadz_02_login_bersih.jpg" width="210" alt="Form Login ABSAR"/> | <img src="../docs/images/absar/ustadz_03_pengaturan_server.jpg" width="210" alt="Pengaturan Server ABSAR"/> |
| *Layar masuk ABSAR dengan indikator status jaringan Wi-Fi aktif.* | *Autentikasi kredensial akun lembaga Ustadz/Pengajar beserta tautan daftar baru.* | *Preset IP Wi-Fi Laptop vs Koneksi USB Localhost dengan status `ok • Model: true`.* |

### B. Pendaftaran Akun Baru Role Ustadz / Pengajar
| 4. Pilih Peran (Ustadz / Santri) | 5. Data Profil Ustadz (Atas) | 6. Simpan & Buat Akun Ustadz |
| :---: | :---: | :---: |
| <img src="../docs/images/absar/ustadz_04_daftar_pilih_peran.jpg" width="210" alt="Pilih Peran"/> | <img src="../docs/images/absar/ustadz_05_daftar_profil_ustadz.jpg" width="210" alt="Profil Ustadz Atas"/> | <img src="../docs/images/absar/ustadz_06_daftar_simpan_akun.jpg" width="210" alt="Simpan Akun Ustadz"/> |
| *Pemilihan peran pengelola halaqah (Ustadz / Pengajar) atau Santri.* | *Pengisian Nama Lengkap, NIU / ID Pengajar, dan nama Pondok Pesantren / Ma'had.* | *Input email lembaga, kata sandi aman, serta tombol simpan akun.* |

### C. Dashboard Utama, Roster Kelas & Impor Data Santri
| 7. Beranda Ustadz | 8. Jadwal Kelas Hari Ini | 9. Roster Kelas & Import CSV | 10. Tambah Santri Manual |
| :---: | :---: | :---: | :---: |
| <img src="../docs/images/absar/ustadz_07_beranda_dashboard.jpg" width="175" alt="Beranda Ustadz"/> | <img src="../docs/images/absar/ustadz_08_jadwal_hari_ini.jpg" width="175" alt="Jadwal Hari Ini"/> | <img src="../docs/images/absar/ustadz_09_roster_kelas_csv.jpg" width="175" alt="Roster Kelas CSV"/> | <img src="../docs/images/absar/ustadz_10_tambah_santri_manual.jpg" width="175" alt="Tambah Santri Manual"/> |
| *Statistik 10 Kelas, 156 Santri, 96 Vektor Wajah Siap, & tombol cepat.* | *Daftar kelas harian lengkap beserta tombol cepat `Ambil Presensi Sekarang`.* | *Daftar peserta per kelas, status wajah, serta tombol `Import CSV` & `Input Manual`.* | *Dialog input cepat santri baru (NIS 12 Digit dan Nama Lengkap).* |

### D. Sesi Presensi, Kamera Multi-Face AI, Poin & Riwayat
| 11. Form Mulai Sesi Presensi | 12. Daftar Santri Sesi Berjalan | 13. Kamera Presensi AI Kelas | 14. Peringkat Poin Kelas | 15. Tab Riwayat Presensi |
| :---: | :---: | :---: | :---: | :---: |
| <img src="../docs/images/absar/ustadz_11_mulai_sesi_presensi.jpg" width="150" alt="Mulai Sesi"/> | <img src="../docs/images/absar/ustadz_12_sesi_presensi_daftar.jpg" width="150" alt="Daftar Sesi"/> | <img src="../docs/images/absar/ustadz_13_kamera_presensi_ai.jpg" width="150" alt="Kamera AI"/> | <img src="../docs/images/absar/ustadz_14_papan_peringkat_poin.jpg" width="150" alt="Papan Poin"/> | <img src="../docs/images/absar/ustadz_15_riwayat_presensi.jpg" width="150" alt="Riwayat Ustadz"/> |
| *Pilih kelas/halaqah, nomor pertemuan, tanggal & waktu sesi.* | *Daftar awal santri sebelum pemotretan (0/6 Hadir).* | *Kamera presensi dengan grid & pelacakan wajah santri live.* | *Leaderboard poin kedisiplinan santri (+10 Poin Hadir) dengan medali.* | *Filter riwayat Semua, Selesai, & Berlangsung dengan grafik persentase.* |

### E. Profil Ustadz, Pengaturan Threshold AI & Bantuan
| 16. Profil Ustadz & Biometrik | 17. Pengaturan IP & Threshold AI | 18. FAQ Bantuan & Keluar |
| :---: | :---: | :---: |
| <img src="../docs/images/absar/ustadz_16_profil_ustadz.jpg" width="210" alt="Profil Ustadz"/> | <img src="../docs/images/absar/ustadz_17_profil_konfigurasi.jpg" width="210" alt="Konfigurasi Threshold"/> | <img src="../docs/images/absar/ustadz_18_faq_bantuan_logout.jpg" width="210" alt="FAQ & Logout Ustadz"/> |
| *Identitas Ustadz Pengampu Aktif, NIU/ID, lembaga, dan status biometrik.* | *Pengaturan alamat IP server & ambang batas pengenalan (Cosine Distance 0.45).* | *Tanya jawab kendala presensi dan tombol keluar akun aman.* |

</details>

---

## 🛠️ Detail Teknis & Spesifikasi Sistem (Klik untuk Membuka)

<details>
<summary><b>🏗️ Klik di Sini untuk Melihat Arsitektur Sistem & Alur Pengenalan Wajah</b></summary>
<br>

```mermaid
flowchart TD
    subgraph MobileApp [Aplikasi Mobile Flutter (ABSAR Client - com.absar.attendance)]
        A[Ustadz Buka Sesi Presensi] --> B[Kamera Presensi Kelas]
        B -->|Live Frame Stream| B1[ML Kit Live Circles: Multi-Face Tracking]
        B --> C[Kompresi EXIF & SHA-256 Hashing]
        C --> D[Kirim POST /attendance/recognize]
        H[Terima Hasil JSON] --> I[Render Bounding Box & Label AI Santri]
        I --> J[Finalisasi Sesi Presensi]
    end

    subgraph BackendServer [Server AI FastAPI (Shared AI Engine)]
        D --> E[Decode Citra & InsightFace Detection]
        E --> F[Ekstraksi 512-D ArcFace Embeddings]
        F --> G[Hungarian Bipartite Matching vs Database]
        G --> H
        J --> K[Update Status Hadir & Perhitungan Poin Disiplin]
        K --> L[(Database SQLite: presensi.db)]
    end
```

### Live Sensor HUD X, Y, Z & Algoritma Hungarian
1. **Sensor 3-Sumbu On-Device (Google ML Kit)**: Mengevaluasi *Pitch (X)*, *Yaw (Y)*, serta *Roll & Jarak (Z)* secara real-time untuk memandu 5 pose santri hingga status `[PAS]` dan auto-capture aktif dalam ~0.8 detik.
2. **Hungarian Bipartite Matching**: Mengoptimalkan penugasan wajah 1-to-1 berbasis jarak kosinus $C_{ij} = 1 - \cos(\mathbf{e}_i, \mathbf{d}_j)$ dengan kompleksitas $\mathcal{O}(V^3)$, mencegah pencatatan ganda saat ustadz mengambil hingga 5 sudut pemotretan (*Merge-Max*).

</details>

<br>

<details>
<summary><b>📡 Klik di Sini untuk Melihat Dokumentasi Endpoint RESTful API Backend</b></summary>
<br>

| Metode | Endpoint | Deskripsi | Status Sukses |
| :---: | :--- | :--- | :---: |
| `GET` | `/health` | Pemeriksaan kesehatan server & status model InsightFace | `200 OK` |
| `POST` | `/auth/login` | Autentikasi akun Ustadz / Santri (SHA-256 Auth) | `200 OK` |
| `POST` | `/auth/register` | Pendaftaran akun baru (Ustadz / Santri) | `201 Created` |
| `GET` | `/classes` | Mengambil daftar seluruh kelas / halaqah aktif | `200 OK` |
| `POST` | `/classes` | Membuat kelas baru dengan kode & jadwal | `201 Created` |
| `POST` | `/classes/{id}/roster/csv` | Impor data roster santri massal via file CSV | `200 OK` |
| `GET` | `/students/lookup` | Verifikasi keberadaan NIS santri di dalam database | `200 OK` |
| `POST` | `/students/{id}/faces` | Mendaftarkan 5 vektor biometrik pose wajah santri | `201 Created` |
| `POST` | `/sessions` | Membuka sesi presensi kelas baru | `201 Created` |
| `GET` | `/sessions/{id}` | Mengambil data kehadiran sesi real-time | `200 OK` |
| `POST` | `/attendance/recognize` | Ekstraksi InsightFace multi-wajah & pencocokan Hungarian | `200 OK` |
| `POST` | `/sessions/{id}/finalize` | Menutup sesi, mengunci kehadiran, dan kalkulasi poin | `200 OK` |
| `GET` | `/points?class_id={id}` | Leaderboard peringkat kedisiplinan santri per kelas | `200 OK` |

</details>

<br>

<details>
<summary><b>📁 Klik di Sini untuk Melihat Struktur Repositori Terpisah (ABSAR vs SnapAttend)</b></summary>
<br>

```text
ABSAR-Face-Attendance/
├── JALANKAN_SERVER.bat                   # 1-Klik Jalankan Backend FastAPI Bersama
├── HUBUNGKAN_USB.bat                     # 1-Klik Hubungkan Port USB 8000
├── README_ABSAR.md                       # Dokumentasi Resmi ABSAR (file ini)
├── README.md                             # Dokumentasi Resmi SnapAttend v3.2.6
│
├── backend/                              # Layanan Backend AI Bersama (Python / FastAPI)
│   ├── app/
│   ├── .env                              # Hyperparameter Ambang Batas Deteksi Wajah
│   ├── presensi.db                       # Database SQLite Utama Bersama (Mode WAL)
│   └── requirements.txt                  # Dependensi Pustaka Python
│
├── mobile_absar/                         # Klien Android ABSAR (Lomba: Ustadz & Santri)
│   ├── android/app/build.gradle.kts      # Package ID: com.absar.attendance
│   └── lib/                              # Antarmuka Resmi ABSAR
│
├── mobile_snapattend/                    # Klien Android SnapAttend (Kuliah: Dosen & Mahasiswa)
│   ├── android/app/build.gradle.kts      # Package ID: com.um.snapattend
│   └── lib/                              # Antarmuka Asli SnapAttend v3.2.6
│
├── releases/                             # File APK Rilis Siap Pasang (Terpisah)
│   ├── absar/ABSAR-Face-Attendance.apk   # APK Resmi ABSAR
│   └── snapattend/SnapAttend-v3.2.6.apk  # APK Resmi SnapAttend
│
├── scripts/                              # Skrip .bat Terpisah per Aplikasi
│   ├── absar/                            # BUILD_ABSAR, INSTALL_ABSAR, LIHAT_DATA_SANTRI, CEK_STATUS_SANTRI
│   └── snapattend/                       # BUILD_SNAPATTEND, INSTALL_SNAPATTEND
│
├── data/                                 # Dataset CSV & Arsip Cadangan DB
│   ├── absar/santri_absar.csv
│   ├── snapattend/anggota_kelompok.csv, team.csv
│   └── backups/
│
├── tools/                                # Utilitas Dashboard Visual Santri
│   ├── lihat_data.py
│   └── DASHBOARD_SANTRI.html
│
└── docs/                                 # Dokumentasi, Proposal, & Aset Visual Terpisah
    ├── absar/                            # PROPOSAL_INOVASI_LOMBA_ABSAR.md & raw_screenshots/
    ├── snapattend/                       # Laporan Proyek, PPT, Design Spec & Manual
    └── images/
        ├── absar/                        # 26 Tangkapan Layar Resmi ABSAR (8 Santri + 18 Ustadz)
        └── snapattend/                   # 30 Tangkapan Layar Resmi SnapAttend
```

</details>

---

## 📄 Lisensi & Tim Pengembang

Proyek inovasi **ABSAR (أَبْصَار)** dirancang dan dikembangkan sebagai platform presensi cerdas terpadu berbasis kecerdasan buatan (*Artificial Intelligence*) untuk meningkatkan transparansi dan kedisiplinan lembaga pendidikan:

* 👨‍💻 **Ketua Tim & Pengembang**: **Asyam Sakhi Maulana** (`240535600363`) — S1 Teknik Informatika, Fakultas Teknik
* 👩‍💻 **Anggota Tim & Pengembang**: **Emil Mustafidul Walida Ismani** (`240342604456`) — S1 Biologi, Fakultas MIPA
* 🏛️ **Institusi Asal**: **Universitas Negeri Malang (UM)**
* 📄 **Lisensi**: Terdistribusi secara terbuka di bawah lisensi [MIT License](LICENSE).

<div align="center">
  <sub><b>ABSAR (أَبْصَار)</b> — <i>"Satu Jepretan Kelas Tanpa Titip Absen"</i> • Memajukan Efisiensi dan Kejujuran Akademik Berbasis Edge AI.</sub>
</div>
