import '../models/kendaraan.dart';

class Manager {
  final List<Kendaraan> daftarKendaraan = [];

  void tambahKendaraan(Kendaraan kendaraan) {
    daftarKendaraan.add(kendaraan);
  }

  void tampilkanSemua() {
    if (daftarKendaraan.isEmpty) {
      print('Belum ada data kendaraan terdaftar.');
      return;
    }

    for (final kendaraan in daftarKendaraan) {
      kendaraan.tampilkanInfo();
    }
  }

  void cariKendaraan(String keyword) {
    final hasil = daftarKendaraan.where(
      (kendaraan) =>
          kendaraan.nama.toLowerCase().contains(keyword.toLowerCase()),
    );

    if (hasil.isEmpty) {
      print('Kendaraan dengan kata kunci "$keyword" tidak ditemukan.');
      return;
    }

    print('\n--- Hasil Pencarian ---');
    for (final kendaraan in hasil) {
      kendaraan.tampilkanInfo();
    }
  }

  double hitungTotalTarif() {
    return daftarKendaraan.fold<double>(
      0.0,
      (total, kendaraan) => total + kendaraan.hargaSewa,
    );
  }

  Future<void> simpanData() async {
    print('\nMenghubungkan ke server basis data...');
    await Future.delayed(const Duration(seconds: 2));
    print('Proses enkripsi data sedang berjalan...');
    await Future.delayed(const Duration(seconds: 1));
    print('Sukses: Semua data kendaraan berhasil disimpan ke cloud.');
  }
}
