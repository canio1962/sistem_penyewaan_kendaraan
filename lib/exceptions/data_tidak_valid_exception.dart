class DataTidakValidException implements Exception {
  final String pesan;

  DataTidakValidException(this.pesan);

  @override
  String toString() => 'Kesalahan Input: $pesan';
}