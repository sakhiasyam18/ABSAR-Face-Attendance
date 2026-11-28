# 👁️ ABSAR-Face-Attendance — Ekosistem Presensi Wajah AI Terpadu

<div align="center">

![ABSAR](https://img.shields.io/badge/ABSAR-Lomba%20%26%20Madrasah-00C853?style=for-the-badge&logo=android&logoColor=white)
![SnapAttend](https://img.shields.io/badge/SnapAttend%20v3.2.6-Perkuliahan%20UM-1E88E5?style=for-the-badge&logo=android&logoColor=white)
![FastAPI](https://img.shields.io/badge/Backend-FastAPI%20%2B%20InsightFace-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Flutter](https://img.shields.io/badge/Mobile-Flutter%203.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)

<p align="center">
  <b>Satu Backend AI Terpadu (<i>InsightFace ArcFace Buffalo_L + Hungarian Bipartite Matching</i>) untuk Dua Aplikasi Android Mandiri: ABSAR &amp; SnapAttend.</b>
</p>

</div>

---

## 🧭 Pilih Dokumentasi Aplikasi

| Aplikasi | Sasaran & Peran | Package ID & APK | Dokumentasi Lengkap |
| :--- | :--- | :--- | :--- |
| **👁️ ABSAR (أَبْصَار)** *(Utama)* | Pondok Pesantren / Ma'had / Lomba (**Ustadz & Santri**) | `com.absar.attendance`<br>`releases/absar/ABSAR-Face-Attendance.apk` | 👉 **[Buka README_ABSAR.md](README_ABSAR.md)** *(26 Screenshot + Panduan Lengkap)* |
| **📸 SnapAttend v3.2.6** | Perkuliahan Universitas Negeri Malang (**Dosen & Mahasiswa**) | `com.um.snapattend`<br>`releases/snapattend/SnapAttend-v3.2.6.apk` | 👉 **[Buka README_SNAPATTEND.md](README_SNAPATTEND.md)** *(30 Screenshot + Laporan & PPT)* |

---

## 🖼️ Cuplikan Antarmuka Kedua Aplikasi

| ABSAR — Beranda Ustadz | ABSAR — Kamera AI | SnapAttend — Dashboard Dosen | SnapAttend — Kamera AI |
| :---: | :---: | :---: | :---: |
| <img src="docs/images/absar/ustadz_07_beranda_dashboard.jpg" width="175" alt="Beranda Ustadz ABSAR"/> | <img src="docs/images/absar/ustadz_13_kamera_presensi_ai.jpg" width="175" alt="Kamera AI ABSAR"/> | <img src="docs/images/snapattend/dosen_04_beranda_statistik.jpeg" width="175" alt="Dashboard Dosen SnapAttend"/> | <img src="docs/images/snapattend/dosen_13_kamera_presensi_ai.jpeg" width="175" alt="Kamera AI SnapAttend"/> |

---

## ⚡ Mulai Cepat (1 Server Bersama, 2 Aplikasi Mandiri)

1. **Jalankan Server AI Bersama**: Dobel klik **`JALANKAN_SERVER.bat`** (FastAPI Port `8000`).
2. **Hubungkan USB (Opsional / Offline)**: Dobel klik **`HUBUNGKAN_USB.bat`** (`adb reverse tcp:8000 tcp:8000`).
3. **Build / Pasang Aplikasi**:
   * **ABSAR**: Gunakan skrip di `scripts/absar/` (`BUILD_ABSAR.bat`, `INSTALL_ABSAR.bat`, `LIHAT_DATA_SANTRI.bat`).
   * **SnapAttend**: Gunakan skrip di `scripts/snapattend/` (`BUILD_SNAPATTEND.bat`, `INSTALL_SNAPATTEND.bat`).

---

## 📁 Struktur Repositori

```text
ABSAR-Face-Attendance/
├── JALANKAN_SERVER.bat          # Server Backend AI bersama (FastAPI + InsightFace)
├── HUBUNGKAN_USB.bat            # ADB Reverse Tunnel Port 8000
├── README.md                    # Portal utama repositori (file ini)
├── README_ABSAR.md              # Dokumentasi lengkap ABSAR
├── README_SNAPATTEND.md         # Dokumentasi lengkap SnapAttend v3.2.6
├── backend/                     # Shared FastAPI AI Engine & presensi.db
├── mobile_absar/                # Source Flutter ABSAR (com.absar.attendance)
├── mobile_snapattend/           # Source Flutter SnapAttend (com.um.snapattend)
├── releases/                    # APK siap pasang (absar/ & snapattend/)
├── scripts/                     # Skrip .bat terpisah (absar/ & snapattend/)
├── data/                        # Dataset CSV & backup DB
├── tools/                       # Utilitas dashboard visual santri
└── docs/                        # Proposal ABSAR, Laporan/PPT SnapAttend, & images/
```
