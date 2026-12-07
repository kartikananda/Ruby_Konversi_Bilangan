DIGIT_BESAR = "0123456789ABCDEF"
DIGIT_KECIL = "0123456789abcdef"

def panjang_teks(teks)
  hitung = 0
  while teks[hitung] != nil
    hitung += 1
  end
  hitung
end

def potong_teks(teks, mulai, sampai)
  hasil = ""
  i = mulai
  while i < sampai && teks[i] != nil
    hasil = hasil + teks[i]
    i += 1
  end
  hasil
end

def bersihkan_spasi(teks)
  len = panjang_teks(teks)
  awal = 0
  while awal < len && (teks[awal] == " " || teks[awal] == "\n" || teks[awal] == "\r" || teks[awal] == "\t")
    awal += 1
  end
  akhir = len - 1
  while akhir >= awal && (teks[akhir] == " " || teks[akhir] == "\n" || teks[akhir] == "\r" || teks[akhir] == "\t")
    akhir -= 1
  end
  potong_teks(teks, awal, akhir + 1)
end

def pangkat(basis, eksponen)
  hasil = 1
  i = 0
  while i < eksponen
    hasil = hasil * basis
    i += 1
  end
  hasil
end

def nilai_digit(huruf, basis)
  i = 0
  while i < basis
    return i if huruf == DIGIT_BESAR[i] || huruf == DIGIT_KECIL[i]
    i += 1
  end
  -1
end

def valid?(teks, basis)
  len = panjang_teks(teks)
  return false if len == 0
  i = 0
  while i < len
    return false if nilai_digit(teks[i], basis) < 0
    i += 1
  end
  true
end

def ke_desimal(teks, basis)
  hasil = 0
  len = panjang_teks(teks)
  i = 0
  while i < len
    hasil = hasil * basis + nilai_digit(teks[i], basis)
    i += 1
  end
  hasil
end

def dari_desimal(n, basis, panjang = 1)
  hasil = ""
  while n > 0
    hasil = DIGIT_BESAR[n % basis] + hasil
    n = n / basis
  end
  while panjang_teks(hasil) < panjang
    hasil = "0" + hasil
  end
  hasil
end

def desimal(n)
  n < 0 ? "-" + dari_desimal(-n, 10) : dari_desimal(n, 10)
end

def tampil_integer(n, jenis)
  pola = n < 0 ? 256 + n : n
  bertanda = pola > 127 ? pola - 256 : pola

  puts "Jenis          : #{jenis}"
  puts "Desimal        : #{desimal(n)}"
  puts "Biner          : #{dari_desimal(pola, 2, 8)}"
  puts "Oktal          : #{dari_desimal(pola, 8, 3)}"
  puts "Heksadesimal   : #{dari_desimal(pola, 16, 2)}"
  puts "Signed 8-bit   : #{desimal(bertanda)}"
  puts "Unsigned 8-bit : #{desimal(pola)}"
end

def tampil_float(negatif, bulat, frac)
  tanda = negatif ? "-" : ""
  pembilang = ke_desimal(frac, 10)
  penyebut = pangkat(10, panjang_teks(frac))
  biner = ""

  langkah = 0
  while langkah < 10 && pembilang != 0
    pembilang = pembilang * 2
    if pembilang >= penyebut
      biner = biner + "1"
      pembilang = pembilang - penyebut
    else
      biner = biner + "0"
    end
    langkah += 1
  end
  biner = "0" if biner == ""

  puts "Jenis        : Desimal (Floating Point)"
  puts "Desimal      : #{tanda}#{desimal(ke_desimal(bulat, 10))}.#{frac}"
  puts "Biner        : #{tanda}#{dari_desimal(ke_desimal(bulat, 10), 2)}.#{biner}"
  puts "Oktal        : Integer saja"
  puts "Heksadesimal : Integer saja"
  puts "(Pecahan biner dibatasi 10 digit)" if pembilang != 0
end

def cari_titik(teks)
  len = panjang_teks(teks)
  i = 0
  while i < len
    return i if teks[i] == "."
    i += 1
  end
  -1
end

def proses(input)
  len = panjang_teks(input)
  return false if len == 0

  negatif = input[0] == "-"
  teks = negatif ? potong_teks(input, 1, len) : input

  basis = 10
  jenis = "Desimal"
  awal = potong_teks(teks, 0, 2)
  if awal == "0b" || awal == "0B"
    basis = 2
    jenis = "Biner"
  elsif awal == "0o" || awal == "0O"
    basis = 8
    jenis = "Oktal"
  elsif awal == "0x" || awal == "0X"
    basis = 16
    jenis = "Heksadesimal"
  end
  teks = potong_teks(teks, 2, panjang_teks(teks)) if basis != 10

  titik = cari_titik(teks)
  if titik >= 0
    return false if basis != 10 || teks == "."
    bulat = potong_teks(teks, 0, titik)
    frac = potong_teks(teks, titik + 1, panjang_teks(teks))
    bulat = "0" if bulat == ""
    frac = "0" if frac == ""
    return false unless valid?(bulat, 10) && valid?(frac, 10)
    tampil_float(negatif, bulat, frac)
    return true
  end

  return false unless valid?(teks, basis)
  m = ke_desimal(teks, basis)
  n = negatif ? -m : m
  return false if n < -128 || n > 255
  tampil_integer(n, jenis)
  true
end

puts "=== Konversi Bilangan ==="
puts "0b = Biner, 0o = Oktal, 0x = Heksadesimal"
puts "Tanpa prefix = Desimal"
puts "Integer 8-bit: signed -128..127, unsigned 0..255 (Two's Complement)"
puts "Masukkan x untuk keluar"

while true
  print "\nMasukkan angka: "
  baris = gets
  break if baris == nil
  input = bersihkan_spasi(baris)
  break if input == "x" || input == "X"
  puts "Input tidak valid atau di luar range." unless proses(input)
end

puts "\nTerima kasih telah menggunakan aplikasi ini."
