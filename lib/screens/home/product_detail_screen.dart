import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import 'cart/cart_screen.dart';
import 'widgets/cart_badge.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.nama),
        backgroundColor: kPrimaryGold,
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return IconButton(
                icon: CartBadge(count: cart.items.length),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.35,
              child: Image.asset(product.gambar, fit: BoxFit.contain),
            ),
            const SizedBox(height: 16),
            Text(product.nama,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: kDarkGold)),
            const SizedBox(height: 8),
            Text(product.harga,
                style: const TextStyle(
                    fontSize: 18, color: kPrimaryGold, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            Text(product.deskripsi),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      cart.addItem(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${product.nama} ditambahkan ke keranjang")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kDarkGold, foregroundColor: Colors.white),
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Tambahkan ke Keranjang"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      cart.addItem(product);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green, foregroundColor: Colors.white),
                    icon: const Icon(Icons.payment),
                    label: const Text("Beli Langsung"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
