// cart_model.dart

import 'dart:convert';
import 'product_model.dart';

CartModel cartModelFromJson(String str) => CartModel.fromJson(json.decode(str));

String cartModelToJson(CartModel data) => json.encode(data.toJson());

class CartModel {
    List<CartItem> items;
    int total;

    CartModel({
        required this.items,
        required this.total,
    });

    factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
        items: List<CartItem>.from(
            json["items"].map((x) => CartItem.fromJson(x))),
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
        "total": total,
    };
}

class CartItem {
    ProductModel product; // PRODUK ASLI
    int quantity; // JUMLAH

    CartItem({
        required this.product,
        required this.quantity,
    });

    factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        product: ProductModel.fromJson(json["product"]),
        quantity: json["quantity"],
    );

    Map<String, dynamic> toJson() => {
        "product": product.toJson(),
        "quantity": quantity,
    };
}
