import 'dart:io';

import 'package:sistem_penyewaan_kendaraan/sistem_penyewaan_kendaraan.dart';

void main() async {
  final manager = Manager();
  var sedangBerjalan = true;

  manager.tambahKendaraan(Mobil('Toyota Avanza', 350000, 2));
  manager.tambahKendaraan(Motor('Honda Vario 160', 100000, 160));

  print('=== SISTEM PENYEWAAN KENDARAAN ===');

  while (sedangBerjalan) {
    tampilkanMenu();
    final pilihan = bacaInput('Pilih menu 1-6: ');

    switch (pilihan) {
      case '1':
        await tambahDataKendaraan(manager);
        break;

      case '2':
        print('\n=== DAFTAR SEMUA KENDARAAN ===');
        manager.tampilkanSemua();
        break;

      case '3':
        final keyword = bacaInput('\nMasukkan kata kunci nama kendaraan: ');
        manager.cariKendaraan(keyword);
        break;

      case '4':
        final total = manager.hitungTotalTarif();
        print('\n=============================================');
        print(
          'Total potensi pendapatan sewa (seluruh unit): Rp${total.toStringAsFixed(0)}',
        );
        print('=============================================');
        break;

      case '5':
        await manager.simpanData();
        break;

      case '6':
        print('\nTerima kasih telah menggunakan sistem ini. Sesi berakhir.');
        sedangBerjalan = false;
        break;

      default:
        print(
          '\nPilihan tidak tersedia. Silakan masukkan nomor menu yang benar (1-6).',
        );
    }
  }
}

void tampilkanMenu() {
  print('\n===== MENU =====');
  print('1. Tambah Data');
  print('2. Lihat Semua Data');
  print('3. Cari Data');
  print('4. Hitung Total Tarif Sewa');
  print('5. Simpan Data');
  print('6. Keluar');
}

String bacaInput(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync() ?? '';
}

Future<void> tambahDataKendaraan(Manager manager) async {
  try {
    print('\nPilih Jenis Kendaraan:');
    print('1. Mobil');
    print('2. Motor');

    final jenis = bacaInput('Pilihan Anda: ');
    if (jenis != '1' && jenis != '2') {
      throw DataTidakValidException('Pilihan tipe kendaraan salah.');
    }

    final nama = bacaInput('Masukkan Nama Kendaraan: ');
    if (nama.trim().isEmpty) {
      throw DataTidakValidException('Nama kendaraan wajib diisi.');
    }

    final inputHarga = bacaInput('Masukkan Tarif Sewa per Hari (Rp): ');
    final harga = double.tryParse(inputHarga);
    if (harga == null || harga < 0) {
      throw DataTidakValidException(
        'Tarif sewa harus diisi angka valid dan tidak negatif.',
      );
    }

    if (jenis == '1') {
      final tipe =
          int.tryParse(
            bacaInput('Masukkan Tipe Transmisi (1: Manual, 2: Matic): '),
          ) ??
          1;
      manager.tambahKendaraan(Mobil(nama, harga, tipe));
    } else {
      final cc =
          int.tryParse(bacaInput('Masukkan Kapasitas Mesin (cc): ')) ?? 110;
      manager.tambahKendaraan(Motor(nama, harga, cc));
    }

    print('Berhasil: Data kendaraan baru sukses ditambahkan.');
  } on DataTidakValidException catch (e) {
    print(e);
  } catch (e) {
    print('Terjadi kesalahan sistem: $e');
  }
}
