# Sistem Registrasi Pendakian Gunung

## Deskripsi Project

Sistem Registrasi Pendakian Gunung merupakan project perancangan dan implementasi basis data menggunakan MySQL untuk membantu pengelolaan registrasi pendakian, kuota harian, data pendaki, dan pembayaran.

Project ini dirancang untuk mendukung pengelolaan data pendakian secara lebih terstruktur, mengurangi risiko kesalahan pencatatan kuota, serta mempermudah pengelola dalam memperoleh informasi melalui query SQL.

## Tujuan

- Merancang struktur basis data menggunakan Entity Relationship Diagram (ERD).
- Mengimplementasikan tabel dan relasi menggunakan MySQL.
- Menyediakan query untuk menghasilkan informasi terkait aktivitas pendakian.
- Mengotomatisasi proses registrasi kelompok dan perhitungan biaya menggunakan Stored Procedure.
- Memperbarui sisa kuota secara otomatis menggunakan Trigger.

## Teknologi yang Digunakan

- **DBMS:** MySQL
- **Database Tool:** MySQL Workbench
- **Database Design:** Entity Relationship Diagram (ERD)
- **Language:** SQL

## Struktur Database

Database bernama `db_Pendakian` terdiri dari tujuh tabel:

| Tabel | Fungsi |
|---|---|
| Gunung | Menyimpan informasi gunung dan tarif pendakian |
| Jalur | Menyimpan informasi jalur pendakian |
| Kuota_Harian | Mengelola kuota pendakian berdasarkan tanggal dan jalur |
| Pendaki | Menyimpan identitas pendaki |
| Registrasi | Menyimpan data pendaftaran kelompok |
| Detail_Pendaki | Menyimpan daftar anggota dalam setiap registrasi |
| Pembayaran | Menyimpan informasi pembayaran registrasi |

## Fitur Database

### 1. Query SQL

Project ini memiliki lima query utama:

1. **Gunung Paling Diminati** — Menampilkan gunung berdasarkan jumlah pendaki.
2. **Jumlah Pendaki per Bulan** — Menampilkan jumlah pendaki berdasarkan periode bulanan.
3. **Jalur dengan Kuota Hampir Penuh** — Mengidentifikasi jalur dengan sisa kuota yang hampir habis.
4. **Pendapatan per Gunung** — Menampilkan total pendapatan berdasarkan gunung.
5. **Pendaki Paling Sering Naik** — Menampilkan pendaki berdasarkan frekuensi registrasi.

### 2. Stored Procedure

Terdapat dua Stored Procedure:

- `sp_hitung_total_biaya` — Menghitung total biaya registrasi pendakian.
- `sp_registrasi_kelompok` — Mengelola proses registrasi pendakian kelompok.

### 3. Trigger

Terdapat dua Trigger:

- `trg_kurangi_kuota` — Mengurangi sisa kuota secara otomatis ketika registrasi dibuat.
- `trg_kembalikan_kuota` — Mengembalikan sisa kuota ketika registrasi dibatalkan.

## Struktur Repository

```text
sistem-registrasi-pendakian-gunung/
│
├── README.md
│
├── database/
│   ├── create_tables.sql
│   ├── data_dummy.sql
│   ├── queries.sql
│   ├── stored_procedures.sql
│   └── triggers.sql
│
├── documentation/
│   ├── ERD.png
│   └── laporan.pdf
│
└── screenshots/
    └── hasil_query/
```

## Cara Menjalankan

1. Pastikan MySQL Server dan MySQL Workbench sudah terpasang.
2. Jalankan file `create_tables.sql` untuk membuat database dan tabel.
3. Jalankan `data_dummy.sql` untuk memasukkan data pengujian.
4. Jalankan `stored_procedures.sql` untuk membuat Stored Procedure.
5. Jalankan `triggers.sql` untuk membuat Trigger.
6. Jalankan `queries.sql` untuk melihat hasil lima query fitur.

## Dokumentasi

- **ERD:** Tersedia pada folder `documentation/`.
- **Laporan Praktikum:** Tersedia pada folder `documentation/`.
- **Hasil Eksekusi Query:** Tersedia pada folder `screenshots/hasil_query/`.
