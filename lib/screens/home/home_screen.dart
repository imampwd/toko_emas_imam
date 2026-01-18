import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import 'cart/cart_screen.dart';
import 'cart/riwayat_screen.dart';
import 'widgets/product_card.dart';
import 'widgets/cart_badge.dart';
import '../auth/login_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> _daftarEmas = [
    Product(id: "1", nama: "Logam Mulia Antam 1g", harga: "Rp2.650.000", deskripsi: "Emas batangan murni 24 karat seberat 1 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam1g.jpg"),
    Product(id: "2", nama: "Cincin Kawin", harga: "Rp13.500.000", deskripsi: "Sepasang cincin kawin elegan dengan kadar emas 18Karat.", gambar: "assets/cincin_kawin.jpg"),
    Product(id: "3", nama: "Logam Mulia Antam 2g", harga: "Rp5.200.000", deskripsi: "Emas batangan murni 24 karat seberat 2 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam2g.jpg"),
    Product(id: "4", nama: "Logam Mulia Antam 3g", harga: "Rp7.800.000", deskripsi: "Emas batangan murni 24 karat seberat 3 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam3g.jpg"),
    Product(id: "5", nama: "Logam Mulia Antam 5g", harga: "Rp13.000.000", deskripsi: "Emas batangan murni 24 karat seberat 5 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam5g.jpg"),
    Product(id: "6", nama: "Logam Mulia Antam 10g", harga: "Rp26.000.000", deskripsi: "Emas batangan murni 24 karat seberat 10 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam10g.jpg"),
    Product(id: "7", nama: "Logam Mulia Antam 25g", harga: "Rp65.000.000", deskripsi: "Emas batangan murni 24 karat seberat 25 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam25g.jpg"),
    Product(id: "8", nama: "Logam Mulia Antam 50g", harga: "Rp260.000.000", deskripsi: "Emas batangan murni 24 karat seberat 50 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam50g.jpg"),
    Product(id: "9", nama: "Kalung Emas UBS Lifestyle 5g", harga: "Rp11.500.000", deskripsi: "Kalung emas UBS Lifestyle 5gram 18karat", gambar: "assets/kalung_ubs.jpeg"),
    Product(id: "10", nama: "Logam Mulia Antam 100g", harga: "Rp260.000.000", deskripsi: "Emas batangan murni 24 karat seberat 100 gram diproduksi oleh PT Aneka Tambang Tbk dengan model kartu dan telah memiliki sertifikat London Bullion Market Association (LBMA) yang berlaku internasional sudah ada sertifikat resmi certieye.", gambar: "assets/antam100g.jpg"),
  ];

  List<Product> _produkDipilih = [];

  @override
  void initState() {
    super.initState();
    _produkDipilih = _daftarEmas;
  }

  void _jalankanPencarian(String keyword) {
    setState(() {
      if (keyword.isEmpty) {
        _produkDipilih = _daftarEmas;
      } else {
        _produkDipilih = _daftarEmas
            .where((p) => p.nama.toLowerCase().contains(keyword.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          kAppName,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: kPrimaryGold,
        centerTitle: true,
        elevation: 0,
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
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RiwayatScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) => _jalankanPencarian(value),
              decoration: InputDecoration(
                hintText: 'Cari koleksi perhiasan...',
                prefixIcon: const Icon(Icons.search, color: kPrimaryGold),
                filled: true,
                fillColor: kLightGold,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Keranjang: ${cart.items.length} item",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: kDarkGold,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CartScreen()),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart, color: kPrimaryGold),
                      label: const Text(
                        "Lihat Keranjang",
                        style: TextStyle(color: kPrimaryGold),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _produkDipilih.isEmpty
                ? const Center(child: Text("Koleksi tidak ditemukan..."))
                : GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 300,
                childAspectRatio: 0.75,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemCount: _produkDipilih.length,
              itemBuilder: (context, index) {
                final product = _produkDipilih[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                  child: ProductCard(
                    item: product,
                    onAddToCart: () {
                      cart.addItem(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${product.nama} ditambahkan ke keranjang"),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
