# Pemilihan sampel two-stage cluster sampling
# Membaca sampel yang sudah ditentukan di "Data Olah.xlsx"
# (37 provinsi, 2 kabupaten/kota per provinsi). Tidak ada pengacakan ulang.

# install.packages(c("readxl", "dplyr", "writexl"))
library(readxl)
library(dplyr)
library(writexl)


# Baca data -------------------------------------------------------------

# file harus ada di working directory
data <- read_excel("Data Olah.xlsx")

kolom_wajib <- c("Kode_Provinsi", "Provinsi", "Kode_Wilayah", "Kabupaten_Kota")
kolom_hilang <- setdiff(kolom_wajib, names(data))

if (length(kolom_hilang) > 0) {
  stop(
    "Kolom tidak ditemukan di Data Olah.xlsx: ",
    paste(kolom_hilang, collapse = ", ")
  )
}


# Daftar sampel ---------------------------------------------------------

sampel_kabupaten <- data %>%
  select(all_of(kolom_wajib)) %>%
  distinct() %>%
  arrange(Kode_Provinsi, Kode_Wilayah)

sampel_provinsi <- sampel_kabupaten %>%
  distinct(Kode_Provinsi, Provinsi) %>%
  arrange(Kode_Provinsi)

rekap_sampel <- sampel_kabupaten %>%
  count(Kode_Provinsi, Provinsi, name = "Jumlah_Kabupaten_Kota") %>%
  arrange(Kode_Provinsi)

cat("Jumlah provinsi:", nrow(sampel_provinsi), "\n")
cat("Jumlah kabupaten/kota:", nrow(sampel_kabupaten), "\n")

cat("\nProvinsi terpilih:\n")
print(sampel_provinsi)

cat("\nKabupaten/kota terpilih:\n")
print(sampel_kabupaten)

cat("\nRekap per provinsi:\n")
print(rekap_sampel)


# Cek jumlah sampel -------------------------------------------------------

if (nrow(sampel_provinsi) != 37) {
  warning("Jumlah provinsi ", nrow(sampel_provinsi), ", seharusnya 37. Cek Data Olah.xlsx.")
}

if (nrow(sampel_kabupaten) != 74) {
  warning("Jumlah kabupaten/kota ", nrow(sampel_kabupaten), ", seharusnya 74. Cek Data Olah.xlsx.")
}

if (any(rekap_sampel$Jumlah_Kabupaten_Kota != 2)) {
  warning("Ada provinsi yang kabupaten/kotanya tidak tepat 2, cek tabel rekap.")
}


# Simpan ke Excel -------------------------------------------------------

write_xlsx(
  list(
    Provinsi_Terpilih = sampel_provinsi,
    Kabupaten_Kota_Terpilih = sampel_kabupaten,
    Rekap_Per_Provinsi = rekap_sampel
  ),
  "Hasil_Pemilihan_Sampel.xlsx"
)

cat("\nDisimpan: Hasil_Pemilihan_Sampel.xlsx\n")
