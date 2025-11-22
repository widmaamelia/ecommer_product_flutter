// cart_service.dart
import '../models/cart_model.dart';
import '../models/product_model.dart';

class CartService {
  // List cart item (in-memory)
  static List<CartItem> items = [];

  // Hitung total harga otomatis
  static int get total {
    return items.fold(0, (sum, item) => sum + (item.product.price ?? 0) * item.quantity);
  }

  // 🔥 Hitung total item untuk badge keranjang
  static int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Tambah produk ke cart
  static void addToCart(ProductModel product) {
    final index = items.indexWhere((i) => i.product.id == product.id);

    if (index != -1) {
      // Jika sudah ada, jumlahnya ditambah 1
      items[index].quantity += 1;
    } else {
      // Jika belum ada, buat cart item baru
      items.add(CartItem(product: product, quantity: 1));
    }
  }

  // Hapus item berdasarkan product id
  static void removeItem(int productId) {
    items.removeWhere((i) => i.product.id == productId);
  }

  // Hapus semua item
  static void clear() {
    items.clear();
  }
}
