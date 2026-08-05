import 'package:flutter/material.dart';

class traackerapp extends StatelessWidget {
  const traackerapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: expense_tracker(),
    );
  }
}

class expense_tracker extends StatefulWidget {
  const expense_tracker({super.key});

  @override
  State<expense_tracker> createState() => _expense_trackerState();
}

class _expense_trackerState extends State<expense_tracker> {
  List<Map<String, dynamic>> expenses = [];
  final TextEditingController titlecontroller = TextEditingController();
  final TextEditingController amoutcontroller = TextEditingController();
  DateTime? selecteddate;
  Future<void> pickdate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      selecteddate = picked;
    }
  }

  void addexpense() {
    final title = titlecontroller.text.trim();
    final amounttext = amoutcontroller.text.trim();
    if (title.isEmpty || amounttext.isEmpty) {
      return;
    }
    final amount = double.tryParse(amounttext);
    if (amount == null) return;
    setState(() {
      if (editindex == null) {
        expenses.add({
          "title": title,
          "amount": amount,
          "date": selecteddate ?? DateTime.now(),
        });
      } else {
        expenses[editindex!] = {
          "title": title,
          "amount": amount,
          "date": selecteddate ?? DateTime.now(),
        };
        editindex = null;
        titlecontroller.clear();
        amoutcontroller.clear();
      }
    });
  }

  String searchtext = "";

  void deleteexpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  int? editindex;
  void startingediting(int index) {
    editindex = index;
    setState(() {
      if (editindex != null) {
        titlecontroller.text = expenses[index]["title"].toString();
        amoutcontroller.text = expenses[index]["amount"].toString();
        selecteddate = expenses[index]["date"];
      }
    });
  }

  double gettotal() {
    double total = 0;
    for (var exp in expenses) {
      total = total + exp["amount"];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search",
                fillColor: Colors.white,
                filled: true,
                prefixIcon: Icon(Icons.search, color: Colors.black),
              ),

              onChanged: (value) {
                setState(() {
                  searchtext = value;
                });
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: titlecontroller,
              decoration: const InputDecoration(
                hintText: "Expense title",
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: amoutcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Amount",
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    selecteddate == null
                        ? "no date selected"
                        : "date :${selecteddate!.day}-${selecteddate!.month}-${selecteddate!.year}",
                  ),
                ),
                TextButton(onPressed: pickdate, child: const Text("pick date")),
              ],
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addexpense,
                child: const Text("Add Expenses"),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Total:@${gettotal().toStringAsFixed(2)} ",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: expenses.length,
                itemBuilder: (context, index) {
                  final exp = expenses[index];
                  final Title = exp["title"].toString().toLowerCase();
                  final d = exp["date"];
                  final search = searchtext.toLowerCase();
                  if (search.isNotEmpty && !Title.contains(search)) {
                    return SizedBox();
                  }

                  return Card(
                    child: ListTile(
                      title: Text(exp["title"]),
                      subtitle: Text(
                        "@${exp["amount"]}.${d.day}/${d.month}/${d.year}",
                      ),
                      leading: IconButton(
                        onPressed: () {
                          startingediting(index);
                        },
                        icon: Icon(Icons.edit),
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          deleteexpense(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ),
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
