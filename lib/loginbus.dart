import 'package:flutter/material.dart';

class Loginbus extends StatefulWidget {
  const Loginbus({super.key});

  @override
  State<Loginbus> createState() => _LoginbusState();
}

class _LoginbusState extends State<Loginbus> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.directions_bus, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'Agni college ',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              'bus tracker',
              style: TextStyle(fontSize: 26, color: Colors.blue),
            ),
            const SizedBox(height: 10),
            const Text(
              'Track your bus in real time',
              style: TextStyle(color: Colors.grey),
            ),
            buildlogincard(
              icon: Icons.admin_panel_settings,
              text: 'Adminlogin',
              color: Colors.blue,
            ),
            const SizedBox(height: 10),
            buildlogincard(
              icon: Icons.school,
              text: 'Studentlogin',
              color: Colors.green,
            ),
            const SizedBox(height: 10),
            buildlogincard(
              icon: Icons.badge,
              text: 'Stafflogin',
              color: Colors.orange,
            ),
            const SizedBox(height: 10),
            buildlogincard(
              icon: Icons.local_shipping,
              text: 'Driver login',
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildlogincard({
  required IconData icon,
  required String text,
  required Color color,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey[950],
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.green),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        Icon(Icons.arrow_back_ios, color: color),
      ],
    ),
  );
}
