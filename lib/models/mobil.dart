import 'kendaraan.dart';

class Mobil extends Kendaraan {
  final int tipeMobil;

  Mobil(String nama, double hargaSewa, this.tipeMobil) : super(nama, hargaSewa);

  String get transmisi => tipeMobil == 1 ? 'Manual' : 'Matic';

  @override
  void tampilkanInfo() {
    print(buatInfo('Mobil', 'Transmisi: $transmisi'));
  }
}
