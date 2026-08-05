import 'package:flutter/material.dart';

class CheckApp extends StatelessWidget {
  const CheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TodoChe(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TodoChe extends StatefulWidget {
  const TodoChe({Key? key}) : super(key: key);

  @override
  State<TodoChe> createState() => _TodoCheState();
}

class _TodoCheState extends State<TodoChe> {
  TextEditingController taskController = TextEditingController();
  List<Map<String, dynamic>> tasks = [];

  void addTask() {
    String title = taskController.text.trim();
    if (title.isEmpty) return;

    setState(() {
      tasks.add({"title": title, "isdone": false});
    });

    taskController.clear(); // ✅ clear only the text field
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index); // ✅ remove selected task
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade300,
      appBar: AppBar(
        title: const Text("Todo App"),
        centerTitle: true,
        backgroundColor: Colors.yellow.shade500,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      hintText: "Enter your task",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(onPressed: addTask, icon: const Icon(Icons.add)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Checkbox(
                    value: tasks[index]["isdone"],
                    onChanged: (value) {
                      setState(() {
                        tasks[index]["isdone"] = value!;
                      });
                    },
                  ),
                  title: Text(
                    tasks[index]["title"],
                    style: TextStyle(
                      decoration: tasks[index]["isdone"]
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteTask(index), // ✅ delete button
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
