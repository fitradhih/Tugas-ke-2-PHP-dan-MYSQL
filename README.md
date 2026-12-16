# Quest 2 MySQL - Manipulasi & Pengambilan Data Lanjutan dengan SQL

Repositori ini berisi rancangan skema database relasional serta query manipulasi dan pengambilan data menggunakan **MySQL / MariaDB** untuk studi kasus sistem reservasi lapangan olahraga.

## Struktur File
* `data.sql` — Pengisian data sampel (`INSERT INTO`) serta query pengambilan dan analisis data (`INNER JOIN`, `WHERE`, `LIKE`, `ORDER BY`, `COUNT()`, dan `GROUP BY`).

## Fitur Query SQL yang Diimplementasikan
* **Menampilkan Daftar Booking Lengkap:** Menggabungkan tabel `bookings`, `users`, dan `lapangan` menggunakan `INNER JOIN`.
* **Pencarian Booking per Pengguna:** Memfilter data reservasi berdasarkan nama pengguna menggunakan klausa `WHERE` dan `LIKE`.
* **Filter & Pengurutan Jadwal:** Menampilkan seluruh transaksi pada bulan tertentu dan mengurutkannya secara kronologis dengan `ORDER BY`.
* **Statistik Penggunaan Lapangan:** Menghitung jumlah reservasi pada setiap lapangan menggunakan fungsi agregat `COUNT()` dan `GROUP BY`.

## Isi File
- File dokumentasi PDF tugas (sesuaikan dengan nama file PDF yang di-upload)
- `data.sql` (skrip pembuatan database, tabel, relasi, dan data sampel)
