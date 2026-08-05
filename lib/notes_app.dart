import 'package:flutter/material.dart';

class notespage extends StatelessWidget {
  const notespage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false);
  }
}

class notes_app extends StatefulWidget {
  const notes_app({super.key});

  @override
  State<notes_app> createState() => _notes_appState();
}

class _notes_appState extends State<notes_app> {
  List<Map<String, String>> notes = [];
  int? editindex;
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController desccontroller = TextEditingController();
  void addtaskoredit() {
    String title = titlecontroller.text.trim();
    String desc = desccontroller.text.trim();
    if (title.isEmpty || desc.isEmpty) {
      return;
    }
    setState(() {
      if (editindex == null) {
        notes.add({"title": title, "desc": desc});
      } else {
        notes[editindex!] = {"title": title, "desc": desc};
        editindex = null;
      }

      titlecontroller.clear();
      desccontroller.clear();
    });
  }

  void canceledit() {
    setState(() {
      editindex = null;
      titlecontroller.clear();
      desccontroller.clear();
    });
  }

  void selectededit(int index) {
    setState(() {
      editindex = index;
      titlecontroller.text = notes[index]["title"]!;
      desccontroller.text = notes[index]["desc"]!;
    });
  }

  void deletetask(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text('NOTES APP'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titlecontroller,
              decoration: InputDecoration(
                hintText: "Noted title",
                filled: true,

                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: desccontroller,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hintText: "Note description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  addtaskoredit();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Add Notes Or Save Note",
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
            ),
            if (editindex != null)
              TextButton(
                onPressed: () {
                  canceledit();
                },
                child: Text(
                  'Cancel',
                  style: TextStyle(fontSize: 20, color: Colors.red),
                ),
              ),

            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFb388FF), Color(0xFF7CDFF)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),
                    child: ListTile(
                      title: Text(
                        notes[index]["title"]!,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      subtitle: Text(
                        notes[index]["desc"]!,
                        style: TextStyle(color: Colors.white70),
                      ),
                      leading: IconButton(
                        onPressed: () {
                          selectededit(index);
                        },
                        icon: const Icon(Icons.edit, color: Colors.blueAccent),
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          deletetask(index);
                        },
                        icon: const Icon(Icons.delete, color: Colors.white),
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
