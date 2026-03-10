import 'package:flutter/material.dart';

class ApplicationScreen extends StatefulWidget {
const ApplicationScreen({super.key});

@override
State<ApplicationScreen> createState() => _ApplicationScreenState();
}

class _ApplicationScreenState extends State<ApplicationScreen>
with SingleTickerProviderStateMixin {

late AnimationController controller;
late Animation<double> animation;

@override
void initState() {
super.initState();

controller = AnimationController(
vsync: this,
duration: const Duration(milliseconds: 500),
);

animation = CurvedAnimation(
parent: controller,
curve: Curves.easeIn,
);

controller.forward();
}

@override
void dispose() {
controller.dispose();
super.dispose();
}

Widget buildCard({required Widget child}) {
final isDark = Theme.of(context).brightness == Brightness.dark;

return Container(
margin: const EdgeInsets.only(bottom: 14),
decoration: BoxDecoration(
color: isDark ? Colors.grey[900] : Colors.white,
borderRadius: BorderRadius.circular(14),
boxShadow: [
if (!isDark)
const BoxShadow(
blurRadius: 10,
color: Colors.black12,
offset: Offset(0, 4),
)
],
),
child: child,
);
}

@override
Widget build(BuildContext context) {

final isDark = Theme.of(context).brightness == Brightness.dark;

return Scaffold(
backgroundColor: isDark ? Colors.black : Colors.grey[100],

appBar: AppBar(
title: const Text("About & Terms"),
elevation: 0,
),

body: FadeTransition(
opacity: animation,
child: ListView(
padding: const EdgeInsets.all(16),
children: [

/// HEADER
Container(
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: isDark ? Colors.grey[900] : Colors.white,
borderRadius: BorderRadius.circular(16),
),
child: Column(
children: [

const Icon(
Icons.fastfood,
size: 60,
color: Colors.orange,
),

const SizedBox(height: 10),

const Text(
"FoodExpress",
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 5),

const Text(
"Delicious food delivered to your door",
style: TextStyle(color: Colors.grey),
)
],
),
),

const SizedBox(height: 20),

/// ABOUT US
buildCard(
child: const ExpansionTile(
leading: Icon(Icons.info_outline),
title: Text("About Us"),
childrenPadding: EdgeInsets.all(16),
children: [
Text(
"FoodExpress is a modern food delivery platform designed "
"to bring your favorite meals directly to your doorstep. "
"We partner with top restaurants to ensure quality, taste, "
"and fast delivery. Our mission is to make ordering food "
"simple, convenient, and enjoyable for everyone.",
style: TextStyle(height: 1.5),
)
],
),
),

/// TERMS
buildCard(
child: const ExpansionTile(
leading: Icon(Icons.description_outlined),
title: Text("Terms & Conditions"),
childrenPadding: EdgeInsets.all(16),
children: [
Text(
"By using this application, you agree to our service terms. "
"Orders placed are subject to restaurant availability and "
"confirmation. Prices and promotions may change without notice. "
"FoodExpress is not responsible for delays caused by external "
"factors such as weather or traffic conditions.",
style: TextStyle(height: 1.5),
)
],
),
),

/// PRIVACY POLICY
buildCard(
child: const ExpansionTile(
leading: Icon(Icons.privacy_tip_outlined),
title: Text("Privacy Policy"),
childrenPadding: EdgeInsets.all(16),
children: [
Text(
"We respect your privacy. FoodExpress collects basic user "
"information such as name, phone number, and address to "
"process your orders efficiently. We do not sell or share "
"your personal data with third parties except when required "
"for order delivery services.",
style: TextStyle(height: 1.5),
)
],
),
),

/// CONTACT
buildCard(
child: const ExpansionTile(
leading: Icon(Icons.support_agent_outlined),
title: Text("Contact Us"),
childrenPadding: EdgeInsets.all(16),
children: [
Text(
"If you have questions or need support, please contact us:\n\n"
"Email: support@foodexpress.com\n"
"Phone: +91 98765 43210\n"
"Address: FoodExpress HQ, India",
style: TextStyle(height: 1.5),
)
],
),
),

const SizedBox(height: 10),

/// VERSION
Center(
child: Text(
"App Version 1.0.0",
style: TextStyle(
color: Colors.grey.shade500,
),
),
),

const SizedBox(height: 20),

],
),
),
);
}
}
