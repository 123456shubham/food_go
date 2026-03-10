import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
const WishlistScreen({super.key});

@override
State<WishlistScreen> createState() => _WishlistScreen();
}

class _WishlistScreen extends State<WishlistScreen> {

List<Map<String, dynamic>> wishlist = [
{
"name": "Chicken Burger",
"price": "₹149",
"image": "assets/images/burger1.png",
"rating": 4.5
},
{
"name": "Veg Pizza",
"price": "₹199",
"image": "assets/images/pizza.png",
"rating": 4.2
},
{
"name": "Chinese Fried Rice",
"price": "₹99",
"image": "assets/images/chinese.png",
"rating": 4.3
}
];

@override
Widget build(BuildContext context) {

final isDark = Theme.of(context).brightness == Brightness.dark;

return Scaffold(
// appBar: AppBar(
// title: const Text("My Wishlist"),
// centerTitle: false,
// elevation: 0,
// ),

body: ListView.builder(
padding: const EdgeInsets.all(15),
itemCount: wishlist.length,
itemBuilder: (context, index) {

final item = wishlist[index];

return AnimatedContainer(
duration: const Duration(milliseconds: 300),
margin: const EdgeInsets.only(bottom: 15),

decoration: BoxDecoration(
color: isDark ? Colors.grey[900] : Colors.white,
borderRadius: BorderRadius.circular(16),
boxShadow: [
if (!isDark)
const BoxShadow(
blurRadius: 10,
color: Colors.black12,
offset: Offset(0,4),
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

/// Product Info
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

const SizedBox(height: 4),

Row(
children: [

const Icon(
Icons.star,
color: Colors.orange,
size: 16,
),

const SizedBox(width: 4),

Text(
item["rating"].toString(),
style: const TextStyle(
color: Colors.grey,
),
),
],
),

const SizedBox(height: 8),

Text(
item["price"],
style: const TextStyle(
fontSize: 16,
color: Colors.green,
fontWeight: FontWeight.bold,
),
),
],
),
),

/// Actions
Column(
children: [

/// Remove from wishlist
GestureDetector(
onTap: () {

setState(() {
wishlist.removeAt(index);
});

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("Removed from wishlist"),
),
);
},

child: AnimatedContainer(
duration: const Duration(milliseconds: 200),
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(
color: Colors.red.withOpacity(0.1),
shape: BoxShape.circle,
),
child: const Icon(
Icons.favorite,
color: Colors.red,
),
),
),

const SizedBox(height: 10),

/// Add to cart button
ElevatedButton(
onPressed: () {

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
"${item["name"]} added to cart"),
),
);
},

style: ElevatedButton.styleFrom(
padding: const EdgeInsets.symmetric(
horizontal: 12, vertical: 6),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(8),
),
),

child: const Text(
"Add",
style: TextStyle(fontSize: 12),
),
)
],
)
],
),
),
);
},
),
);
}
}
