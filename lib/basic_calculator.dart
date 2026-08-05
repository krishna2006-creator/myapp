import 'package:flutter/material.dart';

class mycalculator extends StatefulWidget {
  const mycalculator({super.key});

  @override
  State<mycalculator> createState() => _mycalculatorState();
}

class _mycalculatorState extends State<mycalculator> {
  int number1 = 0;
  int number2 = 0;
  int result = 0;
  void addnumbers() {
    setState(() {
      result = number1 + number2;
    });
  }

  void subnumbers() {
    setState(() {
      result = number1 - number2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'simple calulator',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'First Number',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                number1 = int.parse(value) ?? 0;
              },
            ),
            const SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'second Number',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                number2 = int.parse(value) ?? 0;
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: addnumbers, child: const Text('ADD')),
                ElevatedButton(onPressed: subnumbers, child: Text('SUB')),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              'Result :$result',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
