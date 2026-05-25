
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:learn/bloc_event/all_shop/all_shop_bloc.dart';
import 'package:learn/bloc_event/all_shop/all_shop_event.dart';
import 'package:learn/bloc_event/all_shop/all_shop_state.dart';
import 'package:learn/screen/profile.dart';
import 'package:learn/screen/wallet_screen.dart';
import 'package:learn/screen/wishlist_screen.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:shimmer/shimmer.dart';

import '../helper/permission_service.dart';
import '../helper/shared_pref_service.dart';
import '../model/allShop/all_shop_response.dart';
import '../provider/CartProvider.dart';
import '../provider/SettingProvider.dart';
import 'application_screen.dart';
import 'cart_screen.dart';
import 'login.dart';

class HomePageShopWise extends StatefulWidget {
  const HomePageShopWise({super.key});

  @override
  State<HomePageShopWise> createState() =>
      _HomePageShopWiseState();
}

class _HomePageShopWiseState
    extends State<HomePageShopWise> {

  final TextEditingController searchController =
  TextEditingController();

  final List<String> searchHints = [

    "food",
    "restaurant",
    "pizza",
    "burger",
    "biryani",
    "cake",
    "rolls",
  ];

  int currentHintIndex = 0;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  SharedPrefService prefs = SharedPrefService();

  int selectedIndex = 0;
  int bottomIndex = 0;
  bool isDarkTheme = false;
  bool isLoading = true;

  String currentLocation = "Fetching location...";
  String searchText = "";

  // Track permission states
  bool locationGranted = false;
  bool cameraGranted = false;
  bool microphoneGranted = false;
  bool storageGranted = false;

  /// ==========================================================
  /// SHOP DATA
  /// ==========================================================
  late List<Map<String, dynamic>> shops = [

    {
      "id": 1,
      "name": "SGF",
      "city": "Delhi",
      "rating": 4.5,
      "delivery_time": "25 min",

      "logo":
      "https://images.unsplash.com/photo-1552566626-52f8b828add9",

      "banner":
      "https://images.unsplash.com/photo-1513104890138-7c749659a591",

      "categories": [

        {
          "name": "Pizza",

          "products": [

            {
              "name": "Farmhouse Pizza",
              "image":
              "https://images.unsplash.com/photo-1513104890138-7c749659a591",
              "price": "399",
              "discount_price": "349",
              "rating": 4.5,
              "food_type": "veg",
            },

            {
              "name": "White Pizza",
              "image":
              "https://images.unsplash.com/photo-1513104890138-7c749659a591",
              "price": "499",
              "discount_price": "399",
              "rating": 4.3,
              "food_type": "veg",
            },
          ]
        },

        {
          "name": "Burger",

          "products": [

            {
              "name": "Chicken Burger",
              "image":
              "https://images.unsplash.com/photo-1568901346375-23c9450c58cd",
              "price": "249",
              "discount_price": "199",
              "rating": 4.2,
              "food_type": "nonveg",
            },
          ]
        }
      ]
    },

    {
      "id": 2,
      "name": "Dominos",
      "city": "Gurgaon",
      "rating": 4.7,
      "delivery_time": "20 min",

      "logo":
      "https://images.unsplash.com/photo-1552566626-52f8b828add9",

      "banner":
      "https://images.unsplash.com/photo-1513104890138-7c749659a591",

      "categories": [

        {
          "name": "Pizza",

          "products": [

            {
              "name": "Cheese Burst",
              "image":
              "https://images.unsplash.com/photo-1513104890138-7c749659a591",
              "price": "599",
              "discount_price": "499",
              "rating": 4.8,
              "food_type": "veg",
            },
          ]
        }
      ]
    }
  ];


  List<Data> shops1 = [];

  @override
  void initState() {
    super.initState();
    getLocation();
    startHintAnimation();
    context.read<AllShopBloc>().add(AllShop());

  }

  void startHintAnimation() {

    Timer.periodic(

      const Duration(seconds: 2),

          (timer) {

        if (!mounted) {

          timer.cancel();
          return;
        }

        setState(() {

          currentHintIndex =

              (currentHintIndex + 1)
                  % searchHints.length;
        });
      },
    );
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


  /// Get current location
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

  void openPage(int index) {
    Navigator.pop(context);
    setState(() {
      bottomIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final settingProvider =
    Provider.of<SettingProvider>(context);

    final isDark =
        settingProvider.isDark;

    final filteredShops = shops.where((shop) {

      final shopName =

      shop["name"]
          .toString()
          .toLowerCase();

      final city =

      shop["city"]
          .toString()
          .toLowerCase();

      return shopName.contains(searchText)
          || city.contains(searchText);

    }).toList();

    //
    return MultiBlocListener(
      listeners: [
        BlocListener<AllShopBloc,AllShopState>(listener: (context,state) async {

          if(state is AllShopSuccessState){
            final response=state.allShopResponse.dataList;
            shops1 = response ?? [];

            print("All Shope Response ${jsonEncode(response)}");
          }
        }
        )
      ],
      child:Scaffold(
      key: scaffoldKey,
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

          /// =========================================================
          /// HOME
          /// =========================================================
          isLoading
              ? shimmerGrid(isDark)
              : CustomScrollView(

            slivers: [

              /// =====================================================
              /// SEARCH
              /// =====================================================
              SliverToBoxAdapter(

                child: Padding(

                  padding: const EdgeInsets.all(16),

                  child: buildSearchBar(isDark),
                ),
              ),

              /// =====================================================
              /// TITLE
              /// =====================================================
              SliverToBoxAdapter(

                child: Padding(

                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  child: Text(

                    "Popular Restaurants",

                    style: TextStyle(

                      color: isDark
                          ? Colors.white
                          : Colors.black,

                      fontSize: 24,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),

              /// =====================================================
              /// SHOP LIST
              /// =====================================================
              SliverList(

                delegate:
                SliverChildBuilderDelegate(

                      (context, index) {

                    final shop =
                    filteredShops[index];

                    return AnimationConfiguration
                        .staggeredList(

                      position: index,

                      duration:
                      const Duration(
                        milliseconds: 500,
                      ),

                      child: SlideAnimation(

                        verticalOffset: 50,

                        child: FadeInAnimation(

                          child: buildShopCard(
                            shop,
                            isDark,
                          ),
                        ),
                      ),
                    );
                  },

                  childCount:
                  filteredShops.length,
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),

          /// =========================================================
          /// OTHER SCREENS
          /// =========================================================
          const CartScreen(),

          const WishlistScreen(),

          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: buildBottomNav(isDark),

      backgroundColor: isDark
          ? const Color(0xff0F1115)
          : const Color(0xffF5F5F5),


    )
    );



  }

  Widget buildSearchBar(bool isDark) {

    return Container(

      height: 58,

      decoration: BoxDecoration(

        color: isDark
            ? const Color(0xff1B1E25)
            : Colors.white,

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(

          color: isDark
              ? Colors.white10
              : Colors.black12,
        ),

        boxShadow: isDark
            ? []
            : [

          BoxShadow(

            color:
            Colors.black.withOpacity(.05),

            blurRadius: 10,

            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Stack(

        alignment: Alignment.centerLeft,

        children: [

          /// =====================================================
          /// TEXT FIELD
          /// =====================================================
          TextField(

            controller: searchController,

            onChanged: (value) {

              setState(() {

                searchText =
                    value.toLowerCase();
              });
            },

            style: TextStyle(

              color: isDark
                  ? Colors.white
                  : Colors.black,

              fontSize: 15,
            ),

            decoration: InputDecoration(

              border: InputBorder.none,

              contentPadding:
              const EdgeInsets.only(

                left: 55,
                right: 60,
                top: 16,
              ),

              hintText: "",
            ),
          ),

          /// =====================================================
          /// SEARCH ICON
          /// =====================================================
          Positioned(

            left: 16,

            child: Icon(

              Icons.search,

              color: isDark
                  ? Colors.white54
                  : Colors.black54,
            ),
          ),

          /// =====================================================
          /// ANIMATED HINT
          /// =====================================================
          if (searchController.text.isEmpty)

            Positioned(

              left: 50,

              child: IgnorePointer(

                child: AnimatedSwitcher(

                  duration:
                  const Duration(
                    milliseconds: 500,
                  ),

                  transitionBuilder:
                      (child, animation) {

                    return SlideTransition(

                      position:
                      Tween<Offset>(

                        begin:
                        const Offset(
                          0,
                          1,
                        ),

                        end:
                        Offset.zero,
                      ).animate(animation),

                      child: FadeTransition(

                        opacity: animation,

                        child: child,
                      ),
                    );
                  },

                  child: Text(

                    "Search ${searchHints[currentHintIndex]}...",

                    key: ValueKey(

                      searchHints[
                      currentHintIndex
                      ],
                    ),

                    style: TextStyle(

                      color: isDark
                          ? Colors.white54
                          : Colors.black54,

                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),

          /// =====================================================
          /// FILTER BUTTON
          /// =====================================================
          Positioned(

            right: 8,

            child: Container(

              height: 42,
              width: 42,

              decoration: BoxDecoration(

                gradient:
                const LinearGradient(

                  colors: [

                    Colors.deepOrange,

                    Colors.orange,
                  ],
                ),

                borderRadius:
                BorderRadius.circular(
                  14,
                ),
              ),

              child: const Icon(

                Icons.tune,

                color: Colors.white,
                size: 20,
              ),
            ),
          )
        ],
      ),
    );
  }

  /// ===============================================================
  /// SHOP CARD
  /// ===============================================================
  Widget buildShopCard(
      Map<String, dynamic> shop,
      bool isDark,
      )
  {

    final categories =
    shop['categories'];

    return Container(

      margin: const EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: 25,
      ),

      decoration: BoxDecoration(

        color: isDark
            ? const Color(0xff1B1E25)
            : Colors.white,

        borderRadius:
        BorderRadius.circular(28),

        border: Border.all(
          color: isDark
              ? Colors.white10
              : Colors.black12,
        ),

        boxShadow: [

          BoxShadow(
            color: Colors.black
                .withOpacity(.08),
            blurRadius: 15,
          )
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// ====================================================
          /// BANNER
          /// ====================================================
          Stack(

            children: [

              ClipRRect(

                borderRadius:
                const BorderRadius.only(
                  topLeft:
                  Radius.circular(28),
                  topRight:
                  Radius.circular(28),
                ),

                child: CachedNetworkImage(

                  imageUrl: shop['banner'],

                  height: 220,
                  width: double.infinity,

                  fit: BoxFit.cover,
                ),
              ),

              Container(

                height: 220,

                decoration: BoxDecoration(

                  borderRadius:
                  const BorderRadius.only(
                    topLeft:
                    Radius.circular(28),
                    topRight:
                    Radius.circular(28),
                  ),

                  gradient:
                  LinearGradient(

                    begin:
                    Alignment.topCenter,

                    end:
                    Alignment.bottomCenter,

                    colors: [

                      Colors.transparent,

                      Colors.black
                          .withOpacity(.8),
                    ],
                  ),
                ),
              ),

              Positioned(

                top: 15,
                right: 15,

                child: Container(

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(

                    color: Colors.green,

                    borderRadius:
                    BorderRadius.circular(
                      30,
                    ),
                  ),

                  child: const Row(

                    children: [

                      Icon(
                        Icons.star,
                        size: 16,
                        color: Colors.white,
                      ),

                      SizedBox(width: 5),

                      Text(
                        "Top Rated",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              Positioned(

                left: 18,
                right: 18,
                bottom: 18,

                child: Row(

                  children: [

                    CircleAvatar(
                      radius: 32,

                      backgroundImage:
                      NetworkImage(
                        shop['logo'],
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          Text(

                            shop['name'],

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Row(

                            children: [

                              const Icon(
                                Icons.location_on,
                                color:
                                Colors.white70,
                                size: 18,
                              ),

                              const SizedBox(
                                width: 4,
                              ),

                              Text(

                                shop['city'],

                                style:
                                const TextStyle(
                                  color: Colors
                                      .white70,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),

          /// ====================================================
          /// INFO
          /// ====================================================
          Padding(

            padding: const EdgeInsets.all(16),

            child: Row(

              children: [

                infoBox(
                  Icons.star,
                  "${shop['rating']}",
                  Colors.orange,
                  isDark,
                ),

                const SizedBox(width: 12),

                infoBox(
                  Icons.timer,
                  shop['delivery_time'],
                  Colors.green,
                  isDark,
                ),

                const Spacer(),

                ElevatedButton(

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.deepOrange,

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        14,
                      ),
                    ),
                  ),

                  onPressed: () {},

                  child: const Text(
                    "View Shop",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                )
              ],
            ),
          ),

          /// ====================================================
          /// CATEGORY + PRODUCTS
          /// ====================================================
          ListView.builder(

            itemCount:
            categories.length,

            shrinkWrap: true,

            physics:
            const NeverScrollableScrollPhysics(),

            itemBuilder:
                (context, categoryIndex) {

              final category =
              categories[categoryIndex];

              final products =
              category['products'];

              return Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Padding(

                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),

                    child: Row(

                      children: [

                        Container(

                          width: 5,
                          height: 20,

                          decoration:
                          BoxDecoration(
                            color:
                            Colors.deepOrange,

                            borderRadius:
                            BorderRadius
                                .circular(
                              20,
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 10,
                        ),

                        Text(

                          category['name'],

                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black,
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(

                    height: 390,

                    child: ListView.builder(

                      scrollDirection:
                      Axis.horizontal,

                      padding:
                      const EdgeInsets.only(
                        left: 16,
                        right: 5,
                      ),

                      itemCount:
                      products.length,

                      itemBuilder:
                          (context, index) {

                        final product =
                        products[index];

                        return buildProductCard(
                          product,
                          isDark,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              );
            },
          )
        ],
      ),
    );
  }

  /// ===============================================================
  /// PRODUCT CARD
  /// ===============================================================
  /// ===============================================================
  /// PROFESSIONAL PRODUCT CARD
  /// ===============================================================

  Widget buildProductCard(
      Map<String, dynamic> product,
      bool isDark,
      ) {

    bool isVeg =
        product['food_type'] == "veg";

    return Container(

      width: 220,

      margin: const EdgeInsets.only(
        right: 18,
        bottom: 10,
      ),

      decoration: BoxDecoration(

        color: isDark
            ? const Color(0xff171B22)
            : Colors.white,

        borderRadius:
        BorderRadius.circular(26),

        border: Border.all(
          color: isDark
              ? Colors.white10
              : Colors.black12,
        ),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// ======================================================
          /// IMAGE
          /// ======================================================
          Stack(

            children: [

              ClipRRect(

                borderRadius:
                const BorderRadius.only(
                  topLeft: Radius.circular(26),
                  topRight: Radius.circular(26),
                ),

                child: CachedNetworkImage(

                  imageUrl: product['image'],

                  height: 160,
                  width: double.infinity,

                  fit: BoxFit.cover,
                ),
              ),

              Positioned(

                top: 12,
                left: 12,

                child: Container(

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),

                  decoration: BoxDecoration(

                    color: isVeg
                        ? Colors.green
                        : Colors.red,

                    borderRadius:
                    BorderRadius.circular(30),
                  ),

                  child: Text(

                    isVeg ? "VEG" : "NON VEG",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Positioned(

                top: 12,
                right: 12,

                child: Container(

                  padding: const EdgeInsets.all(8),

                  decoration: BoxDecoration(

                    color:
                    Colors.black.withOpacity(.3),

                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),

          /// ======================================================
          /// DETAILS
          /// ======================================================
          Padding(

            padding: const EdgeInsets.all(14),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                /// PRODUCT NAME
                Text(

                  product['name'],

                  maxLines: 1,

                  overflow:
                  TextOverflow.ellipsis,

                  style: TextStyle(

                    color: isDark
                        ? Colors.white
                        : Colors.black,

                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                /// DESCRIPTION
                Text(

                  "Cheesy delicious pizza with fresh toppings",

                  maxLines: 2,

                  overflow:
                  TextOverflow.ellipsis,

                  style: TextStyle(

                    color: isDark
                        ? Colors.white60
                        : Colors.black54,

                    fontSize: 13,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 12),

                /// RATING + TIME
                Row(

                  children: [

                    const Icon(
                      Icons.star,
                      color: Colors.orange,
                      size: 16,
                    ),

                    const SizedBox(width: 4),

                    Text(

                      product['rating']
                          .toString(),

                      style: TextStyle(

                        color: isDark
                            ? Colors.white
                            : Colors.black,

                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const Spacer(),

                    Container(

                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),

                      decoration: BoxDecoration(

                        color: Colors.green
                            .withOpacity(.12),

                        borderRadius:
                        BorderRadius.circular(20),
                      ),

                      child: const Row(

                        children: [

                          Icon(
                            Icons.timer,
                            size: 14,
                            color: Colors.green,
                          ),

                          SizedBox(width: 4),

                          Text(

                            "20 min",

                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 11,
                              fontWeight:
                              FontWeight.w600,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                /// PRICE + ADD BUTTON
                Row(

                  children: [

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "₹${product['discount_price']}",

                            style: TextStyle(

                              color: isDark
                                  ? Colors.white
                                  : Colors.black,

                              fontSize: 22,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 2),

                          Text(

                            "₹${product['price']}",

                            style: TextStyle(

                              color: Colors.grey,

                              fontSize: 13,

                              decoration:
                              TextDecoration
                                  .lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(

                      decoration: BoxDecoration(

                        gradient:
                        const LinearGradient(

                          colors: [
                            Colors.deepOrange,
                            Colors.orange,
                          ],
                        ),

                        borderRadius:
                        BorderRadius.circular(16),
                      ),

                      child: Material(

                        color: Colors.transparent,

                        child: InkWell(

                          borderRadius:
                          BorderRadius.circular(16),

                          onTap: () {},

                          child: const Padding(

                            padding:
                            EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            child: Row(

                              children: [

                                Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 18,
                                ),

                                SizedBox(width: 5),

                                Text(

                                  "Add",

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
  /// ===============================================================
  /// INFO BOX
  /// ===============================================================
  Widget infoBox(
      IconData icon,
      String title,
      Color color,
      bool isDark,
      ) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration: BoxDecoration(

        color: isDark
            ? const Color(0xff111418)
            : Colors.grey.shade100,

        borderRadius:
        BorderRadius.circular(14),
      ),

      child: Row(

        children: [

          Icon(
            icon,
            color: color,
            size: 18,
          ),

          const SizedBox(width: 8),

          Text(

            title,

            style: TextStyle(
              color: isDark
                  ? Colors.white
                  : Colors.black,
              fontWeight:
              FontWeight.w600,
            ),
          )
        ],
      ),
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
