import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];
  String? _alamatPengiriman;
  String? _noHp;

  final List<Map<String, dynamic>> _riwayatPesanan = [];
  List<Map<String, dynamic>> get riwayatPesanan => _riwayatPesanan;

  List<Product> get items => _items;
  String? get alamatPengiriman => _alamatPengiriman;
  String? get noHp => _noHp;

  void addItem(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeItem(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _alamatPengiriman = null;
    _noHp = null;
    notifyListeners();
  }

  String formatRupiah(int angka) {
    return NumberFormat.currency(
      locale: "id_ID",
      symbol: "Rp ",
      decimalDigits: 0,
    ).format(angka);
  }

  String get totalHarga {
    int total = 0;
    for (var item in _items) {
      final hargaStr = item.harga.replaceAll(RegExp(r'[^0-9]'), '');
      final hargaInt = int.tryParse(hargaStr) ?? 0;
      total += hargaInt;
    }
    return formatRupiah(total);
  }

  void setPengiriman(String alamat, String hp) {
    _alamatPengiriman = alamat;
    _noHp = hp;
    notifyListeners();
  }

  void simpanPesanan() {
    if (_items.isEmpty) return;
    _riwayatPesanan.add({
      "produk": List<Product>.from(_items),
      "alamat": _alamatPengiriman,
      "noHp": _noHp,
      "total": totalHarga,
      "tanggal": DateTime.now(),
    });
    clearCart();
    notifyListeners();
  }
}
