import 'package:flutter/material.dart';
import 'package:learn/screen/home.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  String paymentMethod = "Cash on Delivery";

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 900));

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardColor = isDark ? Colors.grey[900] : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
      ),

      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            /// Address Card
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                  )
                ],
              ),
              child: Row(
                children: const [
                  Icon(Icons.location_on,color: Colors.red),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Home Address\n757 Bhaktawar Pur Tanda , Delhi:110036",
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                  Icon(Icons.edit)
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// Order Items
            const Text(
              "Your Order",
              style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            orderItem("Burger", "₹120"),
            orderItem("Pizza", "₹250"),
            orderItem("French Fries", "₹90"),

            const SizedBox(height: 20),

            /// Payment Method
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Payment Method",
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  RadioListTile(
                    value: "Cash on Delivery",
                    groupValue: paymentMethod,
                    onChanged: (value) {
                      setState(() {
                        paymentMethod = value!;
                      });
                    },
                    title: const Text("Cash on Delivery"),
                  ),

                  RadioListTile(
                    value: "Online Payment",
                    groupValue: paymentMethod,
                    onChanged: (value) {
                      setState(() {
                        paymentMethod = value!;
                      });
                    },
                    title: const Text("Online Payment"),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Order Summary
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                  )
                ],
              ),
              child: Column(
                children: const [

                  summaryRow("Subtotal", "₹460"),
                  summaryRow("Delivery Fee", "₹40"),
                  Divider(),
                  summaryRow("Total", "₹500", isBold: true),

                ],
              ),
            ),

            const SizedBox(height: 30),

            /// Place Order Button
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0.8,end: 1),
              duration: const Duration(milliseconds: 700),
              builder: (context,double scale,child){
                return Transform.scale(
                  scale: scale,
                  child: child,
                );
              },
              child: SizedBox(
                height: 55,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      )
                  ),
                    onPressed: () {

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Order Placed Successfully 🎉"),
                          duration: Duration(seconds: 2),
                        ),
                      );

                      Future.delayed(const Duration(seconds: 2), () {

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                              (route) => false,
                        );

                      });

                    },
                  child: const Text(
                    "Place Order",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }

  Widget orderItem(String name,String price){

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      color: isDark ? Colors.grey[900] : Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.fastfood),
        title: Text(name),
        trailing: Text(price),
      ),
    );
  }
}

class summaryRow extends StatelessWidget {

  final String title;
  final String price;
  final bool isBold;

  const summaryRow(this.title,this.price,{this.isBold = false,super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Text(
            title,
            style: TextStyle(
                fontSize: 15,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          ),

          Text(
            price,
            style: TextStyle(
                fontSize: 15,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          )

        ],
      ),
    );
  }
}