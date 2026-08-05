import 'package:flutter/material.dart';

class counterpage extends StatefulWidget {
  const counterpage({super.key});

  @override
  State<counterpage> createState() => _counterpageState();
}

class _counterpageState extends State<counterpage> {
  int count = 0;
  void increase() {
    setState(() {
      count = count + 1;
    });
  }

  void decrease() {
    setState(() {
      count = count - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Counter app',
          style: TextStyle(fontSize: 28, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            ElevatedButton(
              onPressed: increase,
              child: Text(
                '+',
                style: TextStyle(fontSize: 10, color: Colors.blue),
              ),
            ),
            ElevatedButton(
              onPressed: decrease,
              child: Text(
                '-',
                style: TextStyle(fontSize: 10, color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
