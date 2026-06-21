abstract class Gangguan {
  final String jenis;

  Gangguan({required this.jenis});

  String getDeskripsi();
}

class GangguanMati extends Gangguan {
  GangguanMati() : super(jenis: 'Internet Mati');

  @override
  String getDeskripsi() =>
      'Internet Mati | Tidak ada koneksi sama sekali';
}

class GangguanLambat extends Gangguan {
  GangguanLambat() : super(jenis: 'Koneksi Lambat');

  @override
  String getDeskripsi() =>
      'Koneksi Lambat | Kecepatan di bawah normal';
}

class GangguanPerangkat extends Gangguan {
  GangguanPerangkat() : super(jenis: 'Gangguan Perangkat');

  @override
  String getDeskripsi() =>
      'Gangguan Perangkat | Router/modem bermasalah';
}