# Sampling-Technique-Project
Implementasi metode Two-Stage Cluster Sampling untuk pendugaan parameter populasi dan analisis indikator sosial-ekonomi kabupaten/kota di Indonesia (IPM, TPT, dan PDRB) menggunakan data resmi Badan Pusat Statistik (BPS).

# Pendugaan Parameter Indikator Sosial-Ekonomi Indonesia Menggunakan Two-Stage Cluster Sampling

Repositori ini berisi kode program, dataset, dan dokumentasi analisis proyek mata kuliah **Teknik Sampling**. Penelitian ini menerapkan desain **Two-Stage Cluster Sampling** (Penarikan Sampel Acak Gerombol Dua Tahap) untuk menduga rata-rata, total populasi, serta ragam dari tiga indikator makro sosial-ekonomi tingkat kabupaten/kota di Indonesia.

## 🎯 Tujuan Proyek
1. Menerapkan prosedur penarikan sampel **Two-Stage Cluster Sampling** dengan provinsi sebagai *Primary Sampling Unit* (PSU) dan kabupaten/kota sebagai *Secondary Sampling Unit* (SSU).
2. Menghitung penduga tak bias untuk rata-rata populasi ($\hat{\bar{Y}}$) dan total populasi ($\hat{Y}$) beserta varians dan galat bakunya (*Standard Error*).
3. Membentuk selang kepercayaan ($1 - \alpha$) serta mengevaluasi ketelitian pendugaan menggunakan *Relative Standard Error* (RSE) pada variabel **IPM**, **TPT**, dan **PDRB**.

## 📊 Variabel dan Sumber Data
Data sekunder bersumber dari publikasi resmi **Badan Pusat Statistik (BPS)** mencakup **514 kabupaten/kota** di **38 provinsi** di Indonesia:

| Kode | Variabel | Definisi Operasional | Satuan |
| :--- | :--- | :--- | :--- |
| $Y$ | **PPM** | Presentase Penduduk Miskin (P0) | Persen (%) |
| $X_1$ | **IPM** | Indeks Pembangunan Manusia menurut kabupaten/kota | Poin (0–100) |
| $X_2$ | **TPT** | Tingkat Pengangguran Terbuka (persentase angkatan kerja yang menganggur) | Persen (%) |
| $X_3$ | **PDRB** | Produk Domestik Regional Bruto Atas Dasar Harga Berlaku (ADHB) / Per Kapita | Miliar / Ribu Rupiah |

## ⚙️ Desain Sampling
* **Populasi Sasaran:** Seluruh kabupaten/kota di Indonesia ($M = 514$ unit dalam $N = 38$ provinsi).
* **Tahap 1 (PSU — Provinsi):** Memilih $n$ provinsi secara acak tanpa pengembalian (*Simple Random Sampling Without Replacement*).
* **Tahap 2 (SSU — Kabupaten/Kota):** Dari setiap provinsi terpilih $i$, dipilih $m_i$ kabupaten/kota secara acak tanpa pengembalian.
* **Reproduksibilitas:** Penarikan sampel dikunci menggunakan fungsi `set.seed()` agar daftar unit sampel terpilih dapat direproduksi secara konsisten.

## 📐 Formula Pendugaan Utama
* **Penduga Total Populasi:**
  $$\hat{Y} = \frac{N}{n} \sum_{i=1}^{n} \frac{M_i}{m_i} \sum_{j=1}^{m_i} y_{ij}$$

* **Penduga Rata-Rata Populasi per Unit Elementer:**
  $$\hat{\bar{Y}} = \frac{\hat{Y}}{M}$$

* **Penduga Varians Total Populasi:**
  $$\widehat{V}(\hat{Y}) = N^2 \left(1 - \frac{n}{N}\right) \frac{s_b^2}{n} + \frac{N}{n} \sum_{i=1}^{n} M_i^2 \left(1 - \frac{m_i}{M_i}\right) \frac{s_{wi}^2}{m_i}$$

## 📁 Struktur Repositori
```text
├── data/
│   ├── raw/                  # Dataset mentah unduhan BPS (IPM, TPT, PDRB)
│   └── processed/            # Data bersih gabungan 514 kab/kota siap olah
├── scripts/
│   ├── 01_Pemilihan_Sampel_Two_Staged.R    # Memilih Provinsi & Kabupaten/Kota
│   ├── 02_sampling_tscs.R    # Penarikan sampel Two-Stage Cluster Sampling
│   └── 03_estimation.R       # Perhitungan penduga, varians, SE, dan CI
├── output/
│   └── sampel_terpilih.csv   # Daftar kabupaten/kota hasil sampling
└── README.md
