# Barbershops ayy

## Deskripsi Aplikasi

Barbershops ayy adalah aplikasi cukur rambut digital untuk memesan jadwal
potong rambut secara praktis dan cepat. pelanggan bisa memilih barber,jenis layanan,
serta waktu yang diinginkan langsung melalui aplikasi, tanpa perlu antre di tempat.


----------------


## Teknologi yang Digunakan


### shared preferences
Digunanakan untuk menyimpan data wishlist secara local, saat pengguna menandai produk
sebagai favorite ke dalam wishlist. 


### Firabase Auth
Digunakan untuk menangani proses login, register, dan logout pengguna. Dengan Firabase Auth,
sebagai favorite ke dalam wishlisht


### Json Server
**(http://localhost:3000/products)**
Json server digunakan sebagai backend sementara untuk menyimpan data secara lokal.
Data produk seperti nama, katagori, harga, gambar, ratong dan deskripsi disimpan dalam format Json 
dan diakses melalui enpoint API yang disediakan oleh Json Server.


### Animasi (Lottie Animation)
- ![Lottie](screenshots/animasi.png)
    untuk animasi booking sukses atau berhasil.


--------------------


## Screenshots Tampilan Aplikasi

![Welcome Page](screenshots/welcome.png)
*Tampilan halaman welcome atau awal saat membuka aplikasi*

![login page](screenshots/login.png)
*Tampilan halaman untuk login sebelum masuk ke aplikasi*

![Home Page](screenshots/home.png)
*Tampilam halaman beranda saat membuka aplikasi *

![haircut page](screenshots/haircut model.png)
*Tampilan halaman model rambut*

![karyawan page](screenshots/data%20karyawan.png)
*Tampilan halaman nama para karyawan*

![bookiing page](screenshots/booking.png)
*Tampilan halaman booking cukur*

![animasi page](screenshots/animasi booking berhasil.png)
*Tampilan halaman animasi saat booking berhasil*

![sukses page](screenshots/booking sukses.png)
*Tampilan halama sukses booking*

![riwayat page](screenshots/riwayat booking.png)
*Tampilan halaman riwayat sesudah membooking*


## Struktur Folder
![folder page](screenshots/folder.png)


## Cara Menjalankan
1. Clone repo ini
2. Jalankan flutter pub get
3. Setup Firebase config di lib/main.dart
4. Jalankan dengan flutter run


---------------------

## Kontributor
- Nama: Ari Setiawan
- NIM : 2022804148
