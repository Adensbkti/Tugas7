import 'package:flutter/material.dart';

class Produk {
  String nama;
  Produk(this.nama);
}

class Keranjang extends ChangeNotifier {
  List<Produk> p = [
    Produk('Hui'),
    Produk('Kacank'),
    Produk('Hui Bolet'),
    Produk('Kentank'),
  ];

  List<Produk> _item = [];
  List<Produk> get item => _item;

  int get total => _item.length;

  void add(Produk p) {
    _item.add(p);
    notifyListeners();
  }

  void dellete(Produk p){
    _item.remove(p);
    notifyListeners();
  }
}
