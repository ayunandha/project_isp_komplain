import 'dart:io';
import 'komplain.dart';
import 'gangguan.dart';
import 'queue.dart';
import 'stack.dart';

class ConsoleMenu {
  final Queue _antrian = Queue();
  final Stack _riwayat = Stack();
  int _idCounter = 1;

  String _generateId() {
    return 'K${_idCounter.toString().padLeft(3, '0')}';
  }

  void jalankan() {
    while (true) {
      _tampilkanMenu();

      String? pilihan = stdin.readLineSync();

      switch (pilihan) {
        case '1':
          _catatKomplain();
          break;

        case '2':
          _lihatAntrian();
          break;

        case '3':
          _prosesKomplain();
          break;

        case '4':
          _lihatRiwayat();
          break;

        case '5':
          _cariKomplain();
          break;

        case '0':
          print('\nTerima kasih. Program selesai.');
          return;

        default:
          print('\nPilihan tidak valid!');
      }
    }
  }

  void _tampilkanMenu() {
    print('\n==========================================');
    print(' SISTEM KOMPLAIN PELANGGAN ISP');
    print(' PT Galadata Inetmedia Rogojampi');
    print('==========================================');
    print(' [1] Catat Komplain Baru');
    print(' [2] Lihat Antrian Komplain');
    print(' [3] Proses Komplain');
    print(' [4] Lihat Riwayat Komplain Selesai');
    print(' [5] Cari Komplain');
    print(' [0] Keluar');
    print('==========================================');

    stdout.write('Pilihan Anda: ');
  }

  void _catatKomplain() {
    print('\n--- CATAT KOMPLAIN BARU ---');

    stdout.write('Nama pelanggan : ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Alamat : ');
    String alamat = stdin.readLineSync() ?? '';

    print('\nJenis gangguan:');
    print(' [1] Internet Mati');
    print(' [2] Koneksi Lambat');
    print(' [3] Gangguan Perangkat');

    stdout.write('Pilihan: ');
    String? pilihanGangguan = stdin.readLineSync();

    Gangguan gangguan;

    switch (pilihanGangguan) {
      case '1':
        gangguan = GangguanMati();
        break;

      case '2':
        gangguan = GangguanLambat();
        break;

      case '3':
        gangguan = GangguanPerangkat();
        break;

      default:
        print('Pilihan tidak valid, pakai Internet Mati.');
        gangguan = GangguanMati();
    }

    String id = _generateId();
    _idCounter++;

    Komplain k = Komplain(
      id: id,
      namaPelanggan: nama,
      alamat: alamat,
      gangguan: gangguan,
    );

    _antrian.enqueue(k);

    print('\n✓ Komplain berhasil dicatat!');
    print(' ID : $id');
    print(' Nama : $nama');
    print(' Gangguan : ${gangguan.getDeskripsi()}');
    print(' Status : Menunggu');
  }

  void _lihatAntrian() {
    print('\n--- ANTRIAN KOMPLAIN ---');
    print('Total antrian: ${_antrian.size}');
    _antrian.tampilAntrian();
  }

  void _prosesKomplain() {
    print('\n--- PROSES KOMPLAIN ---');

    Komplain? k = _antrian.dequeue();

    if (k == null) {
      print('Antrian kosong!');
    } else {
      k.status = 'Selesai';

      _riwayat.push(k);

      print('✓ Komplain berhasil diproses!');
      print(' ID : ${k.id}');
      print(' Nama : ${k.namaPelanggan}');
      print(' Gangguan : ${k.gangguan.jenis}');
      print(' Status : Selesai');
      print('Sisa antrian: ${_antrian.size}');
    }
  }

  void _lihatRiwayat() {
    print('\n--- RIWAYAT KOMPLAIN SELESAI ---');
    print('Total selesai: ${_riwayat.size}');
    _riwayat.tampilRiwayat();
  }

  void _cariKomplain() {
    print('\n--- CARI KOMPLAIN ---');

    stdout.write('Masukkan ID komplain: ');
    String? id = stdin.readLineSync();

    print('Fitur pencarian akan mencari di antrian dan riwayat.');
  }
}