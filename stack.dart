import 'komplain.dart';

class Stack {
  final List<Komplain> _data = [];

  void push(Komplain k) {
    _data.add(k);
  }

  Komplain? pop() {
    if (isEmpty) return null;

    return _data.removeLast();
  }

  Komplain? peek() {
    if (isEmpty) return null;

    return _data.last;
  }

  bool get isEmpty => _data.isEmpty;

  int get size => _data.length;

  void tampilRiwayat() {
    if (_data.isEmpty) {
      print('Belum ada riwayat komplain selesai.');
      return;
    }

    List<Komplain> riwayat = List.from(_data.reversed);

    for (int i = 0; i < riwayat.length; i++) {
      print('${i + 1}. ${riwayat[i]}');
    }
  }
}