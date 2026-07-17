import 'kendaraan.dart';

class Motor extends Kendaraan {
  final int kapasitasMesin;

  Motor(String nama, double hargaSewa, this.kapasitasMesin)
    : super(nama, hargaSewa);

  @override
  void tampilkanInfo() {
    print(buatInfo('Motor', 'Kapasitas: ${kapasitasMesin}cc'));
  }
}
