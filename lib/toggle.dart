import 'package:flutter/material.dart';

class toggleapp extends StatelessWidget {
  const toggleapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: togglepage());
  }
}

class togglepage extends StatefulWidget {
  const togglepage({super.key});

  @override
  State<togglepage> createState() => _togglepageState();
}

class _togglepageState extends State<togglepage> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController numbercontroller = TextEditingController();
  int? editindex;
  String searchtext = "";
  List<Map<String, String>> contacts = [];
  void addoredit() {
    String title = titlecontroller.text.trim();
    String number = numbercontroller.text.trim();
    if (title.isEmpty || number.isEmpty) {
      return;
    }

    setState(() {
      if (editindex == null) {
        contacts.add({"title": title, "number": number});
      } else {
        contacts[editindex!] = {"title": title, "number": number};
        editindex = null;
      }
      titlecontroller.clear();
      numbercontroller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts'),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.black),
                    fillColor: Colors.white,
                    filled: true,
                    labelText: "Enter names to search ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchtext = value;
                    });
                  },
                ),

                const SizedBox(height: 12),
                TextField(
                  controller: titlecontroller,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    labelText: "Enter your Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: numbercontroller,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    labelText: "Enter Phone Number ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: addoredit,
                  child: Text(
                    "Add or save data",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final search = searchtext.toLowerCase();
                final contact = contacts[index];
                final title = contact["title"]!.toLowerCase();
                final number = contact["number"]!.toLowerCase();
                if (search.isNotEmpty &&
                    !title.contains(search) &&
                    !number.contains(search)) {
                  return SizedBox();
                }
                return Container(
                  padding: EdgeInsets.all(20),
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
                    title: Text(contact["title"]!),
                    subtitle: Text(contact["number"]!),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      backgroundColor: Colors.purple.shade600,
    );
  }
}
