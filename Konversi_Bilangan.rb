def tampilkan_menu
  puts ""
  puts "APLIKASI KONVERSI BILANGAN"
  puts ""
  puts "Pilih jenis bilangan asal:"
  puts "1. Desimal"
  puts "2. Biner"
  puts "3. Oktal"
  puts "4. Heksadesimal"
  puts "5. Keluar"
  print "Masukkan pilihan (1-5): "
end

def input_valid?(angka, digit_boleh)
  if angka == ""
    return false
  end

  angka.downcase.each_char do |huruf|
    if !digit_boleh.include?(huruf)
      return false
    end
  end

  return true
end

loop do
  tampilkan_menu
  pilihan = gets.chomp.to_i

  if pilihan == 5
    break
  end

  if pilihan == 1
    basis = 10
    digit_boleh = "0123456789"
  elsif pilihan == 2
    basis = 2
    digit_boleh = "01"
  elsif pilihan == 3
    basis = 8
    digit_boleh = "01234567"
  elsif pilihan == 4
    basis = 16
    digit_boleh = "0123456789abcdef"
  else
    puts "Pilihan tidak valid. Silakan coba lagi."
    next
  end

  print "Masukkan nilai bilangan: "
  input_angka = gets.chomp.strip

  if input_valid?(input_angka, digit_boleh)
    desimal = input_angka.to_i(basis)

    puts ""
    puts "HASIL KONVERSI"
    puts "Desimal      : #{desimal}"
    puts "Biner        : #{desimal.to_s(2)}"
    puts "Oktal        : #{desimal.to_s(8)}"
    puts "Heksadesimal : #{desimal.to_s(16).upcase}"
  else
    puts "Input tidak sesuai dengan basis bilangan yang dipilih!"
  end
end

puts ""
puts "Terima kasih telah menggunakan aplikasi ini."