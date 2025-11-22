import 'package:flutter/material.dart';
import '../models/cart_model.dart';

class CartDetailPage extends StatelessWidget {
  final CartItem item;

  const CartDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final price = item.product.price ?? 0;
    final total = price * item.quantity;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      /// --- APP BAR ---
      appBar: AppBar(
        elevation: 0,
        title: Text(
          "Detail: ${item.product.name}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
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

      /// --- BODY ---
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.blueGrey.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),

          /// --- CONTENT ---
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- ICON / GAMBAR ---
              Center(
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.shopping_bag_rounded,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // --- NAMA PRODUK ---
              Text(
                item.product.name ?? "Tidak ada nama",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3A47),
                ),
              ),

              const SizedBox(height: 16),

              // --- INFORMASI ---
              _infoRow("Harga Satuan", "Rp $price"),
              const SizedBox(height: 10),

              _infoRow("Jumlah", "${item.quantity}"),
              const SizedBox(height: 10),

              const Divider(thickness: 1, height: 25, color: Colors.black12),

              _infoRow(
                "Total Harga",
                "Rp $total",
                isTotal: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// --- WIDGET INFORMASI RAPI DAN KONSISTEN ---
  Widget _infoRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 17 : 15,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
            color: const Color(0xFF2C3A47),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF4A90E2),
          ),
        ),
      ],
    );
  }
}
