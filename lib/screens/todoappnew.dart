import 'package:flutter/material.dart';
import 'package:my_app/model.dart/student_model.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: studentmark());
  }
}

class studentmark extends StatefulWidget {
  const studentmark({super.key});

  @override
  State<studentmark> createState() => _studentmarkState();
}

class _studentmarkState extends State<studentmark> {
  String searchtext = "";
  TextEditingController namecontroller = TextEditingController();
  TextEditingController markcontroller = TextEditingController();
  int? editindex;
  void add() {
    String name = namecontroller.text;
    double mark = double.parse(markcontroller.text);
    setState(() {
      student.add(StudentModel(name, mark));
    });
    namecontroller.clear();
    markcontroller.clear();
  }

  void startediting(int index) {
    editindex = index;
    student[index].name = namecontroller.text;
    student[index].Mark = double.parse(markcontroller.text);
  }

  List<StudentModel> student = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Student Management",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                labelText: "enter name to seacrch",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchtext = value.toLowerCase();
                });
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: namecontroller,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: markcontroller,
              decoration: InputDecoration(
                labelText: "mark",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                add();
              },
              child: const Text("ADD student"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: student.length,
                itemBuilder: (context, index) {
                  final students = student[index];
                  final search = searchtext.toLowerCase();
                  final name = students.name;
                  if (search.isNotEmpty && !name.contains(search)) {
                    return SizedBox();
                  }
                  return ListTile(
                    leading: IconButton(
                      onPressed: () {
                        startediting(index);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        setState(() {
                          student.removeAt(index);
                        });
                      },
                      icon: Icon(Icons.delete),
                    ),
                    title: Text(students.name),
                    subtitle: Text("mark:" + students.Mark.toString()),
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
