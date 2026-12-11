# Live Leaderboard (offline)

Cukup satu file: `index.html`. Tidak perlu internet, server, atau instalasi.

## Menjalankan
- **Linux**: `./jalankan.sh`. Bisa juga `./jalankan.sh operator`, `./jalankan.sh proyektor`, atau `./jalankan.sh demo`.
- **Windows**: klik dua kali `jalankan.bat`.

Script membuka Panel Operator, lalu membuka Layar Proyektor di jendela tersendiri tanpa address bar.

## Cara pakai di acara
1. Sambungkan laptop ke proyektor dengan mode **Extend** (bukan Duplicate).
2. Buka `index.html` di **Google Chrome** (atau Edge), lalu klik **Panel Operator**.
3. Klik **📽️ Buka Layar Proyektor**. Seret jendela baru itu ke layar proyektor, lalu tekan **F** (atau klik dua kali) untuk layar penuh.
4. Masukkan nilai di panel. Papan skor di proyektor ikut bergerak secara langsung.

Kedua jendela harus dibuka di browser yang sama dan di laptop yang sama.

## Fitur
- **Jumlah peserta**: tombol − / + di atas tabel nilai (1–30). Nama dan warna bisa diubah.
- **Babak**: tambah, ganti nama, hapus, dan pilih babak aktif. Ada tombol "Babak berikutnya".
- **Nilai**: ketik langsung (boleh desimal, misal `8,5`) atau pakai tombol cepat −1 / +1 / +5 / +10 ke babak aktif. Tekan Enter untuk pindah ke peserta berikutnya.
- **Tampilan proyektor**: Judul (perkenalan finalis), Papan Skor, dan Podium Juara (dengan confetti).
- **Peringkat dihitung dari**: total semua babak, atau babak aktif saja.
- **Sembunyikan nilai**: untuk momen tegang. Saat dimunculkan lagi, angkanya berhitung naik dari nol.
- **Urutan bermain**: nyalakan di kartu "Urutan bermain" untuk menampilkan badge **Giliran** di sebelah kanan nama setiap peserta (sejajar vertikal). Saat pertama dinyalakan urutan langsung diacak; klik **🎲 Acak ulang** kapan saja untuk mengacak lagi (di proyektor angkanya berputar dulu seperti mesin slot). Ada juga tombol untuk menyamakan urutan dengan daftar peserta. Urutan ini langsung tayang walau Live otomatis sedang mati.
- **Live otomatis**: jika dimatikan, perubahan nilai baru tampil setelah klik **Tayangkan perubahan**.
- **Simpan / muat cadangan** dalam bentuk file .json. Data juga tersimpan otomatis di browser.
- **Mode demo**: buka `index.html#demo` untuk mencoba tampilan dengan data contoh.
