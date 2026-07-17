import 'package:sistem_penyewaan_kendaraan/sistem_penyewaan_kendaraan.dart';
import 'package:test/test.dart';

void main() {
  group('Manager', () {
    test('menambahkan kendaraan dan menghitung total tarif', () {
      final manager = Manager();
      manager.tambahKendaraan(Mobil('Toyota Avanza', 350000, 2));
      manager.tambahKendaraan(Motor('Honda Vario 160', 100000, 160));

      expect(manager.daftarKendaraan.length, 2);
      expect(manager.hitungTotalTarif(), 450000);
    });
  });
}
