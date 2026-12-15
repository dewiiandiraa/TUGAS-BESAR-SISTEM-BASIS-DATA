<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,14,18,24&height=220&section=header&text=TOKO%20SEMBAKO&fontSize=60&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=Sistem%20Basis%20Data%20%7C%20MySQL&descSize=22&descAlignY=60" width="100%" />

<h3>🛒 Perancangan dan Implementasi Database Menggunakan MySQL</h3>

<img src="https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/SQL-Query_Language-F29111?style=for-the-badge&logo=databricks&logoColor=white" />
<img src="https://img.shields.io/badge/Individual-Project-2ea44f?style=for-the-badge" />
<img src="https://img.shields.io/badge/Status-Selesai-brightgreen?style=for-the-badge" />

</div>

---

## 📖 Tentang Proyek

> [!NOTE]
> Proyek ini merupakan **tugas besar individu** mata kuliah **Sistem Basis Data** yang berfokus pada perancangan dan implementasi basis data untuk usaha **toko sembako**.

Database dirancang untuk mengelola informasi **barang**, **kategori**, **pemasok**, **pembelian**, **penjualan**, serta **persediaan** agar data tersimpan secara terstruktur dan saling berhubungan.

---

## 🎯 Tujuan

| | Tujuan |
|:-:|:--|
| 🧩 | Merancang database yang terstruktur |
| 📐 | Menerapkan proses normalisasi |
| 🔗 | Membuat relasi antartabel |
| 💾 | Mengimplementasikan database menggunakan MySQL |
| 🧪 | Menguji database menggunakan perintah SQL |

---

## 🛠️ Teknologi

<div align="center">

<img src="https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/SQL-F29111?style=flat-square&logo=databricks&logoColor=white" />
<img src="https://img.shields.io/badge/Terminal-CMD-black?style=flat-square&logo=windowsterminal&logoColor=white" />
<img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" />

</div>

| Teknologi | Keterangan |
|:--|:--|
| 🐬 **MySQL** | Database |
| 📝 **SQL** | Bahasa Query |
| 💻 **CMD / Terminal** | Tools Implementasi |

---

## 🗺️ Rancangan Database (ERD)

```mermaid
erDiagram
    KATEGORI ||--o{ BARANG : memiliki
    PEMASOK ||--o{ PEMBELIAN : menyuplai
    PEMBELIAN ||--|{ DETAIL_PEMBELIAN : berisi
    BARANG ||--o{ DETAIL_PEMBELIAN : dibeli
    BARANG ||--o{ DETAIL_PENJUALAN : dijual
    PENJUALAN ||--|{ DETAIL_PENJUALAN : berisi
```

> [!TIP]
> Sesuaikan nama tabel pada diagram di atas dengan ERD milikmu.

---

## 📸 Dokumentasi

Dokumentasi proyek meliputi **ERD**, **proses normalisasi**, **struktur tabel**, dan **hasil implementasi database**.

<details>
<summary>🖼️ <b>Klik untuk melihat ERD</b></summary>
<br/>

<!-- ![ERD](docs/erd.png) -->

</details>

<details>
<summary>📐 <b>Klik untuk melihat proses normalisasi</b></summary>
<br/>

<!-- ![Normalisasi](docs/normalisasi.png) -->

</details>

<details>
<summary>🗃️ <b>Klik untuk melihat struktur tabel</b></summary>
<br/>

<!-- ![Struktur Tabel](docs/struktur-tabel.png) -->

</details>

<details>
<summary>✅ <b>Klik untuk melihat hasil implementasi</b></summary>
<br/>

<!-- ![Hasil](docs/hasil.png) -->

</details>

---

## 👤 Identitas Mahasiswa

| 📌 Keterangan | ✨ Informasi |
|:--|:--|
| 🙋‍♀️ **Nama** | Dewi Andira |
| 🆔 **NIM** | 202512055 |
| 🎓 **Program Studi** | Teknik Informatika |
| 📚 **Mata Kuliah** | Sistem Basis Data |
| 👨‍🏫 **Dosen Pengampu** | Ir. Abadi Nugrogo, S.Kom., M.Kom. |

---

<div align="center">

**© 2026 – Tugas Besar Individu**

*Database Project · MySQL*

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,14,18,24&height=120&section=footer" width="100%" />

</div>
