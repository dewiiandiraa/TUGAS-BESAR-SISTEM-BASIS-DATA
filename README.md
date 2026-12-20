<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,14,18,24&height=220&section=header&text=TOKO%20SEJAHTERA%20BERSAMA&fontSize=48&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=Sistem%20Basis%20Data%20%7C%20MySQL&descSize=22&descAlignY=60" width="100%" />

<h3>🛒 Perancangan dan Implementasi Database Pembelian Barang Menggunakan MySQL</h3>

<img src="https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/SQL-Query_Language-F29111?style=for-the-badge&logo=databricks&logoColor=white" />
<img src="https://img.shields.io/badge/Individual-Project-2ea44f?style=for-the-badge" />
<img src="https://img.shields.io/badge/Status-Selesai-brightgreen?style=for-the-badge" />

</div>

---

## 📖 Tentang Proyek

> [!NOTE]
> Proyek ini merupakan **tugas besar individu** mata kuliah **Sistem Basis Data** yang berfokus pada perancangan dan implementasi basis data untuk pencatatan **pembelian barang** pada **Toko Sejahtera Bersama**.

Database dirancang untuk mengelola data **barang**, **transaksi pembelian**, dan **rincian barang yang dibeli** pada setiap transaksi, sehingga data tersimpan secara terstruktur, tidak redundan, dan saling berhubungan.

---

## 🎯 Tujuan

| | Tujuan |
|:-:|:--|
| 🧩 | Merancang database yang terstruktur |
| 📐 | Menerapkan proses normalisasi |
| 🔗 | Membuat relasi antartabel menggunakan primary key dan foreign key |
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
    PEMBELIAN ||--|{ DETAIL_PEMBELIAN : memiliki
    BARANG ||--|{ DETAIL_PEMBELIAN : dibeli

    PEMBELIAN {
        varchar(10) id_pembelian PK
        date tanggal_pembelian
    }

    BARANG {
        varchar(10) id_barang PK
        varchar(100) nama_barang
    }

    DETAIL_PEMBELIAN {
        int id_detail PK
        varchar(10) id_pembelian FK
        varchar(10) id_barang FK
        int jumlah
        varchar(20) satuan
        decimal(12_2) harga
        decimal(12_2) total_harga
    }
```

### 🔗 Relasi Antartabel

| Tabel Induk | Tabel Anak | Relasi | Keterangan |
|:--|:--|:-:|:--|
| `pembelian` | `detail_pembelian` | 1 : N | Satu pembelian dapat memiliki banyak detail pembelian |
| `barang` | `detail_pembelian` | 1 : N | Satu barang dapat muncul di banyak detail pembelian |

---

## 🗃️ Struktur Tabel

### 1️⃣ Tabel `pembelian`

| Kolom | Tipe Data | Key | Keterangan |
|:--|:--|:-:|:--|
| `id_pembelian` | `VARCHAR(10)` | 🔑 PK | ID transaksi pembelian |
| `tanggal_pembelian` | `DATE` | | Tanggal pembelian (NOT NULL) |

### 2️⃣ Tabel `barang`

| Kolom | Tipe Data | Key | Keterangan |
|:--|:--|:-:|:--|
| `id_barang` | `VARCHAR(10)` | 🔑 PK | ID barang |
| `nama_barang` | `VARCHAR(100)` | | Nama barang (NOT NULL) |

### 3️⃣ Tabel `detail_pembelian`

| Kolom | Tipe Data | Key | Keterangan |
|:--|:--|:-:|:--|
| `id_detail` | `INT` | 🔑 PK | ID detail pembelian |
| `id_pembelian` | `VARCHAR(10)` | 🔗 FK | Referensi ke `pembelian` (NOT NULL) |
| `id_barang` | `VARCHAR(10)` | 🔗 FK | Referensi ke `barang` (NOT NULL) |
| `jumlah` | `INT` | | Jumlah barang yang dibeli (NOT NULL) |
| `satuan` | `VARCHAR(20)` | | Satuan barang, misalnya kg, liter, pcs (NOT NULL) |
| `harga` | `DECIMAL(12,2)` | | Harga per satuan (NOT NULL) |
| `total_harga` | `DECIMAL(12,2)` | | `jumlah × harga` (NOT NULL) |

---

## 💾 Implementasi SQL

<details>
<summary>🏗️ <b>Klik untuk melihat script pembuatan database & tabel</b></summary>
<br/>

```sql
-- Membuat database
CREATE DATABASE toko_sejahtera_bersama;
USE toko_sejahtera_bersama;

-- Tabel pembelian
CREATE TABLE pembelian (
    id_pembelian      VARCHAR(10) PRIMARY KEY,
    tanggal_pembelian DATE NOT NULL
);

-- Tabel barang
CREATE TABLE barang (
    id_barang   VARCHAR(10) PRIMARY KEY,
    nama_barang VARCHAR(100) NOT NULL
);

-- Tabel detail_pembelian
CREATE TABLE detail_pembelian (
    id_detail    INT PRIMARY KEY AUTO_INCREMENT,
    id_pembelian VARCHAR(10) NOT NULL,
    id_barang    VARCHAR(10) NOT NULL,
    jumlah       INT NOT NULL,
    satuan       VARCHAR(20) NOT NULL,
    harga        DECIMAL(12,2) NOT NULL,
    total_harga  DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (id_pembelian) REFERENCES pembelian(id_pembelian),
    FOREIGN KEY (id_barang)    REFERENCES barang(id_barang)
);
```

</details>

<details>
<summary>📥 <b>Klik untuk melihat contoh data (INSERT)</b></summary>
<br/>

```sql
INSERT INTO barang VALUES
('BRG001', 'Beras Premium'),
('BRG002', 'Minyak Goreng'),
('BRG003', 'Gula Pasir');

INSERT INTO pembelian VALUES
('PMB001', '2026-01-10'),
('PMB002', '2026-01-15');

INSERT INTO detail_pembelian
(id_pembelian, id_barang, jumlah, satuan, harga, total_harga) VALUES
('PMB001', 'BRG001', 50, 'kg',    13000.00, 650000.00),
('PMB001', 'BRG002', 20, 'liter', 15000.00, 300000.00),
('PMB002', 'BRG003', 30, 'kg',    14500.00, 435000.00);
```

</details>

<details>
<summary>🔍 <b>Klik untuk melihat contoh query</b></summary>
<br/>

```sql
-- Menampilkan rincian pembelian beserta nama barang
SELECT p.id_pembelian, p.tanggal_pembelian, b.nama_barang,
       d.jumlah, d.satuan, d.harga, d.total_harga
FROM detail_pembelian d
JOIN pembelian p ON d.id_pembelian = p.id_pembelian
JOIN barang b    ON d.id_barang = b.id_barang;

-- Total nilai setiap transaksi pembelian
SELECT id_pembelian, SUM(total_harga) AS total_transaksi
FROM detail_pembelian
GROUP BY id_pembelian;

-- Total pembelian per barang
SELECT b.nama_barang, SUM(d.jumlah) AS total_dibeli
FROM detail_pembelian d
JOIN barang b ON d.id_barang = b.id_barang
GROUP BY b.nama_barang;
```

</details>

---

## 📸 Dokumentasi

![ERD Toko Sejahtera Bersama](docs/erd.png)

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
