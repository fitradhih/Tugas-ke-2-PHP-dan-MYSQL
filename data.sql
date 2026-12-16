USE db_booking_lapangan;

-- 1. INSERT DATA LAPANGAN (Minimal 2 data)
INSERT INTO lapangan (nama_lapangan, lokasi, harga_per_jam) VALUES
('Futsal Arena Merjosari', 'Jl. Tirto Utomo No. 14, Malang', 110000),
('GOR Badminton Sukarno-Hatta', 'Jl. Soekarno Hatta No. 88, Malang', 65000),
('Basket Court Dinoyo', 'Jl. MT. Haryono No. 45, Malang', 85000);

-- 2. INSERT DATA USERS (Minimal 5 data)
INSERT INTO users (nama_lengkap, no_hp, email) VALUES
('Rizky Pratama', '081234567801', 'rizky.pratama@example.com'),
('Nadia Kusuma', '081234567802', 'nadia.kusuma@example.com'),
('Bima Saputra', '081234567803', 'bima.saputra@example.com'),
('Aulia Rahmawati', '081234567804', 'aulia.rahma@example.com'),
('Dimas Wijaya', '081234567805', 'dimas.wijaya@example.com');

-- 3. INSERT DATA BOOKINGS (Minimal 10 data)
INSERT INTO bookings (lapangan_id, user_id, tgl_booking, jam_mulai, durasi, total_harga, status_pembayaran) VALUES
(1, 1, '2026-12-18', '08:00:00', 2, 220000, 'Lunas'),
(1, 2, '2026-12-18', '10:00:00', 1, 110000, 'Lunas'),
(2, 3, '2026-12-18', '13:00:00', 2, 130000, 'Pending'),
(2, 1, '2026-12-19', '15:00:00', 3, 195000, 'Lunas'),
(3, 4, '2026-12-19', '16:00:00', 2, 170000, 'Lunas'),
(1, 5, '2026-12-20', '09:00:00', 1, 110000, 'Belum Lunas'),
(3, 2, '2026-12-20', '14:00:00', 2, 170000, 'Lunas'),
(2, 4, '2026-12-21', '12:00:00', 1, 65000, 'Lunas'),
(1, 3, '2026-12-21', '10:00:00', 2, 220000, 'Pending'),
(3, 5, '2026-12-22', '17:00:00', 2, 170000, 'Lunas');

-- 4. QUERY INNER JOIN (Daftar booking lengkap dengan nama user dan nama lapangan)
SELECT
bookings.id,
users.nama_lengkap,
lapangan.nama_lapangan,
bookings.tgl_booking,
bookings.jam_mulai,
bookings.durasi,
bookings.total_harga,
bookings.status_pembayaran
FROM bookings
INNER JOIN users ON bookings.user_id = users.id
INNER JOIN lapangan ON bookings.lapangan_id = lapangan.id;

-- 5. QUERY WHERE & LIKE (Mencari booking milik user tertentu)
SELECT
bookings.id,
users.nama_lengkap,
lapangan.nama_lapangan,
bookings.tgl_booking,
bookings.jam_mulai,
bookings.total_harga,
bookings.status_pembayaran
FROM bookings
INNER JOIN users ON bookings.user_id = users.id
INNER JOIN lapangan ON bookings.lapangan_id = lapangan.id
WHERE users.nama_lengkap LIKE '%Rizky%';

-- 6. QUERY ORDER BY (Menampilkan semua booking di bulan tertentu, diurutkan berdasarkan tanggal)
SELECT
bookings.id,
users.nama_lengkap,
lapangan.nama_lapangan,
bookings.tgl_booking,
bookings.jam_mulai,
bookings.durasi,
bookings.total_harga,
bookings.status_pembayaran
FROM bookings
INNER JOIN users ON bookings.user_id = users.id
INNER JOIN lapangan ON bookings.lapangan_id = lapangan.id
WHERE MONTH(bookings.tgl_booking) = 12 AND YEAR(bookings.tgl_booking) = 2026
ORDER BY bookings.tgl_booking ASC, bookings.jam_mulai ASC;

-- 7. QUERY COUNT() & GROUP BY (Menghitung berapa kali setiap lapangan dibooking)
SELECT
lapangan.nama_lapangan,
COUNT(bookings.id) AS total_booking
FROM lapangan
LEFT JOIN bookings ON lapangan.id = bookings.lapangan_id
GROUP BY lapangan.id, lapangan.nama_lapangan;
