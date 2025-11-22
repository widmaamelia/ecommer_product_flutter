import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/cart_services.dart';

class DetailPage extends StatelessWidget {
  final ProductModel product;

  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final price = product.price ?? 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        elevation: 0,
        title: Text(
          product.name ?? "Detail Produk",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- IMAGE / GRADIENT ----------------
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.smartphone,
                  size: 80,
                  color: Colors.white.withOpacity(0.95),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- TITLE ----------------
            Text(
              product.name ?? "Tidak ada nama",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3A47),
              ),
            ),

            const SizedBox(height: 10),

            // ---------------- PRICE ----------------
            Row(
              children: const [
                Icon(Icons.local_offer, size: 20, color: Color(0xFF4A90E2)),
                SizedBox(width: 6),
                Text(
                  "Harga",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4A90E2),
                  ),
                )
              ],
            ),
            const SizedBox(height: 4),
            Text(
              "Rp ${price.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A90E2),
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- DESCRIPTION BOX ----------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueGrey.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Text(
                product.description ?? "Tidak ada deskripsi",
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF2C3A47),
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- BUTTON ----------------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 3,
                ),
                icon: const Icon(Icons.add_shopping_cart, size: 20),
                label: const Text(
                  "Tambah ke Keranjang",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  CartService.addToCart(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              '${product.name} ditambahkan!',
                            ),
                          ),
                        ],
                      ),
                      backgroundColor: const Color(0xFF4A90E2),
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(milliseconds: 1200),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
