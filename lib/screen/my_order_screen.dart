import 'package:flutter/material.dart';
import 'package:learn/screen/order_details.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreen();
}

class _MyOrdersScreen extends State<MyOrdersScreen>
    with SingleTickerProviderStateMixin {

  final List<Map<String, dynamic>> orders = [
    {
      "name": "Chicken Burger",
      "price": "₹149",
      "date": "12 Mar 2026",
      "status": "Delivered",
      "image": "assets/images/burger1.png"
    },
    {
      "name": "Veg Pizza",
      "price": "₹199",
      "date": "10 Mar 2026",
      "status": "Pending",
      "image": "assets/images/pizza.png"
    },
    {
      "name": "Pan",
      "price": "₹99",
      "date": "05 Mar 2026",
      "status": "Cancelled",
      "image": "assets/images/pan.png"
    }
  ];

  Color statusColor(String status) {
    switch (status) {
      case "Delivered":
        return Colors.green;
      case "Pending":
        return Colors.orange;
      case "Cancelled":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        elevation: 0,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: orders.length,
        itemBuilder: (context, index) {

          final item = orders[index];

          return TweenAnimationBuilder(
            duration: Duration(milliseconds: 400 + (index * 100)),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, double value, child) {

              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: child,
                ),
              );
            },

              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderDetailsScreen(orderStatus: "processing"),
                    ),
                  );
                },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),

              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  if (!isDark)
                    const BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    )
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Row(
                  children: [

                    /// Product Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        item["image"],
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 12),

                    /// Order Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            item["name"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Ordered on ${item["date"]}",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            item["price"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Status Chip
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),

                      decoration: BoxDecoration(
                        color: statusColor(item["status"])
                            .withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        item["status"],
                        style: TextStyle(
                          color: statusColor(item["status"]),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ));
        },
      ),
    );
  }
}
