import 'package:flutter/material.dart';

class settingpage extends StatelessWidget {
  const settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: setting());
  }
}

class setting extends StatefulWidget {
  const setting({super.key});

  @override
  State<setting> createState() => _settingState();
}

class _settingState extends State<setting> {
  bool darkmode = false;
  bool wife = true;
  bool notification = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkmode ? Colors.grey[900] : Colors.blue,
      appBar: AppBar(
        title: const Text('setting'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          buildswitch(
            title: "darkmode",
            value: darkmode,
            onchanged: (val) {
              setState(() {
                darkmode = val;
              });
            },
          ),
        ],
      ),
    );
  }
}

Widget buildswitch({
  required String title,
  required bool value,
  required Function(bool) onchanged,
}) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'title',
          style: TextStyle(
            fontSize: 18,
            color: value ? Colors.green : Colors.grey,
          ),
        ),
        Switch(value: value, onChanged: onchanged),
      ],
    ),
  );
}
