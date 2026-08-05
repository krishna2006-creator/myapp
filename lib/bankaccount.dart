import 'package:flutter/material.dart';

class bankpage extends StatelessWidget {
  const bankpage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Bankaccount(username: "guest user"),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Bankaccount extends StatefulWidget {
  final String username;
  const Bankaccount({super.key, required this.username});

  @override
  State<Bankaccount> createState() => _BankaccountState();
}

class _BankaccountState extends State<Bankaccount> {
  int? enteramount;
  int balance = 0;
  void deposit() {
    int? enteramount = int.tryParse(amountcontroller.text);
    if (enteramount != null && enteramount > 0) {
      setState(() {
        balance = balance + enteramount;
        history.add("deposited:$enteramount");
      });
      amountcontroller.clear();
    } else {
      showerror("sariyana amount illa");
    }
  }

  List<String> history = [];
  void withdraw() {
    int? enteramount = int.tryParse(amountcontroller.text);
    if (enteramount != null && enteramount > 0) {
      if (balance >= enteramount) {
        setState(() {
          balance = balance - enteramount;
          history.add("withdraw:$enteramount");
        });
        amountcontroller.clear();
      }
    } else {
      showerror("insufficent balance");
    }
  }

  void showerror(String msg) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  TextEditingController amountcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("google bank-canda"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("welcom,${widget.username}", style: TextStyle(fontSize: 20)),
            Text("Curren balance", style: TextStyle(fontSize: 18)),
            Text(
              " $balance",
              style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            TextField(
              controller: amountcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Amount",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.money),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      deposit();
                    },
                    child: Text("deposit"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      withdraw();
                    },
                    child: Text("withdraw"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: history.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.history),
                    title: Text(history[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
