import 'gangguan.dart';

class Komplain {
  final String _id;
  final String _namaPelanggan;
  final String _alamat;
  final Gangguan _gangguan;
  String _status;

  Komplain({
    required String id,
    required String namaPelanggan,
    required String alamat,
    required Gangguan gangguan,
  })  : _id = id,
        _namaPelanggan = namaPelanggan,
        _alamat = alamat,
        _gangguan = gangguan,
        _status = 'Menunggu';

  String get id => _id;
  String get namaPelanggan => _namaPelanggan;
  String get alamat => _alamat;
  Gangguan get gangguan => _gangguan;
  String get status => _status;

  set status(String s) => _status = s;

  @override
  String toString() {
    return 'ID: $_id | Nama: $_namaPelanggan | Gangguan: ${_gangguan.jenis} | Status: $_status';
  }
}