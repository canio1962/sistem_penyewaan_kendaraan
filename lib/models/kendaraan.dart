abstract class Kendaraan {
  String _nama;
  double _hargaSewa;

  Kendaraan(this._nama, this._hargaSewa) {
    _validasiNama(_nama);
    _validasiHarga(_hargaSewa);
  }

  String get nama => _nama;
  set nama(String value) {
    _validasiNama(value);
    _nama = value;
  }

  double get hargaSewa => _hargaSewa;
  set hargaSewa(double value) {
    _validasiHarga(value);
    _hargaSewa = value;
  }

  String formatHargaSewa() => 'Rp${hargaSewa.toStringAsFixed(0)}';

  String buatInfo(String jenis, String detailTambahan) {
    return '[$jenis] Nama: $nama | Tarif/Hari: ${formatHargaSewa()} | $detailTambahan';
  }

  void tampilkanInfo();

  void _validasiNama(String value) {
    if (value.trim().isEmpty) {
      throw Exception('Nama kendaraan tidak boleh kosong');
    }
  }

  void _validasiHarga(double value) {
    if (value < 0) {
      throw Exception('Harga sewa tidak boleh negatif');
    }
  }
}
