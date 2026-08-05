import 'package:flutter/material.dart';

class Mtapp extends StatelessWidget {
  const Mtapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Contacts_page(),
    );
  }
}

class Contacts_page extends StatefulWidget {
  const Contacts_page({super.key});

  @override
  State<Contacts_page> createState() => _Contacts_pageState();
}

class _Contacts_pageState extends State<Contacts_page> {
  String searcttext = "";
  TextEditingController namecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  int? editindex;

  void add() {
    String name = namecontroller.text.trim();
    String number = phonecontroller.text.trim();

    if (name.isEmpty || number.isEmpty) {
      return;
    }
    setState(() {
      if (editindex == null) {
        contacts.add({"name": name, "number": number});
      } else {
        setState(() {
          contacts[editindex!] = {"name": name, "number": number};
          editindex = null;
        });
      }
      namecontroller.clear();
      phonecontroller.clear();
    });
  }

  void startediting(int index) {
    setState(() {
      editindex = index;
      namecontroller.text = contacts[index]["name"]!;
      phonecontroller.text = contacts[index]["number"]!;
    });
  }

  void cancel() {
    setState(() {
      editindex = null;
      namecontroller.clear();
      phonecontroller.clear();
    });
  }

  void delete(int index) {
    setState(() {
      contacts.removeAt(index);
    });
  }

  List<Map<String, String>> contacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade300,
      appBar: AppBar(
        title: Text('CONTACTS'),
        centerTitle: true,
        backgroundColor: Colors.orange.shade400,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "search contacts",
                fillColor: Colors.white,
                filled: true,
                prefixIcon: Icon(Icons.search, color: Colors.black),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searcttext = value;
                });
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: namecontroller,
              decoration: InputDecoration(
                hintText: "Enter Name",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phonecontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Enter Phone number",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  add();
                },
                child: Text('ADD OR SAVE THE PHONE NUMBER'),
              ),
            ),
            const SizedBox(height: 12),
            if (editindex != null)
              TextButton(
                onPressed: () {
                  cancel();
                },
                child: Text(
                  'Cancel the process',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final filleteredtext = contacts[index];
                  final name = filleteredtext["name"]!.toLowerCase();
                  final number = filleteredtext["number"]!.toLowerCase();
                  final search = searcttext.toLowerCase();
                  if (search.isNotEmpty &&
                      !name.contains(search) &&
                      !number.contains(search)) {
                    return const SizedBox();
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFb388FF), Color(0xFF7CDFF)],
                      ),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),
                    child: ListTile(
                      title: Text(filleteredtext["name"]!),
                      subtitle: Text(filleteredtext["number"]!),
                      leading: IconButton(
                        onPressed: () {
                          startediting(index);
                        },
                        icon: Icon(Icons.edit, color: Colors.grey.shade800),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          delete(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red.shade900),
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
