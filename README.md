# KawanKuliah — Full-Stack Multi-User Academic Server

Website workspace akademik dan anti-drama kerja kelompok untuk mahasiswa Indonesia, berjalan di atas **Node.js + Express + SQLite (`node:sqlite`) + JWT Auth + Realtime SSE**.

## Fitur Server & Multi-User
- **Autentikasi Akun Asli (Register & Login):** Password di-hash dengan `bcryptjs`, sesi diamankan dengan JWT.
- **Database SQLite Terpusat (`data/kawankuliah.db`):** Jadwal KRS, Radar Deadline, Ruang Kerja Kelompok, Bank Catatan, dan Study Room tersimpan permanen di server.
- **Kolaborasi Multi-User & Realtime (SSE):**
  - Ketua kelompok membuat ruang → bagikan **kode undangan** (misal `KK-IMK-402`) → teman lain gabung dengan akun sendiri.
  - Perubahan Kanban, Log Kontribusi, Meeting Poll, Bank Catatan, kehadiran Study Room, dan Chat Istirahat tersinkron langsung antar browser.

## Cara Menjalankan di Komputer Sendiri (Windows)
1. **Cara 1-Klik:** Klik dua kali file **`start-server.bat`**. Server otomatis berjalan di `http://localhost:3000` dan membuka browser.
2. **Lewat Terminal:**
   ```bash
   node server/index.js
   ```
3. **Akses dari HP / Laptop Teman di Wi-Fi yang Sama:**  
   Saat server menyala, terminal menampilkan alamat **Jaringan Wi-Fi** (misal `http://192.168.1.12:3000`). Buka alamat tersebut dari HP di jaringan Wi-Fi yang sama untuk mencoba kolaborasi lintas perangkat!

### Akun Demo Siap Pakai
| Nama | Email | Password |
|---|---|---|
| Raka Pratama | `raka@kawankuliah.id` | `password123` |
| Nadia Putri | `nadia@kawankuliah.id` | `password123` |
| Bagas Mahendra | `bagas@kawankuliah.id` | `password123` |

## Cara Deploy Online ke Internet (Railway / Render / VPS)
Proyek ini sudah menyertakan `Dockerfile` dan `GET /api/health` sehingga siap di-deploy ke server cloud:
1. Upload folder `kawankuliah` ke repositori GitHub.
2. Buat layanan baru di **Railway** atau **Render** (pilih *Deploy from GitHub* / *Docker*).
3. Tambahkan environment variable `JWT_SECRET` dengan teks acak panjang.
4. Pasang **Persistent Volume** ke folder `/app/data` agar file database SQLite (`kawankuliah.db`) tidak terhapus saat deploy ulang.
