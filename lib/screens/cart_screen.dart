import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final items = cartProvider.items.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Sepetim")),
      body: items.isEmpty
          ? const Center(
              child: Text(
                "Sepetiniz boş.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final cartItem = items[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: Image.network(cartItem.product.image, width: 50, height: 50, fit: BoxFit.cover),
                          title: Text(cartItem.product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text("${cartItem.product.price} \$"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () {
                                  cartProvider.decrementItem(cartItem.product.id);
                                },
                              ),
                              Text("${cartItem.quantity}", style: const TextStyle(fontSize: 16)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () {
                                  cartProvider.addItem(cartItem.product);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Toplam", style: TextStyle(color: Colors.grey, fontSize: 14)),
                          Text(
                            "${cartProvider.totalAmount.toStringAsFixed(2)} \$",
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          backgroundColor: const Color(0xFFF43F5E),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          // Complete purchase logic
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sipariş tamamlandı!")));
                          cartProvider.clearCart();
                        },
                        child: const Text("Satın Al"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
