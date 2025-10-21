# Outline Proyek: Synk.

**Nama Aplikasi:** Synk.
**Konsep Inti:** Synk. adalah sebuah jurnal musik personal yang memungkinkan pengguna untuk mengabadikan momen, perasaan, atau hari melalui satu lagu pilihan dan satu catatan singkat. Pengguna dapat berbagi jurnal lagu mereka dengan teman-teman mereka melalui berbagai platform sosial, dan juga dapat mencari lagu berdasarkan emosi tertentu.
**Filosofi:** "Music -> Text". Pengguna memilih lagu yang mewakili perasaannya terlebih dahulu, lalu menulis konteks atau cerita mereka di dalam catatan.
**Fitur Aplikasi:** 
1. **Pencarian Lagu:** Pengguna dapat mencari lagu favorit mereka menggunakan fitur pencarian.
2. **Pembuatan Jurnal Lagu:** Setiap pengguna dapat membuat jurnal lagu baru dengan memilih lagu dan menulis catatan.
3. **Manajemen Jurnal Lagu:** Pengguna dapat melihat, mengedit, dan menghapus jurnal-jurnal lagu mereka.
4. **Integrasi Spotify:** Aplikasi ini memungkinkan pengguna untuk mengintegrasikan akun Spotify mereka untuk mengakses berbagai fitur Spotify. (token proxy url: 'https://spotify-token-api-rho.vercel.app/api/spotify-token')
5. **Pembagian Jurnal Lagu:** Pengguna dapat membagi jurnal lagu mereka dengan teman-teman mereka melalui berbagai platform sosial.
6. **Cari Lagu berdasarkan Emosi:** Pengguna dapat mencari lagu berdasarkan emosi tertentu, seperti "happy", "sad", "angry", dll.


## 1. Filosofi Desain

**"Your Personal Emotional Soundscape"**

Desain Synk. bertujuan untuk menciptakan sebuah ruang digital yang terasa seperti refleksi dari dunia batin pengguna: personal, dinamis, dan penuh warna.

* **Aurora UI:** Dipilih untuk merepresentasikan *mood* dan perasaan yang abstrak dan selalu berubah, sama seperti cahaya aurora di langit malam. Latar belakang yang gelap dengan semburat warna yang lembut menciptakan suasana yang tenang dan fokus, sempurna untuk aktivitas introspektif seperti journaling. 
* **Glassmorphism:** Elemen-elemen seperti kartu dan form akan menggunakan efek *frosted glass*. Ini menciptakan ilusi kedalaman, seolah-olah kita sedang melihat memori atau lagu melalui sebuah jendela yang buram, memisahkan antarmuka dari latar belakang emosional (aurora).
* **Kontras yang Berani:** Penggunaan satu warna aksen yang cerah dan kontras adalah representasi dari sebuah **momen**: lagu yang dipilih, atau perasaan yang dicatat. Warna ini menjadi penunjuk aksi, memandu pengguna secara intuitif.

## 2. Palet Warna & Tipografi

Fondasi visual dari aplikasi kita.

### Palet Warna
* **Background Gradient:** Gradasi radial dari **Dark Sapphire (`#1A1A2E`)** ke **Near Black (`#0D0D15`)**. Ini memberikan kedalaman pada latar belakang sebelum ditambah efek aurora.
* **Aurora Glows (Untuk blur shapes di background):**
    * **Electric Magenta (`#BE3455`)**
    * **Vivid Cyan (`#00F5D4`)**
    * **Deep Purple (`#4A2E6B`)**
* **Accent & Action Color:** **Vivid Cyan (`#00F8C6`)**. Digunakan untuk tombol, ikon aktif, dan highlight.
* **Text & Icons:**
    * **Nav Logo:** **White (`#FFFFFF`) dengan efek glow**.
    * **Primary Text (Judul Lagu, Heading):** **White (`#FFFFFF`)**.
    * **Secondary Text (Artis, Catatan, Placeholder):** **Light Slate Grey (`#A9A9B2`)**.
* **Glassmorphism Fill:** **White (`#FFFFFF`)** dengan opacity **10-15%** dan efek *background blur*.
* **Glassmorphism Stroke:** **White (`#FFFFFF`)** dengan opacity **20%**.

### Tipografi
* **Font Family:** **Montserrat**
* **Hirarki:**
    * **H1 / Judul Halaman (`Synk.`):** Montserrat Bold, 28pt.
    * **H2 / Judul Lagu di Kartu:** Montserrat Bold, 20pt.
    * **Subtitle / Nama Artis:** Montserrat Regular, 16pt.
    * **Body / Teks Jurnal:** Montserrat Regular, 14pt, Line Height 1.5.
    * **Button & UI Text:** Montserrat SemiBold, 16pt.
