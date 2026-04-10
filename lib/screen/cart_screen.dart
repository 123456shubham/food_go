import 'package:flutter/material.dart';
import 'package:learn/model/CartModel.dart';
import 'package:learn/screen/checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  List<CartModel> cartItems = [

    CartModel(
      quantity: 1,
      productName: "Cheese Pizza",
      productPrice: "299",
      productImage: "assets/images/pizza1.png",
      productDiscount: "199",
      productDiscountPercentage: "10",
    ),

    CartModel(
      quantity: 1,
      productName: "Farmhouse Pizza",
      productPrice: "349",
      productImage: "assets/images/pizza2.png",
      productDiscount: "249",
      productDiscountPercentage: "15",
    ),

    CartModel(
      quantity: 1,
      productName: "Chicken Burger",
      productPrice: "199",
      productImage: "assets/images/burger.png",
      productDiscount: "149",
      productDiscountPercentage: "12",
    ),
  ];

  /// Calculate total price based on discount price and quantity
  double get totalPrice {
    double total = 0;
    for (var item in cartItems) {
      total += (double.parse(item.productDiscount) * item.quantity);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      // appBar: AppBar(
      //   title: const Text("My Cart"),
      //   centerTitle: true,
      //   backgroundColor: theme.scaffoldBackgroundColor,
      //   elevation: 0,
      //   iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      //   titleTextStyle: TextStyle(
      //     color: isDark ? Colors.white : Colors.black,
      //     fontSize: 20,
      //     fontWeight: FontWeight.bold,
      //   ),
      // ),

      body: Stack(
        children: [

          /// List of Cart Items
          ListView.builder(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 90), // leave space for bottom bar
            itemCount: cartItems.length,
            itemBuilder: (context, index) {

              final item = cartItems[index];

              return Dismissible(
                key: Key(item.productName),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                onDismissed: (direction) {
                  setState(() {
                    cartItems.removeAt(index);
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Item removed from cart")),
                  );
                },

                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      if (!isDark)
                        const BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0,4),
                        )
                    ],
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// Product Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          item.productImage,
                          height: 85,
                          width: 85,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 30),

                      /// Product Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              item.productName,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Row(
                              children: [

                                Text(
                                  "₹${item.productDiscount}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(width: 8),

                                Text(
                                  "₹${item.productPrice}",
                                  style: const TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey,
                                  ),
                                ),

                                const SizedBox(width: 10),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    "${item.productDiscountPercentage}% OFF",
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            /// Quantity Controller with animation
                            Container(
                              height: 36,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: theme.dividerColor),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [

                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 18),
                                    onPressed: (){
                                      setState(() {
                                        if(item.quantity > 1){
                                          item.quantity--;
                                        }
                                      });
                                    },
                                  ),

                                  /// Animated quantity text
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    transitionBuilder: (child, animation) =>
                                        ScaleTransition(scale: animation, child: child),
                                    child: Text(
                                      item.quantity.toString(),
                                      key: ValueKey(item.quantity),
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  IconButton(
                                    icon: const Icon(Icons.add, size: 18),
                                    onPressed: (){
                                      setState(() {
                                        item.quantity++;
                                      });
                                    },
                                  ),

                                ],
                              ),
                            ),

                          ],
                        ),
                      ),

                      /// Delete Button
                      // IconButton(
                      //   icon: const Icon(
                      //     Icons.delete_outline,
                      //     color: Colors.red,
                      //   ),
                      //   onPressed: (){
                      //     setState(() {
                      //       cartItems.removeAt(index);
                      //     });
                      //   },
                      // )

                    ],
                  ),
                ),
              );
            },
          ),

          /// Bottom Checkout Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1F1F1F) : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black54 : Colors.black12,
                    blurRadius: 8,
                    offset: const Offset(0,-2),
                  )
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// Total Price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Total",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Text(
                          "₹${totalPrice.toStringAsFixed(0)}",
                          key: ValueKey(totalPrice),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  /// Checkout Button
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutScreen()));

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Proceeding to checkout ₹${totalPrice.toStringAsFixed(0)}")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Checkout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  )

                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}