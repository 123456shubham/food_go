import 'package:flutter/material.dart';

import 'my_order_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showImageBottomSheet(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(25),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// Profile Preview
              const CircleAvatar(
                radius: 45,
                backgroundImage: AssetImage('assets/images/boy.jpg'),
              ),

              const SizedBox(height: 15),

              Text(
                "Choose Profile Photo",
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),
              Divider(color: theme.dividerColor),

              const SizedBox(height: 15),

              /// Camera & Gallery
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: theme.primaryColor,
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text("Camera"),
                    ],
                  ),

                  Container(
                    height: 60,
                    width: 1,
                    color: theme.dividerColor,
                  ),

                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: theme.primaryColor,
                        child: const Icon(
                          Icons.photo,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text("Gallery"),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Divider(color: theme.dividerColor),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    fontSize: 16,
                    color: theme.hintColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            /// Top Profile Section
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 20),
              child: Column(
                children: [

                  /// Profile Image
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [

                      GestureDetector(
                        onTap: () {
                          _showImageBottomSheet(context);
                        },
                        child: const CircleAvatar(
                          radius: 50,
                          backgroundImage:
                          AssetImage('assets/images/boy.jpg'),
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.edit,
                          size: 18,
                          color: theme.iconTheme.color,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Shubham Chauhan",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "shubham@email.com",
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            _buildMenuItem(context, Icons.receipt_long, "My Orders"),
            _buildMenuItem(context, Icons.location_on_outlined, "Saved Addresses"),
            _buildMenuItem(context, Icons.payment, "Payment Methods"),
            _buildMenuItem(context, Icons.local_offer_outlined, "Offers & Coupons"),
            _buildMenuItem(context, Icons.support_agent, "Help & Support"),
            _buildMenuItem(context, Icons.settings, "Settings"),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Reusable Menu Tile
  static Widget _buildMenuItem(
      BuildContext context, IconData icon, String title) {

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding:
      const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      child: Card(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Icon(
            icon,
            color: theme.iconTheme.color,
          ),
          title: Text(
            title,
            style: theme.textTheme.bodyLarge,
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: theme.iconTheme.color,
          ),
          onTap: () {
            if (title == "My Orders") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyOrdersScreen(),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}