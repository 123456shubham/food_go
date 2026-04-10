import 'package:flutter/material.dart';
import 'checkout_screen.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {

  int quantity = 1;
  bool isFavorite = false;
  int price = 149;

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.grey[100],

      appBar: AppBar(
        title: Text(
          "Product Details",
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),

      body: Column(
        children: [

          /// PRODUCT IMAGE
          Container(
            color: isDark ? Colors.grey[900] : Colors.white,
            width: double.infinity,
            child: Stack(
              children: [

                Center(
                  child: Image.asset(
                    "assets/images/burger1.png",
                    height: 250,
                  ),
                ),

                /// Discount Badge
                Positioned(
                  top: 15,
                  left: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      "30% OFF",
                      style: TextStyle(
                          color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),

                /// Favorite Button
                Positioned(
                  top: 15,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    child: AnimatedScale(
                      scale: isFavorite ? 1.2 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.grey[800]
                              : Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 6,
                              color: Colors.black26,
                            )
                          ],
                        ),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite
                              ? Colors.red
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                )

              ],
            ),
          ),

          const SizedBox(height: 10),

          /// DETAILS SECTION
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.white,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Product Name
                  const Text(
                    "Chicken Burger",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  /// Rating
                  Row(
                    children: const [

                      Icon(Icons.star,
                          color: Colors.orange, size: 18),
                      Icon(Icons.star,
                          color: Colors.orange, size: 18),
                      Icon(Icons.star,
                          color: Colors.orange, size: 18),
                      Icon(Icons.star,
                          color: Colors.orange, size: 18),
                      Icon(Icons.star_half,
                          color: Colors.orange, size: 18),

                      SizedBox(width: 6),

                      Text(
                        "4.5 (120 Reviews)",
                        style: TextStyle(color: Colors.grey),
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// Price
                  Row(
                    children: const [

                      Text(
                        "₹149",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 10),

                      Text(
                        "₹199",
                        style: TextStyle(
                          decoration:
                          TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// Description
                  const Text(
                    "This delicious chicken burger is made with fresh ingredients, soft bun and juicy chicken patty. Perfect for your hunger cravings.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 25),

                  /// Quantity Selector
                  Row(
                    children: [

                      const Text(
                        "Quantity",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const Spacer(),

                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [

                            /// ➖ DECREMENT
                            IconButton(
                              onPressed: () {
                                if (quantity > 1) {
                                  setState(() {
                                    quantity--;
                                  });
                                }
                              },
                              icon: const Icon(Icons.remove),
                            ),

                            /// 🔥 ANIMATED QUANTITY TEXT
                            SizedBox(
                              width: 40,
                              child: Center(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  transitionBuilder: (child, animation) {

                                    final isIncrement =
                                        (int.tryParse(child.key.toString()) ?? quantity) > quantity;

                                    final offsetAnimation = Tween<Offset>(
                                      begin: isIncrement
                                          ? const Offset(0, 1)   // bottom → top
                                          : const Offset(0, -1), // top → bottom
                                      end: Offset.zero,
                                    ).animate(animation);

                                    return SlideTransition(
                                      position: offsetAnimation,
                                      child: child,
                                    );
                                  },
                                  child: Text(
                                    "$quantity",
                                    key: ValueKey<int>(quantity),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            /// ➕ INCREMENT
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  quantity++;
                                });
                              },
                              icon: const Icon(Icons.add),
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  /// TOTAL PRICE
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        "Total",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "₹${price * quantity}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  /// BUTTONS
                  Row(
                    children: [

                      /// Add To Cart
                      Expanded(
                        child: SizedBox(
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () {

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text(
                                      "Added $quantity item(s) to cart"),
                                ),
                              );

                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[800],
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Add To Cart",
                              style: TextStyle(
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      /// BUY NOW
                      Expanded(
                        child: SizedBox(
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () {

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  const CheckoutScreen(),
                                ),
                              );

                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Buy Now",
                              style: TextStyle(
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}