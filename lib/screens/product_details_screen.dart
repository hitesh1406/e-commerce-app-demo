import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_service.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final int productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late Future<ProductModel> _future;

  int quantity = 1;
  int selectedColor = 0;
  int selectedTab = 0;

  final List<Color> colorOptions = [
    Colors.black,
    Colors.pink,
    Colors.orange,
    Colors.blue,
    Colors.grey,
  ];

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchProductById(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: FutureBuilder<ProductModel>(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final p = snap.data!;

          return Column(
            children: [

              /// IMAGE SECTION
              /// IMAGE SECTION WITH TOP ICONS
              Stack(
                children: [
                  Container(
                    height: 330,
                    width: double.infinity,
                    color: Colors.grey.shade100,
                    child: Image.network(
                      p.image,
                      fit: BoxFit.contain,
                    ),
                  ),

                  /// BACK ICON (TOP LEFT)
                  Positioned(
                    top: 50,
                    left: 16,
                    child: _circleIcon(Icons.arrow_back, () {
                      Navigator.pop(context);
                    }),
                  ),

                  /// RIGHT ICONS (SHARE + LIKE)
                  Positioned(
                    top: 50,
                    right: 16,
                    child: Row(
                      children: [
                        _circleIcon(Icons.share_outlined, () {
                          // share action
                        }),
                        const SizedBox(width: 10),
                        _circleIcon(Icons.favorite_border, () {
                          // like action
                        }),
                      ],
                    ),
                  ),
                ],
              ),


              /// CONTENT
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          p.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$${p.price}",
                              style: const TextStyle(
                                fontSize: 22,
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text("Seller: Syed Noman"),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: const [
                            Icon(Icons.star,
                                color: Colors.orange, size: 18),
                            SizedBox(width: 4),
                            Text("4.8 (320 Review)",
                                style: TextStyle(color: Colors.grey)),
                          ],
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Color",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),

                        Row(
                          children: List.generate(colorOptions.length, (i) {
                            return GestureDetector(
                              onTap: () {
                                setState(() => selectedColor = i);
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 12),
                                height: 34,
                                width: 34,
                                decoration: BoxDecoration(
                                  color: colorOptions[i],
                                  shape: BoxShape.circle,
                                  border: selectedColor == i
                                      ? Border.all(
                                      color: Colors.orange, width: 3)
                                      : null,
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 24),

                        /// TABS
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _tabButton("Description", 0),
                            _tabButton("Specifications", 1),
                            _tabButton("Reviews", 2),
                          ],
                        ),

                        const SizedBox(height: 16),

                        _tabContent(p.description),

                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ),

              /// 🔥 BOTTOM BAR (BLACK PILL + ORANGE BUTTON INSIDE)
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Row(
                    children: [

                      /// - BUTTON
                      GestureDetector(
                        onTap: () {
                          if (quantity > 1) {
                            setState(() => quantity--);
                          }
                        },
                        child: const Icon(Icons.remove,
                            color: Colors.white),
                      ),

                      const SizedBox(width: 14),

                      /// COUNT
                      Text(
                        "$quantity",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 14),

                      /// + BUTTON
                      GestureDetector(
                        onTap: () {
                          setState(() => quantity++);
                        },
                        child: const Icon(Icons.add,
                            color: Colors.white),
                      ),

                      const Spacer(),

                      /// ADD TO CART (ORANGE)
                      GestureDetector(
                        onTap: () {
                          cart.addProduct(p);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CartScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: 42,
                          padding: const EdgeInsets.symmetric(horizontal: 58),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(26),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            "Add to Cart",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// HELPERS
  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.white,
        radius: 20,
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  Widget _tabButton(String text, int index) {
    final active = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedTab = index);
      },
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.orange : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _tabContent(String desc) {
    if (selectedTab == 1) {
      return const Text("Specifications will be here.");
    } else if (selectedTab == 2) {
      return const Text("Reviews will be here.");
    }
    return Text(desc);
  }
}
