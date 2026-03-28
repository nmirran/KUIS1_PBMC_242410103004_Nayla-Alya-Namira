import 'dart:io';

void main() {
  while (true) {
    print("=== KALKULATOR ===");
    print("1. Tambah");
    print("2. Kurang");
    print("3. Kali");
    print("4. Bagi");
    print("5. Keluar");

    stdout.write("Pilih menu: ");
    int pilihan = int.parse(stdin.readLineSync()!);

    if (pilihan == 5) {
      print("=== Anda keluar dari kalkulator ===");
      break;
    } else if (pilihan < 1 || pilihan > 5) {
      print("Pilihan tidak valid! Silakan coba lagi sesuai dengan menu yang tersedia\n");
      continue;
    }

    while (true) {
      if (pilihan == 1)
        print("\n=== Penjumlahan ===");
      else if (pilihan == 2)
        print("\n=== Pengurangan ===");
      else if (pilihan == 3)
        print("\n=== Perkalian ===");
      else if (pilihan == 4)
        print("\n=== Pembagian ===");

      stdout.write("Masukkan angka pertama (atau tekan Enter untuk kembali): ");
      String? inputA = stdin.readLineSync();

      if (inputA == null || inputA.isEmpty) break;

      stdout.write("Masukkan angka kedua (atau tekan Enter untuk kembali): ");
      String? inputB = stdin.readLineSync();

      if (inputB == null || inputB.isEmpty) break;

      double a = double.parse(inputA);
      double b = double.parse(inputB);

      double hasil = 0;

      if (pilihan == 1) {
        hasil = a + b;
      } else if (pilihan == 2) {
        hasil = a - b;
      } else if (pilihan == 3) {
        hasil = a * b;
      } else if (pilihan == 4) {
        if (b == 0) {
          print("Pembagian dengan nol tidak bisa dilakukan");
          continue;
        }
        hasil = a / b;
      }
      print("Hasil: $hasil");
    }
  }
}