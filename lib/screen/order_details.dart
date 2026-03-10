import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String orderStatus;

  const OrderDetailsScreen({super.key, required this.orderStatus});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {

  final MapController _mapController = MapController();

  /// Locations
  final LatLng restaurant = const LatLng(28.6135, 77.2085);
  final LatLng customer = const LatLng(28.6165, 77.2135);

  LatLng rider = const LatLng(28.6135, 77.2085);

  /// Fake route
  final List<LatLng> route = const [
    LatLng(28.6135, 77.2085),
    LatLng(28.6142, 77.2094),
    LatLng(28.6150, 77.2106),
    LatLng(28.6158, 77.2120),
    LatLng(28.6165, 77.2135),
  ];

  int index = 0;
  Timer? timer;

  bool get showMap =>
      widget.orderStatus == "processing" ||
          widget.orderStatus == "out_for_delivery";

  @override
  void initState() {
    super.initState();

    if (showMap) {
      startTracking();
    }
  }

  void startTracking() {

    timer = Timer.periodic(const Duration(seconds: 2), (timer) {

      if (index < route.length) {

        setState(() {
          rider = route[index];
        });

        _mapController.move(rider, 16);

        index++;

      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Widget orderTimeline() {

    return Column(
      children: [

        timelineTile("Order Placed", true),
        timelineTile("Restaurant Preparing", true),
        timelineTile("Out for Delivery", showMap),
        timelineTile("Delivered", false),

      ],
    );
  }

  Widget timelineTile(String title, bool completed) {

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Column(
          children: [
            Icon(
              completed ? Icons.check_circle : Icons.radio_button_unchecked,
              color: completed ? Colors.green : Colors.grey,
            ),
            Container(
              width: 2,
              height: 30,
              color: Colors.grey,
            )
          ],
        ),

        const SizedBox(width: 10),

        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Text(
            title,
            style: const TextStyle(fontSize: 16),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Track Order"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          /// MAP
          if (showMap)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 300,
                child: FlutterMap(

                  mapController: _mapController,

                  options: MapOptions(
                    initialCenter: restaurant,
                    initialZoom: 15,
                  ),

                  children: [

                    TileLayer(
                      urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                      subdomains: const ['a','b','c'],
                      userAgentPackageName: 'com.food.app',
                    ),

                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: route,
                          strokeWidth: 5,
                          color: Colors.orange,
                        )
                      ],
                    ),

                    MarkerLayer(
                      markers: [

                        Marker(
                          point: restaurant,
                          width: 50,
                          height: 50,
                          child: const Icon(
                            Icons.restaurant,
                            color: Colors.orange,
                            size: 35,
                          ),
                        ),

                        Marker(
                          point: customer,
                          width: 50,
                          height: 50,
                          child: const Icon(
                            Icons.home,
                            color: Colors.blue,
                            size: 35,
                          ),
                        ),

                        Marker(
                          point: rider,
                          width: 60,
                          height: 60,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 700),
                            child: const Icon(
                              Icons.delivery_dining,
                              color: Colors.red,
                              size: 40,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

          const SizedBox(height: 20),

          /// Rider Info
          if (showMap)
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: const ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.delivery_dining,color: Colors.white),
                ),
                title: Text("Rahul (Delivery Rider)"),
                subtitle: Text("Arriving in 10 minutes"),
                trailing: Icon(Icons.phone),
              ),
            ),

          const SizedBox(height: 20),

          /// Timeline
          const Text(
            "Order Timeline",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          orderTimeline(),

          const Divider(),

          const ListTile(
            title: Text("Burger Combo"),
            subtitle: Text("Qty 1"),
            trailing: Text("₹299"),
          ),

          const ListTile(
            title: Text("Delivery Address"),
            subtitle: Text("Shiamgir, Delhi"),
          ),
        ],
      ),
    );
  }
}