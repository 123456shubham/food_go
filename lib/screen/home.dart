import 'package:flutter/material.dart';
import 'package:learn/screen/product_details.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:shimmer/shimmer.dart';
import '../helper/permission_service.dart';
import '../model/ProductModel.dart';
import '../model/CategoryModel.dart';
import '../model/NewCartModel.dart';
import '../provider/CartProvider.dart';
import '../provider/SettingProvider.dart';
import '../helper/shared_pref_service.dart';
import '../screen/cart_screen.dart';
import '../screen/login.dart';
import '../screen/profile.dart';
import '../screen/wallet_screen.dart';
import '../screen/wishlist_screen.dart';
import '../screen/application_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  SharedPrefService prefs = SharedPrefService();

  int selectedIndex = 0;
  int bottomIndex = 0;
  bool isDarkTheme = false;
  bool isLoading = true;

  String currentLocation = "Fetching location...";
  TextEditingController searchController = TextEditingController();
  String searchText = "";

  // Track permission states
  bool locationGranted = false;
  bool cameraGranted = false;
  bool microphoneGranted = false;
  bool storageGranted = false;

  final List<CategoryModel> categories = [
    CategoryModel(name: "Pizza", image: "assets/images/pizza.png"),
    CategoryModel(name: "Burger", image: "assets/images/burger.png"),
    CategoryModel(name: "Tacos", image: "assets/images/tacos.png"),
    CategoryModel(name: "Chinese", image: "assets/images/chinese.png"),
  ];

  final List<ProductModel> products = [
    ProductModel(
        image: "assets/images/pizza1.png",
        name: "Cheese Pizza",
        price: "299",
        discountPrice: "199",
        category: "Pizza",
        description: "Delicious cheese pizza with extra cheese"),
    ProductModel(
        image: "assets/images/pizza2.png",
        name: "Paneer Pizza",
        price: "299",
        discountPrice: "199",
        category: "Pizza",
        description: "Paneer pizza with fresh paneer cubes"),
    ProductModel(
        image: "assets/images/pizza3.png",
        name: "Veggie Delight Pizza",
        price: "319",
        discountPrice: "249",
        category: "Pizza",
        description: "Loaded with fresh vegetables and cheese"),
    ProductModel(
        image: "assets/images/pizza4.png",
        name: "Margherita Pizza",
        price: "279",
        discountPrice: "199",
        category: "Pizza",
        description: "Classic margherita with tomato & basil"),
    ProductModel(
        image: "assets/images/burger.png",
        name: "Chicken Burger",
        price: "199",
        discountPrice: "149",
        category: "Burger",
        description: "Tasty burger with crispy chicken patty"),
  ];

  @override
  void initState() {
    super.initState();
    // requestPermissionsAndLoadData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      requestAllPermissions();
    });
  }

  /// Request all permissions on launch
  Future<void> requestAllPermissions() async {
    setState(() {
      isLoading = true;
    });

    storageGranted = await PermissionService.request(PermissionType.storage);
    cameraGranted = await PermissionService.request(PermissionType.camera);
    microphoneGranted = await PermissionService.request(PermissionType.microphone);
    locationGranted = await PermissionService.request(PermissionType.video);

    if (locationGranted) {
      await getLocation();
    }

    // Load cart after permissions
    await Provider.of<CartProvider>(context, listen: false).loadCart();

    setState(() {
      isLoading = false;
    });
  }

  /// Request permissions automatically
  // Future<void> requestPermissionsAndLoadData() async {
  //   await requestPermission(Permission.locationWhenInUse, "Location permission is required to fetch your location.");
  //   await requestPermission(Permission.storage, "Storage permission is required to save files.");
  //   await requestPermission(Permission.camera, "Camera permission is required to take photos.");
  //   await requestPermission(Permission.microphone, "Microphone permission is required to record audio.");
  //
  //   // Load location only if granted
  //   if (await Permission.locationWhenInUse.isGranted) {
  //     await getLocation();
  //   } else {
  //     setState(() {
  //       currentLocation = "Location permission denied";
  //     });
  //   }
  //
  //   // Load cart safely
  //   await Provider.of<CartProvider>(context, listen: false).loadCart();
  //
  //   setState(() {
  //     isLoading = false;
  //   });
  // }

  /// Generic permission request with dialog
  // Future<void> requestPermission(Permission permission, String message) async {
  //   if (!await permission.isGranted) {
  //     PermissionStatus status = await permission.request();
  //
  //     if (status.isDenied || status.isPermanentlyDenied) {
  //       await showPermissionDialog(message);
  //     }
  //   }
  // }

  /// Dialog to open settings
  // Future<void> showPermissionDialog(String message) async {
  //   await showDialog(
  //     context: context,
  //     builder: (_) {
  //       return AlertDialog(
  //         title: const Text("Permission Required"),
  //         content: Text(message),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.pop(context),
  //             child: const Text("Cancel"),
  //           ),
  //           ElevatedButton(
  //             onPressed: () {
  //               openAppSettings();
  //               Navigator.pop(context);
  //             },
  //             child: const Text("Open Settings"),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  /// Get current location
  Future<void> getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          currentLocation = "Location services disabled";
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() {
          currentLocation = "Location permission denied";
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      List<Placemark> placemarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);
      Placemark place = placemarks.first;

      setState(() {
        currentLocation = "${place.locality}, ${place.postalCode}";
      });
    } catch (e) {
      setState(() {
        currentLocation = "Unable to fetch location";
      });
      print("Location Error: $e");
    }
  }

  void openPage(int index) {
    Navigator.pop(context);
    setState(() {
      bottomIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDark ? Colors.grey[900] : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: ColorFiltered(
            colorFilter: ColorFilter.mode(
              isDark ? Colors.white : Colors.black,
              BlendMode.srcIn,
            ),
            child: Image.asset(
              "assets/images/menu.png",
              width: 24,
              height: 24,
            ),
          ),
          onPressed: () {
            scaffoldKey.currentState!.openDrawer();
          },
        ),
        title: Text(
          currentLocation,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      drawer: buildDrawer(isDark),
      body: IndexedStack(
        index: bottomIndex,
        children: [
          isLoading ? shimmerGrid(isDark) : homeBody(isDark),
          const CartScreen(),
          const WishlistScreen(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: buildBottomNav(isDark),
    );
  }

  Widget buildDrawer(bool isDark) {
    return Drawer(
      child: ListView(
        children: [
          const SizedBox(height: 30),
          Image.asset("assets/images/logo.png", height: 70),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: () => openPage(0),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Cart"),
            onTap: () => openPage(1),
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text("Wishlist"),
            onTap: () => openPage(2),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () => openPage(3),
          ),
          ListTile(
            leading: const Icon(Icons.wallet),
            title: const Text("Wallet"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const WalletScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("About us"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ApplicationScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text("Privacy Policy"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ApplicationScreen()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text("Dark Mode"),
            trailing: Switch(
              value: isDark,
              onChanged: (value) {
                setState(() {
                  isDarkTheme = value;
                });
                Provider.of<SettingProvider>(context, listen: false)
                    .toggleTheme(value);
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) {
                  return AlertDialog(
                    title: const Text("Logout"),
                    content: const Text("Are you sure you want to logout?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          await prefs.clear();
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                                (route) => false,
                          );
                        },
                        child: const Text("Logout"),
                      )
                    ],
                  );
                },
              );
            },
          )
        ],
      ),
    );
  }

  Widget buildBottomNav(bool isDark) {
    return BottomNavigationBar(
      currentIndex: bottomIndex,
      onTap: (index) {
        setState(() {
          bottomIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
          icon: Consumer<CartProvider>(
            builder: (context, cartProvider, child) {
              return cartProvider.cartCount == 0
                  ? const Icon(Icons.shopping_cart)
                  : Badge(
                label: Text(cartProvider.cartCount.toString()),
                child: const Icon(Icons.shopping_cart),
              );
            },
          ),
          label: "Cart",
        ),
        const BottomNavigationBarItem(
            icon: Icon(Icons.favorite), label: "Wishlist"),
        const BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }

  /// Home Body with scrollable Column
  Widget homeBody(bool isDark) {
    final theme = Theme.of(context);
    final filteredProducts = products.where((product) {
      bool categoryMatch = product.category == categories[selectedIndex].name;
      bool searchMatch = product.name.toLowerCase().contains(searchText);
      return categoryMatch && searchMatch;
    }).toList();

    return Container(
      color: isDark ? Colors.grey[900] : Colors.grey[100],
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchText = value.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search food...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  fillColor: isDark ? Colors.grey[800] : Colors.white,
                  filled: true,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// Category List
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final item = categories[index];
                  bool isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(color: isDark ? Colors.white : Colors.black, width: 2)
                                  : null,
                            ),
                            child: ClipOval(
                              child: Image.asset(item.image, height: 55, width: 55),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.name,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            /// Product Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.72),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  final cartProvider = Provider.of<CartProvider>(context);
                  int quantity = cartProvider.getQuantity(product.name);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context, MaterialPageRoute(builder: (_) => const ProductDetails()));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: isDark ? Colors.grey[850] : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(color: isDark ? Colors.black54 : Colors.black12, blurRadius: 4)
                          ]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(child: Image.asset(product.image, height: 120)),
                          const SizedBox(height: 8),
                          Text(
                            product.name,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: isDark ? Colors.white : Colors.black),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text("₹${product.discountPrice}",
                                  style: const TextStyle(
                                      color: Colors.green, fontWeight: FontWeight.bold)),
                              const SizedBox(width: 5),
                              Text("₹${product.price}",
                                  style: TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: isDark ? Colors.grey[400] : Colors.grey)),
                            ],
                          ),
                          const Spacer(),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: quantity == 0
                                ? SizedBox(
                              key: const ValueKey("add"),
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  isDark ? Colors.grey[700] : Colors.black,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  NewCartModel cartItem = NewCartModel(
                                      quantity: 1,
                                      productName: product.name,
                                      productPrice: product.price,
                                      productImage: product.image,
                                      productDiscount: product.discountPrice,
                                      productDiscountPercentage: "30");
                                  cartProvider.addItem(cartItem);
                                },
                                child: const Text("Add to Cart"),
                              ),
                            )
                                : Row(
                              key: const ValueKey("qty"),
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      cartProvider.decrement(product.name);
                                    },
                                    icon: const Icon(Icons.remove)),
                                Text(quantity.toString(),
                                    style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                                IconButton(
                                    onPressed: () {
                                      cartProvider.increment(product.name);
                                    },
                                    icon: const Icon(Icons.add)),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Shimmer Grid Loading
  Widget shimmerGrid(bool isDark) {
    return GridView.builder(
      itemCount: 6,
      padding: const EdgeInsets.all(15),
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: isDark ? Colors.grey[800]! : Colors.grey.shade300,
          highlightColor: isDark ? Colors.grey[700]! : Colors.grey.shade100,
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[800] : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
    );
  }
}