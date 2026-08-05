import 'package:flutter/material.dart';
import 'package:my_app/bankaccount.dart';

class bankacc extends StatelessWidget {
  const bankacc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Bankloginpage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Bankloginpage extends StatefulWidget {
  const Bankloginpage({super.key});

  @override
  State<Bankloginpage> createState() => _BankloginpageState();
}

class _BankloginpageState extends State<Bankloginpage> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  void login() {
    String admin = namecontroller.text.trim();
    String password = passwordcontroller.text.trim();
    if (admin == "jagan@123" && password == "1234") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const Bankaccount(username: "guest user"),
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("login failed")));
    }
    namecontroller.clear();
    passwordcontroller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google bank login"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 20),
            TextField(
              controller: namecontroller,
              decoration: const InputDecoration(
                labelText: "username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordcontroller,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                login();
              },
              child: Text(
                "login",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
