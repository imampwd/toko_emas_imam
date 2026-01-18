import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants.dart';
import '../../../models/product_model.dart';

class RiwayatDetailScreen extends StatelessWidget {
  final Map<String, dynamic> pesanan;

  const RiwayatDetailScreen({super.key, required this.pesanan});

  @override
  Widget build(BuildContext context) {
    final produkList = pesanan["produk"] as List<Product>;
    final tanggal = pesanan["tanggal"] as DateTime;

    final tanggalFormat = DateFormat("d MMMM yyyy, HH:mm", "id_ID").format(tanggal);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Pesanan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: kPrimaryGold,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("Alamat: ${pesanan["alamat"]}"),
            Text("No HP: ${pesanan["noHp"]}"),
            Text("Tanggal: $tanggalFormat"),
            Text(
              "Total: ${pesanan["total"]}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: kDarkGold,
              ),
            ),
            const Divider(height: 24),
            const Text(
              "Produk dalam pesanan:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: kDarkGold,
              ),
            ),
            const SizedBox(height: 12),
            ...produkList.map((p) => ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  p.gambar,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(p.nama),
              subtitle: Text(p.harga),
            )),
          ],
        ),
      ),
    );
  }
}
