import 'package:flutter/material.dart';

class mypage extends StatefulWidget {
  const mypage({super.key});

  @override
  State<mypage> createState() => _mypageState();
}

class _mypageState extends State<mypage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipe', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Container(
        width: 300,
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              buildTitle(),

              SizedBox(height: 10),
              SizedBox(width: 30),
              builddescription(),
              SizedBox(height: 10),
              buildrating(),
              SizedBox(height: 10),
              buildinfo(),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildTitle() {
  return Text(
    'Strawberry pavloa',
    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
  );
}

Widget builddescription() {
  return Text(
    'palavo is the best dish in the world it can be nice super awesome and verything im addcited to the dish',
    style: TextStyle(fontSize: 16, height: 1.4),
  );
}

Widget buildrating() {
  return Row(
    children: [
      Icon(Icons.star, color: Colors.green),
      Icon(Icons.star, color: Colors.green),
      Icon(Icons.star, color: Colors.green),
      Icon(Icons.star, color: Colors.green),
      Icon(Icons.star, color: Colors.green),
      Icon(Icons.star, color: Colors.green),
      Icon(Icons.star_border),
      SizedBox(width: 10),
      Text('170 REVIEWS', style: TextStyle(fontWeight: FontWeight.bold)),
    ],
  );
}

Widget buildinfo() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      buildinforow(Icons.kitchen, 'PREP', '25 mins'),
      buildinforow(Icons.timer, 'COOK', ' 1HR'),
      buildinforow(Icons.restaurant, 'FEEDS', '4-6'),
    ],
  );
}

Widget buildinforow(IconData icon, String title, String value) {
  return Column(
    children: [
      Icon(icon, color: Colors.green, size: 30),
      Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 5),
      Text(value),
    ],
  );
}
