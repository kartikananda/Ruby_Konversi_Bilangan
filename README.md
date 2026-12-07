# Konversi Bilangan dengan Ruby

Program sederhana berbasis terminal untuk mengubah (konversi) angka antar sistem bilangan (**Desimal, Biner, Oktal, dan Heksadesimal**) menggunakan bahasa **Ruby**.

Semua proses perhitungan dan pengolahan teks di program ini dibuat manual memakai logika dasar (perulangan dan percabangan), tanpa memakai fungsi konversi instan bawaan Ruby seperti `.to_i` atau `.to_s`.

## Identitas
* **Nama:** Kartika Nanda Fairus
* **NPM:** 10125463
* **Kelas:** 2KA20

## Fitur Program
* **Konversi 4 Sistem Bilangan:** Bisa mengubah angka dari dan ke Desimal, Biner (`0b`), Oktal (`0o`), serta Heksadesimal (`0x`).
* **Bilangan 8-Bit (Positif & Negatif):** Mendukung perhitungan *Two's Complement* dengan batas angka **Signed** (`-128` sampai `127`) dan **Unsigned** (`0` sampai `255`).
* **Bilangan Pecahan (Desimal):** Bisa mengubah angka berkoma seperti `10.625` ke dalam bentuk biner (maksimal 10 angka di belakang koma).

## Cara Menjalankan
1. Pastikan Ruby sudah terpasang di komputer.
2. Buka terminal di folder proyek ini, lalu ketik:
   ```bash
   ruby Konversi_Bilangan.rb
   ```
3. Ketik angka yang mau dikonversi, atau ketik **`x`** untuk keluar.

## Contoh Format Input

| Jenis Bilangan | Awalan (Prefix) | Contoh Ketik | Keterangan |
| :--- | :--- | :--- | :--- |
| **Desimal** | *(tidak perlu)* | `42`, `-15`, `10.625` | Bisa angka bulat maupun pecahan |
| **Biner** | `0b` atau `0B` | `0b101010` | Hanya angka `0` dan `1` |
| **Oktal** | `0o` atau `0O` | `0o77` | Hanya angka `0` sampai `7` |
| **Heksadesimal** | `0x` atau `0X` | `0x2A`, `0xff` | Angka `0–9` dan huruf `A–F` (besar/kecil bebas) |

## Contoh Output Program

### 1. Input Bilangan Bulat (Heksadesimal)
```text
Masukkan angka: 0x2A
Jenis          : Heksadesimal
Desimal        : 42
Biner          : 00101010
Oktal          : 052
Heksadesimal   : 2A
Signed 8-bit   : 42
Unsigned 8-bit : 42
```

### 2. Input Bilangan Negatif (Two's Complement)
```text
Masukkan angka: -15
Jenis          : Desimal
Desimal        : -15
Biner          : 11110001
Oktal          : 361
Heksadesimal   : F1
Signed 8-bit   : -15
Unsigned 8-bit : 241
```

### 3. Input Bilangan Pecahan (Desimal)
```text
Masukkan angka: 10.625
Jenis        : Desimal (Floating Point)
Desimal      : 10.625
Biner        : 1010.101
Oktal        : Integer saja
Heksadesimal : Integer saja
```

### 4. Input Salah / Di Luar Batas
```text
Masukkan angka: 300
Input tidak valid atau di luar range.
```

