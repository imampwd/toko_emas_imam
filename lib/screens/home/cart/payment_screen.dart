import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants.dart';
import '../../../providers/cart_provider.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pembayaran",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: kPrimaryGold,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Alamat Pengiriman",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kDarkGold,
              ),
            ),
            const SizedBox(height: 8),
            Text(cart.alamatPengiriman ?? "-"),
            const SizedBox(height: 16),
            const Text(
              "Nomor HP",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kDarkGold,
              ),
            ),
            const SizedBox(height: 8),
            Text(cart.noHp ?? "-"),
            const Divider(height: 32),
            const Text(
              "Metode Pembayaran",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kDarkGold,
              ),
            ),
            const ListTile(
              leading: Icon(Icons.money, color: kDarkGold),
              title: Text("Cash on Delivery (COD)"),
              subtitle: Text("Bayar langsung saat barang diterima"),
            ),
            const Divider(),
            const Text(
              "Jasa Pengiriman",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kDarkGold,
              ),
            ),
            const ListTile(
              leading: Icon(Icons.local_shipping, color: kDarkGold),
              title: Text("Pengiriman langsung dari toko"),
              subtitle: Text("Barang dikirim oleh kurir toko"),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Provider.of<CartProvider>(context, listen: false).simpanPesanan();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Pesanan berhasil! Kurir toko akan menghubungi Anda."),
                    duration: Duration(seconds: 3),
                  ),
                );
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryGold,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              icon: const Icon(Icons.check_circle),
              label: const Text("Konfirmasi Pembayaran"),
            ),
          ],
        ),
      ),
    );
  }
}
