import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants.dart';
import '../../../providers/cart_provider.dart';
import '../../../models/product_model.dart';
import 'riwayat_detail_screen.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Riwayat Pesanan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: kPrimaryGold,
        centerTitle: true,
      ),
      body: SafeArea(
        child: cart.riwayatPesanan.isEmpty
            ? const Center(child: Text("Belum ada riwayat pesanan"))
            : SingleChildScrollView(
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cart.riwayatPesanan.length,
            itemBuilder: (context, index) {
              final pesanan = cart.riwayatPesanan[index];
              final produkList = pesanan["produk"] as List<Product>;
              return Card(
                margin: const EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Pesanan ${index + 1} - ${pesanan["total"]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: kDarkGold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text("Alamat: ${pesanan["alamat"]}"),
                      Text("No HP: ${pesanan["noHp"]}"),
                      Text("Tanggal: ${pesanan["tanggal"]}"),
                      const Divider(height: 16),
                      const Text(
                        "Produk:",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: kDarkGold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: produkList.length,
                          separatorBuilder: (_, __) =>
                          const SizedBox(width: 12),
                          itemBuilder: (context, i) {
                            final p = produkList[i];
                            return Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    p.gambar,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  p.nama,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  p.harga,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: kDarkGold,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RiwayatDetailScreen(pesanan: pesanan),
                              ),
                            );
                          },
                          icon: const Icon(Icons.info,
                              color: kPrimaryGold),
                          label: const Text(
                            "Detail Pesanan",
                            style: TextStyle(color: kPrimaryGold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
