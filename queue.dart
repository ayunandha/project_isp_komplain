import 'node.dart';
import 'komplain.dart';

class Queue {
  Node? _head;
  Node? _tail;
  int _size = 0;

  void enqueue(Komplain k) {
    Node nodeBaru = Node(k);

    if (_tail == null) {
      _head = _tail = nodeBaru;
    } else {
      _tail!.next = nodeBaru;
      _tail = nodeBaru;
    }

    _size++;
  }

  Komplain? dequeue() {
    if (_head == null) return null;

    Komplain data = _head!.data;
    _head = _head!.next;

    if (_head == null) _tail = null;

    _size--;

    return data;
  }

  bool get isEmpty => _size == 0;

  int get size => _size;

  void tampilAntrian() {
    if (_head == null) {
      print('Antrian kosong.');
      return;
    }

    Node? current = _head;
    int urutan = 1;

    while (current != null) {
      print('$urutan. ${current.data}');
      current = current.next;
      urutan++;
    }
  }
}