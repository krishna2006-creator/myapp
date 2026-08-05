import 'package:flutter/material.dart';

class lpp extends StatelessWidget {
  const lpp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: search_apges());
  }
}

class search_apges extends StatefulWidget {
  const search_apges({super.key});

  @override
  State<search_apges> createState() => _search_apgesState();
}

class _search_apgesState extends State<search_apges> {
  List<Map<String, String>> searchlist = [
    {"name": "karan", "number": "327632598"},
    {"name": "jaganathan", "number": "8392428402"},
    {"name": "jayaraj", "number": "832812471"},
    {"name": "buro", "number": "34618248279"},
    {"name": "aditiya", "number": "2891439128478"},
  ];
  String searchtext = " ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contacts", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),

            child: TextField(
              decoration: InputDecoration(
                hintText: "Search me",
                fillColor: Colors.greenAccent,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchtext = value;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: searchlist.length,
              itemBuilder: (context, index) {
                final contact = searchlist[index];
                if (!contact["name"]!.toLowerCase().contains(
                  searchtext.toLowerCase(),
                )) {
                  return const SizedBox();
                }
                return ListTile(
                  title: Text(contact["name"]!),
                  subtitle: Text(contact["number"]!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
