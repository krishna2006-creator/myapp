import 'package:flutter/material.dart';
import 'package:my_app/contacts.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'Container',
      routes: {'Container': (context) => Mtapp()},
    ),
  );
}
