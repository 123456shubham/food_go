import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String currentLocation = "Fetching location...";
  bool isLoading = true;

  int selectedIndex = 0;
  int cartCount = 0;

  TextEditingController searchController = TextEditingController();
  String searchText = "";

  final List<Map<String, String>> categories = [
    {"name": "Pizza", "image": "assets/images/pizza.png"},
    {"name": "Burger", "image": "assets/images/burger.png"},
    {"name": "Tacos", "image": "assets/images/tacos.png"},
    {"name": "Chinese", "image": "assets/images/chinese.png"},
  ];

  final List<Map<String, String>> products = [
    {
      "image": "assets/images/pizza1.png",
      "name": "Cheese Pizza",
      "price": "299",
      "discount": "199",
      "category": "Pizza"
    },
    {
      "image": "assets/images/pizza2.png",
      "name": "Paneer Pizza",
      "price": "299",
      "discount": "199",
      "category": "Pizza"
    },
    {
      "image": "assets/images/burger.png",
      "name": "Chicken Burger",
      "price": "199",
      "discount": "149",
      "category": "Burger"
    },
  ];

  @override
  void initState() {
    super.initState();
    getLocation();
  }

  /// ✅ FIXED LOCATION FUNCTION
  Future<void> getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          currentLocation = "Enable GPS";
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          currentLocation = "Permission denied";
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);

      Placemark place = placemarks.first;

      setState(() {
        currentLocation =
        "${place.locality ?? ''}, ${place.subAdministrativeArea ?? ''}";
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        currentLocation = "Error fetching location";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((p) {
      return p["category"] == categories[selectedIndex]["name"] &&
          p["name"]!.toLowerCase().contains(searchText);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(currentLocation, style: const TextStyle(fontSize: 12)),
        centerTitle: true,
      ),

      /// 🛒 Cart Icon
      // actions: [
      //   Stack(
      //     children: [
      //       IconButton(
      //         icon: const Icon(Icons.shopping_cart),
      //         onPressed: () {},
      //       ),
      //       if (cartCount > 0)
      //         Positioned(
      //           right: 5,
      //           top: 5,
      //           child: CircleAvatar(
      //             radius: 8,
      //             child: Text(cartCount.toString(),
      //                 style: const TextStyle(fontSize: 10)),
      //           ),
      //         )
      //     ],
      //   )
      // ],

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔍 Search
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: searchController,
                onChanged: (val) {
                  setState(() {
                    searchText = val.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search food...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            /// 📂 Categories
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  bool selected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor:
                            selected ? Colors.black : Colors.grey[300],
                            child: Image.asset(categories[index]["image"]!),
                          ),
                          const SizedBox(height: 5),
                          Text(categories[index]["name"]!)
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            /// 🧾 Products Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: filteredProducts.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];

                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 4)
                    ],
                  ),
                  child: Column(
                    children: [
                      Image.asset(product["image"]!, height: 100),
                      const SizedBox(height: 8),
                      Text(product["name"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text("₹${product["discount"]}",
                          style: const TextStyle(color: Colors.green)),
                      const Spacer(),

                      /// 🛒 Add to Cart
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            cartCount++;
                          });
                        },
                        child: const Text("Add"),
                      )
                    ],
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}