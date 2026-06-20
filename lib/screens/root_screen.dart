import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';
import 'product_list_screen.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';
import '../providers/cart_provider.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int currentIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      HomeScreen(onNavigateToProducts: () => _changeTab(1)),
      const ProductListScreen(),
      const FavoritesScreen(),
      const CartScreen(),
    ];
  }

  void _changeTab(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: _changeTab,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: const Color(0xFFF43F5E),
            unselectedItemColor: Colors.grey.shade400,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            elevation: 0,
            items: [
              const BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded), label: "Ana Sayfa"),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.grid_view_rounded), label: "Ürünler"),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_rounded), label: "Favoriler"),
              BottomNavigationBarItem(
                icon: Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    final count = cart.items.values
                        .fold<int>(0, (sum, item) => sum + item.quantity);
                    if (count == 0) return const Icon(Icons.shopping_cart_rounded);
                    return Badge(
                      label: Text(count.toString()),
                      child: const Icon(Icons.shopping_cart_rounded),
                    );
                  },
                ),
                label: "Sepetim",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
