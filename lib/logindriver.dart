import 'package:flutter/material.dart';

class Logindriver extends StatefulWidget {
  const Logindriver({super.key});

  @override
  State<Logindriver> createState() => _LogindriverState();
}

class _LogindriverState extends State<Logindriver> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('driver login', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.directions_bus, size: 80, color: Colors.blue),
            Text(
              'Agni college bus tracker',
              style: TextStyle(color: Colors.blue, fontSize: 28),
            ),
            const SizedBox(height: 10),
            Text(
              'Track your bus on real time location',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            buildlogin(
              icon: Icons.admin_panel_settings,
              text: 'Admin login',
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildlogin({
  required IconData icon,
  required String text,
  required Color color,
}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20),
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 20),
            Text(
              text,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Icon(Icons.arrow_back_ios, color: Colors.red),
      ],
    ),
  );
}
